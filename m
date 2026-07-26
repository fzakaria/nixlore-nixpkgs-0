From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomboy-ng: build Qt 6 instead of GTK 2 version
Date: Sun, 26 Jul 2026 06:04:10 +0000
Message-ID: <545853.patch.233d466dc7d5@nixpkgs.nixlore.dev>
In-Reply-To: <545853@nixpkgs.nixlore.dev>
References: <545853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545853/commits/233d466dc7d571f9bc2f29dce0eae7b3f1782f06
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tomboy-ng was always able to build with Qt 6 libs instead of GTK 2 ones,
so getting rid of GTK 2 was pretty painless.

Part of #410814
---
 pkgs/by-name/to/tomboy-ng/package.nix | 28 +++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/to/tomboy-ng/package.nix b/pkgs/by-name/to/tomboy-ng/package.nix
index 9a061507e249..a9f7fd1c6fe7 100644
--- a/pkgs/by-name/to/tomboy-ng/package.nix
+++ b/pkgs/by-name/to/tomboy-ng/package.nix
@@ -3,16 +3,13 @@
   stdenv,
   fetchFromGitHub,
   fpc,
-  lazarus,
+  lazarus-qt6,
   autoPatchelfHook,
 
-  glib,
   cairo,
   pango,
-  gtk2,
+  qt6Packages,
   gdk-pixbuf,
-  at-spi2-atk,
-  libx11,
   libnotify,
 
   nix-update-script,
@@ -37,18 +34,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     fpc
-    lazarus
+    lazarus-qt6
     autoPatchelfHook
+    qt6Packages.wrapQtAppsHook
   ];
 
   buildInputs = [
-    glib
     cairo
     pango
-    gtk2
+    qt6Packages.qtbase
+    qt6Packages.libqtpas
     gdk-pixbuf
-    at-spi2-atk
-    libx11
     libnotify
   ];
 
@@ -56,6 +52,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = "ln -s ${finalAttrs.kcontrols} kcontrols";
 
+  # The build script checks for magic files like `Qt5` or `Qt6`
+  # in order to determine which graphical toolkit tomboy-ng will
+  # be built on. Yes, this is something that upstream actually does:
+  # https://github.com/tomboy-notes/tomboy-ng/blob/619da85e4e11a7d20cd7f050b6b9d960a0e11a38/scripts/PKGBUILD.Qt6#L74
+  preBuild = ''
+    touch Qt6
+  '';
+
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   passthru.updateScript = nix-update-script {
@@ -68,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     COMPILER = lib.getExe' fpc "fpc";
-    LAZ_DIR = "${lazarus}/share/lazarus";
+    LAZ_DIR = "${lazarus-qt6}/share/lazarus";
   };
 
   meta = {
@@ -77,6 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ pluiedev ];
     mainProgram = "tomboy-ng";
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    platforms = lib.platforms.unix;
   };
 })
