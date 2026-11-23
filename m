From: "C0D3 M4513R" <28912031+C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitfocus-companion: make LD_LIBRARY_PATH additive in wrapper
Date: Mon, 23 Nov 2026 00:17:22 +0000
Message-ID: <591916.patch.1bdc08a4406c@nixpkgs.nixlore.dev>
In-Reply-To: <591916@nixpkgs.nixlore.dev>
References: <591916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591916/commits/1bdc08a4406c82fdbba97e599dbf5af0f9abbac8
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use --prefix instead of --set so the existing LD_LIBRARY_PATH is preserved.
This makes it easier to test bitfocus-companion with more libraries, should another module need another library in the future.

Assisted-by: OpenCode (opencode/beam-free)
---
 pkgs/by-name/bi/bitfocus-companion/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
index ccb08c95b5e3..137ee6f83abb 100644
--- a/pkgs/by-name/bi/bitfocus-companion/package.nix
+++ b/pkgs/by-name/bi/bitfocus-companion/package.nix
@@ -146,7 +146,7 @@ stdenv.mkDerivation rec {
 
     makeWrapper ${lib.getExe nodejs_26} $out/bin/bitfocus-companion \
       --add-flags $out/share/bitfocus-companion/dist/main.js \
-      --set LD_LIBRARY_PATH "${
+      --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
           libusb1
           udev
