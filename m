From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seq66: 0.99.22 -> 0.99.24
Date: Thu, 16 Apr 2026 02:21:37 +0000
Message-ID: <510464.patch.e963f93a6799@nixpkgs.nixlore.dev>
In-Reply-To: <510464@nixpkgs.nixlore.dev>
References: <510464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510464/commits/e963f93a6799a6ba295b55c7c22301ecc75687f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seq66/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/se/seq66/package.nix b/pkgs/by-name/se/seq66/package.nix
index bfc7f767299e..8cb8b22c9199 100644
--- a/pkgs/by-name/se/seq66/package.nix
+++ b/pkgs/by-name/se/seq66/package.nix
@@ -8,33 +8,33 @@
   alsa-lib,
   libjack2,
   liblo,
-  qt5,
+  qt6,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "seq66";
-  version = "0.99.22";
+  version = "0.99.24";
 
   src = fetchFromGitHub {
     owner = "ahlstromcj";
     repo = "seq66";
     tag = finalAttrs.version;
-    hash = "sha256-KtbMRRxKh+BuYujzh8kqKAbSN8xWUz/ktkCHBnTRaPw=";
+    hash = "sha256-5HugVdLrwvL/JupqrNC+wRrGXTL0udPJ011sLM9b2pY=";
   };
 
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
-    qt5.qttools
+    qt6.qttools
     which
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
     alsa-lib
     libjack2
     liblo
-    qt5.qtbase
+    qt6.qtbase
   ];
 
   postPatch = ''
@@ -43,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  preConfigure = ''
+    export PATH="$PATH:${qt6.qtbase}/libexec"
+  '';
+
   enableParallelBuilding = true;
 
   meta = {
