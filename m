From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] treewide: rename all references to xorg.fontutil to font-util
Date: Sat, 10 Jan 2026 21:52:13 +0000
Message-ID: <478832.patch.64b40079c425@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/64b40079c425276cf66b669bf52d657673a3e2ef
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/nx/nx-libs/package.nix                 | 3 ++-
 pkgs/by-name/ti/tigervnc/package.nix                | 3 ++-
 pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix | 4 ++--
 pkgs/by-name/x2/x2goserver/package.nix              | 4 ++--
 pkgs/by-name/xa/xarcan/package.nix                  | 4 ++--
 pkgs/by-name/xo/xorg-server/package.nix             | 4 ++--
 pkgs/by-name/xq/xquartz/package.nix                 | 3 ++-
 pkgs/by-name/xw/xwayland/package.nix                | 4 ++--
 8 files changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/nx/nx-libs/package.nix b/pkgs/by-name/nx/nx-libs/package.nix
index 676aadd9af91..055582a9682e 100644
--- a/pkgs/by-name/nx/nx-libs/package.nix
+++ b/pkgs/by-name/nx/nx-libs/package.nix
@@ -12,6 +12,7 @@
   pkg-config,
   which,
   xorg,
+  font-util,
   xkbcomp,
   pixman,
   imake,
@@ -49,7 +50,7 @@ stdenv.mkDerivation rec {
     libjpeg_turbo
     libpng
     libxml2
-    xorg.fontutil
+    font-util
     xorg.libXcomposite
     xorg.libXdamage
     xorg.libXdmcp
diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index cdfe498d53f7..c49cd8c70352 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  font-util,
   xsetroot,
   xorgproto,
   xkbcomp,
@@ -169,7 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux (
     [
-      xorg.fontutil
+      font-util
       libtool
       makeWrapper
       xorg.utilmacros
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix b/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix
index 6bb4cff5b2f0..f1d5f60d5740 100644
--- a/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix
+++ b/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix
@@ -3,7 +3,7 @@
   stdenv,
   autoreconfHook,
   dockapps-sources,
-  fontutil,
+  font-util,
   libX11,
   libXext,
   libXpm,
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     libX11
     libXext
     libXpm
-    fontutil
+    font-util
     mkfontscale
   ];
 
diff --git a/pkgs/by-name/x2/x2goserver/package.nix b/pkgs/by-name/x2/x2goserver/package.nix
index d6fe3c3106d8..bcad5aded4b3 100644
--- a/pkgs/by-name/x2/x2goserver/package.nix
+++ b/pkgs/by-name/x2/x2goserver/package.nix
@@ -14,7 +14,7 @@
   gnused,
   gnugrep,
   findutils,
-  xorg,
+  font-util,
   xwininfo,
   xrandr,
   xmodmap,
@@ -98,7 +98,7 @@ let
     xrandr
     xmodmap
     xwininfo
-    xorg.fontutil
+    font-util
     xkbcomp
     setxkbmap
   ];
diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
index a1449a8f6d47..55ab32e31674 100644
--- a/pkgs/by-name/xa/xarcan/package.nix
+++ b/pkgs/by-name/xa/xarcan/package.nix
@@ -7,7 +7,7 @@
   dbus,
   dri-pkgconfig-stub,
   libepoxy,
-  fontutil,
+  font-util,
   libGL,
   libX11,
   libXau,
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalPackages: rec {
     dbus
     dri-pkgconfig-stub
     libepoxy
-    fontutil
+    font-util
     libGL
     libX11
     libXau
diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
index 03119738d6fb..b496850c5e00 100644
--- a/pkgs/by-name/xo/xorg-server/package.nix
+++ b/pkgs/by-name/xo/xorg-server/package.nix
@@ -11,7 +11,7 @@
   # deps
   dbus,
   dri-pkgconfig-stub,
-  fontutil,
+  font-util,
   libdrm,
   libepoxy,
   libgbm,
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    fontutil
+    font-util
     libx11
     libxau
     libxcb
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index e89650065ab5..b0e7e3ec9d73 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  font-util,
   font-misc-misc,
   font-cursor-misc,
   font-bh-lucidatypewriter-75dpi,
@@ -165,7 +166,7 @@ let
     xlsfonts
     xfontsel
     bdftopcf
-    xorg.fontutil
+    font-util
     iceauth
     xorg.libXpm
     lndir
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index f8016df2eb22..9fd0ce1a8601 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -4,7 +4,7 @@
   bash,
   libepoxy,
   fetchurl,
-  fontutil,
+  font-util,
   lib,
   libdecor,
   libgbm,
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
     libgbm
     libepoxy
     libei
-    fontutil
+    font-util
     libGL
     libGLU
     libX11
