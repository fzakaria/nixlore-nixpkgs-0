From: "Clemens Boos" <clemensboos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: fix JPEG-XR image decoding
Date: Sat, 24 Oct 2026 16:16:29 +0000
Message-ID: <578369.patch.57b5a07654cf@nixpkgs.nixlore.dev>
In-Reply-To: <578369@nixpkgs.nixlore.dev>
References: <578369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578369/commits/57b5a07654cfcbb03786967e90be01a28fdb23b2
X-GitHub-Login: ClemensB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calibre decodes a JPEG-XR image by running JxrDecApp and loading the
TIFF it writes through Qt (calibre.utils.img.load_jxr_data). Neither the
binary nor Qt's TIFF plugin was available, so every such image failed
with "FileNotFoundError: 'JxrDecApp'". Calibre's own Linux build bundles
both (jxrlib and qt-imageformats in bypy).

Put jxrlib on the wrapper's PATH and add qt6.qtimageformats, which also
brings Qt's webp plugin. With that plugin test_cyoa_epub_images passes,
so it is no longer excluded; test_qt now gets past its image checks and
stays excluded for the sandbox's fonts.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ca/calibre/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 45f51f4641c6..769cf83b5aca 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -11,6 +11,7 @@
   hyphen,
   icu,
   imagemagick,
+  jxrlib,
   libavif,
   libjpeg,
   libmtp,
@@ -125,6 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
     podofo
     poppler-utils
     qt6.qtbase
+    qt6.qtimageformats
     qt6.qtwayland
     sqlite
     (python3Packages.python.withPackages (
@@ -242,6 +244,7 @@ stdenv.mkDerivation (finalAttrs: {
           --set QTWEBENGINE_CHROMIUM_FLAGS "--disable-gpu" \
           --prefix PATH : ${
             lib.makeBinPath [
+              jxrlib
               libjpeg
               libwebp
               optipng
@@ -265,8 +268,7 @@ stdenv.mkDerivation (finalAttrs: {
       excludedTestNames = [
         "test_7z" # we don't include 7z support
         "test_zstd" # we don't include zstd support
-        "test_qt" # we don't include svg or webp support
-        "test_cyoa_epub_images" # we don't include webp support
+        "test_qt" # the sandbox has too few fonts for its headless Qt check
         "test_import_of_all_python_modules" # explores actual file paths, gets confused
         "test_websocket_basic" # flaky
 
@@ -306,6 +308,9 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       runHook preInstallCheck
 
+      # Only the wrapper puts the webp plugin on the plugin path
+      export QT_PLUGIN_PATH=${qt6.qtimageformats}/${qt6.qtbase.qtPluginPrefix}''${QT_PLUGIN_PATH:+:$QT_PLUGIN_PATH}
+
       python setup.py test ${testFlags}
 
       runHook postInstallCheck
