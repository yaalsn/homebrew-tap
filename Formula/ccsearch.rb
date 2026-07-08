class Ccsearch < Formula
  desc "Fuzzy full-text search and instant resume for your Claude Code sessions"
  homepage "https://github.com/yaalsn/ccsearch"
  url "https://github.com/yaalsn/ccsearch/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "9abee8989a15ce8da9ae548193052deeea0dc0e45c7eaf2edc85793bac59a6eb"
  license "MIT"
  head "https://github.com/yaalsn/ccsearch.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "Usage", shell_output("#{bin}/ccs --help")
    assert_match "shell", shell_output("#{bin}/ccs init zsh")
  end
end
