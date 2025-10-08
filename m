From: "arch-fan" <juanserracines@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qqmusic: 1.1.7 -> 1.1.8
Date: Wed, 08 Oct 2025 17:57:03 +0000
Message-ID: <450008.patch.105ee7044ab7@nixpkgs.nixlore.dev>
In-Reply-To: <450008@nixpkgs.nixlore.dev>
References: <450008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450008/commits/105ee7044ab7827553c95993b084275ac15916a9
X-GitHub-Login: arch-fan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qq/qqmusic/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
index 4e35c80b4a9a..ada0a450291e 100644
--- a/pkgs/by-name/qq/qqmusic/package.nix
+++ b/pkgs/by-name/qq/qqmusic/package.nix
@@ -28,16 +28,23 @@
   udev,
   xorg,
 }:
+let
+  # SINCE 1.1.8, A SIGN IS NEEDED TO DOWNLOAD. THE SIGN USED ON AUR PACKAGE
+  # DOESN'T SEEM TO EXPIRE, SO I HAVE USE IT.
+  # (https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=qqmusic-bin)
+  # DIFFERENT SIGNS GENERATE **SAME** HASH.
+  sign = "1-d1ca4d5c5a8369b26af88e881ba3ac544066a899dcaea29778b35c9f648e6fee-68cb7c1c";
+in
 ################################################################################
 # Mostly based on qqmusic-bin package from AUR:
 # https://aur.archlinux.org/packages/qqmusic-bin
 ################################################################################
 stdenv.mkDerivation (finalAttrs: {
   pname = "qqmusic";
-  version = "1.1.7";
+  version = "1.1.8";
   src = fetchurl {
-    url = "https://dldir1.qq.com/music/clntupate/linux/qqmusic_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-NPJHH7VwTzdNY87jFh28GaPjT7kRMweGI/XTOBAzM5E=";
+    url = "https://c.y.qq.com/cgi-bin/file_redirect.fcg?bid=dldir&file=ecosfile_plink%2Fmusic_clntupate%2Flinux%2Fother%2Fqqmusic_${finalAttrs.version}_amd64.deb&sign=${sign}";
+    hash = "sha256-QtGNaow8F0FOW228DDrIk7slQMHFwJzpDSQYQ8xZN4g=";
   };
 
   nativeBuildInputs = [
