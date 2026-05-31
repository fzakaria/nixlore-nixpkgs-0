From: "Uzlkav" <177883133+Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ladybird: allow overriding UI toolkit
Date: Sun, 31 May 2026 02:07:43 +0000
Message-ID: <526194.patch.6ea498c44836@nixpkgs.nixlore.dev>
In-Reply-To: <526194@nixpkgs.nixlore.dev>
References: <526194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526194/commits/6ea498c44836aebbb8a0247d29b77aa81cb0c6d3
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of bd69ce20202109ae98e7ca41598ac5a6436e3574, ladybird supports using
GTK as an alternative to Qt and Cocoa
---
 pkgs/by-name/la/ladybird/package.nix | 31 ++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 5e8f45e08a92..81716c5e93b0 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -42,6 +42,11 @@
   sdl3,
   icu78,
   simdjson,
+  gtk4,
+  libadwaita,
+  bison,
+  libxkbcommon,
+  withGui ? if stdenv.hostPlatform.isDarwin then "AppKit" else "Qt", # or "Gtk"
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -103,8 +108,10 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     rustPlatform.cargoSetupHook
     rustc
-    qt6Packages.wrapQtAppsHook
     libtommath
+  ]
+  ++ lib.optionals (withGui == "Qt") [
+    qt6Packages.wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -121,8 +128,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxcrypt
     mimalloc
     openssl
-    qt6Packages.qtbase
-    qt6Packages.qtmultimedia
     sdl3
     simdutf
     (skia.overrideAttrs (prev: {
@@ -147,7 +152,17 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libpulseaudio.dev
+  ]
+  ++ lib.optionals (withGui == "Qt") [
     qt6Packages.qtwayland
+    qt6Packages.qtbase
+    qt6Packages.qtmultimedia
+  ]
+  ++ lib.optionals (withGui == "Gtk" && stdenv.hostPlatform.isLinux) [
+    gtk4
+    libadwaita
+    bison
+    libxkbcommon
   ];
 
   cmakeFlags = [
@@ -162,10 +177,14 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     "-DCMAKE_INSTALL_LIBEXECDIR=libexec"
+  ]
+  ++ lib.optionals (withGui == "Gtk") [
+    "-DLADYBIRD_GUI_FRAMEWORK=Gtk"
+  ]
+  ++ lib.optionals (withGui == "Qt" && stdenv.hostPlatform.isDarwin) [
+    "-DLADYBIRD_GUI_FRAMEWORK=Qt"
   ];
 
-  # FIXME: Add an option to -DENABLE_QT=ON on macOS to use Qt rather than Cocoa for the GUI
-
   # ld: [...]/OESVertexArrayObject.cpp.o: undefined reference to symbol 'glIsVertexArrayOES'
   # ld: [...]/libGL.so.1: error adding symbols: DSO missing from command line
   # https://github.com/LadybirdBrowser/ladybird/issues/371#issuecomment-2616415434
@@ -205,7 +224,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   meta = {
-    description = "Browser using the SerenityOS LibWeb engine with a Qt or Cocoa GUI";
+    description = "Browser using the SerenityOS LibWeb engine with a Qt, GTK, or Appkit GUI";
     homepage = "https://ladybird.org";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [
