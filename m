From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] pulseaudio: drop daemon modules on libOnly build
Date: Tue, 29 Sep 2026 02:58:12 +0000
Message-ID: <568091.patch.ce85c0e8b9bc@nixpkgs.nixlore.dev>
In-Reply-To: <568091@nixpkgs.nixlore.dev>
References: <568091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568091/commits/ce85c0e8b9bc4c73982278fcfa6912993193cd68
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 56ee546b351d2613a74b473043ae6dfaabc0798b)
---
 pkgs/by-name/pu/pulseaudio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index 7c1770ee5867..21ca8732fd79 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -251,7 +251,7 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionalString libOnly ''
       find $out/share -maxdepth 1 -mindepth 1 ! -name "vala" -prune -exec rm -r {} \;
       find $out/share/vala -maxdepth 1 -mindepth 1 ! -name "vapi" -prune -exec rm -r {} \;
-      rm -r $out/{.bin-unwrapped,etc,lib/pulse-*}
+      rm -r $out/{.bin-unwrapped,etc,lib/pulse-*,lib/pulseaudio}
     ''
     + ''
       moveToOutput lib/cmake "$dev"
