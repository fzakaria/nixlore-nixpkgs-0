From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtscrcpy: move icon to spec-compliant location, finalAttrs
Date: Mon, 02 Mar 2026 19:35:54 +0000
Message-ID: <495926.patch.ffe734159cac@nixpkgs.nixlore.dev>
In-Reply-To: <495926@nixpkgs.nixlore.dev>
References: <495926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495926/commits/ffe734159cac41e864ec44eea458b2ff8a147a96
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtscrcpy/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qt/qtscrcpy/package.nix b/pkgs/by-name/qt/qtscrcpy/package.nix
index a9757744fb6a..de91fdc8c9c9 100644
--- a/pkgs/by-name/qt/qtscrcpy/package.nix
+++ b/pkgs/by-name/qt/qtscrcpy/package.nix
@@ -8,11 +8,12 @@
   scrcpy,
   android-tools,
   ffmpeg,
+  imagemagick,
   makeDesktopItem,
   copyDesktopItems,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "qtscrcpy";
   version = "3.3.3";
 
@@ -20,7 +21,7 @@ stdenv.mkDerivation rec {
     (fetchFromGitHub {
       owner = "barry-ran";
       repo = "QtScrcpy";
-      tag = "v${version}";
+      tag = "v${finalAttrs.version}";
       hash = "sha256-UZgAFptVC67IXYdxTEmB18fJlFdaOrYrQY4JmdGEJXE=";
       fetchSubmodules = true;
     }).overrideAttrs
@@ -59,6 +60,7 @@ stdenv.mkDerivation rec {
     pkg-config
     libsForQt5.wrapQtAppsHook
     copyDesktopItems
+    imagemagick
   ];
 
   buildInputs = [
@@ -86,7 +88,8 @@ stdenv.mkDerivation rec {
       install -Dm644 sndcpy.apk -t $out/share/qtscrcpy
     popd
 
-    install -Dm644 ../QtScrcpy/res/image/tray/logo.png $out/share/pixmaps/qtscrcpy.png
+    mkdir -p $out/share/icons/hicolor/512x512/apps
+    magick ../QtScrcpy/res/image/tray/logo.png -resize 512x512 $out/share/icons/hicolor/512x512/apps/qtscrcpy.png
 
     runHook postInstall
   '';
@@ -132,4 +135,4 @@ stdenv.mkDerivation rec {
       binaryBytecode
     ];
   };
-}
+})
