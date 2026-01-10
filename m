From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] treewide: rename all references to xorg.libpciaccess to libpciaccess
Date: Sat, 10 Jan 2026 21:51:12 +0000
Message-ID: <478832.patch.bd2ecc3076a8@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/bd2ecc3076a8df2fe3bfd0215780bcba03caefa5
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/build-support/appimage/default.nix                       | 2 +-
 pkgs/by-name/ra/radeontools/package.nix                       | 4 ++--
 pkgs/by-name/ti/tigervnc/package.nix                          | 3 ++-
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix       | 3 ++-
 .../libraries/qt-6/modules/qtwebengine/default.nix            | 3 ++-
 5 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 11de395dc1a0..73fb7d788f53 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -152,7 +152,7 @@ rec {
         gst_all_1.gst-plugins-base
         libdrm
         xorg.xkeyboardconfig
-        xorg.libpciaccess
+        libpciaccess
 
         glib
         bzip2
diff --git a/pkgs/by-name/ra/radeontools/package.nix b/pkgs/by-name/ra/radeontools/package.nix
index 4fa12b3ceb61..a7f4ebccbe1e 100644
--- a/pkgs/by-name/ra/radeontools/package.nix
+++ b/pkgs/by-name/ra/radeontools/package.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
   pciutils,
   pkg-config,
-  xorg,
+  libpciaccess,
 }:
 
 stdenv.mkDerivation rec {
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     autoreconfHook
     pkg-config
   ];
-  buildInputs = [ xorg.libpciaccess ];
+  buildInputs = [ libpciaccess ];
 
   meta = {
     description = "Lowlevel tools to tweak register and dump state on radeon GPUs";
diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index 065b7f86b595..b0bfdf46681d 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  libpciaccess,
   xkeyboard_config,
   zlib,
   libjpeg_turbo,
@@ -147,7 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
       xorg.libXft
       xorg.libxkbfile
       xorg.libXfont2
-      xorg.libpciaccess
+      libpciaccess
       libGLU
       xorg.libXrandr
       xorg.libXdamage
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 37252077c6df..a8cdfd285ad2 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -21,6 +21,7 @@
   pkgsBuildBuild,
 
   xorg,
+  libpciaccess,
   libXcursor,
   libXScrnSaver,
   libXrandr,
@@ -381,7 +382,7 @@ qtModule (
       libXScrnSaver
       libXcursor
       libXrandr
-      xorg.libpciaccess
+      libpciaccess
       libXtst
       xorg.libXcomposite
       xorg.libXdamage
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 9f2271ceace4..8f5c470a1dbf 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -16,6 +16,7 @@
   which,
   nodejs,
   xorg,
+  libpciaccess,
   libXcursor,
   libXScrnSaver,
   libXrandr,
@@ -258,7 +259,7 @@ qtModule {
     libXScrnSaver
     libXcursor
     libXrandr
-    xorg.libpciaccess
+    libpciaccess
     libXtst
     xorg.libXcomposite
     xorg.libXdamage
