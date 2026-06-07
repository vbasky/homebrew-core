class Viser < Formula
  desc "Video Encoding Optimizer — per-content bitrate ladders from R-D analysis"
  homepage "https://github.com/vbasky/viser"
  url "https://github.com/vbasky/viser/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "e3deedb7beaaacb0cbcf4e7ed4eba2ae26cfb1c54f74101882480b3f8cf1fd60"
  license "MIT"

  depends_on "rust" => :build
  depends_on "fontconfig"

  def install
    system "cargo", "install",
      *std_cargo_args(path: "crates/viser-cli")
  end

  test do
    assert_match version.to_s,
      shell_output("\#{bin}/viser --version")
  end
end
