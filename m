From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] treewide: rename all references to xorg.libXres to libxres
Date: Sat, 10 Jan 2026 21:52:38 +0000
Message-ID: <478832.patch.6adbb8b0a84d@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/6adbb8b0a84d095a3e8051c36624e292874c721d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ga/gamescope/package.nix                | 3 ++-
 pkgs/by-name/me/metacity/package.nix                 | 4 ++--
 pkgs/by-name/wi/windowmaker/package.nix              | 4 ++--
 pkgs/by-name/xp/xpra/package.nix                     | 3 ++-
 pkgs/by-name/xr/xrestop/package.nix                  | 3 ++-
 pkgs/by-name/xw/xwayland/package.nix                 | 4 ++--
 pkgs/desktops/mate/marco/default.nix                 | 4 ++--
 pkgs/development/libraries/libwnck/2.nix             | 4 ++--
 pkgs/development/libraries/libwnck/default.nix       | 4 ++--
 pkgs/development/python-modules/ueberzug/default.nix | 4 ++--
 10 files changed, 20 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 7251709c7fa9..e1a2ae5960ee 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -9,6 +9,7 @@
   ninja,
   cmake,
   xorg,
+  libxres,
   libxrender,
   libxmu,
   libxi,
@@ -159,7 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxi
       libxmu
       libxrender
-      xorg.libXres
+      libxres
       xorg.libXtst
       xorg.libXxf86vm
       libavif
diff --git a/pkgs/by-name/me/metacity/package.nix b/pkgs/by-name/me/metacity/package.nix
index d4ae3220fbbc..42e95fd6c4f7 100644
--- a/pkgs/by-name/me/metacity/package.nix
+++ b/pkgs/by-name/me/metacity/package.nix
@@ -7,7 +7,7 @@
   gnome,
   gsettings-desktop-schemas,
   gtk3,
-  xorg,
+  libxres,
   libxpresent,
   libxdamage,
   libx11,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    xorg.libXres
+    libxres
     libxpresent
     libxdamage
     libx11
diff --git a/pkgs/by-name/wi/windowmaker/package.nix b/pkgs/by-name/wi/windowmaker/package.nix
index 706b21f4891e..3787e2d0c9e0 100644
--- a/pkgs/by-name/wi/windowmaker/package.nix
+++ b/pkgs/by-name/wi/windowmaker/package.nix
@@ -13,7 +13,7 @@
   libxmu,
   libxpm,
   libxrandr,
-  libXres,
+  libxres,
   libexif,
   libjpeg,
   libpng,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxmu
     libxpm
     libxrandr
-    libXres
+    libxres
     libexif
     libjpeg
     libpng
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index be5b87ad7127..a043f9e2f9ed 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -42,6 +42,7 @@
   xauth,
   xdg-utils,
   xorg,
+  libxres,
   libxrender,
   libxrandr,
   libxi,
@@ -145,7 +146,7 @@ effectiveBuildPythonApplication rec {
     libxkbfile
     libxrandr
     libxrender
-    xorg.libXres
+    libxres
     xorg.libXtst
     xorgproto
   ]
diff --git a/pkgs/by-name/xr/xrestop/package.nix b/pkgs/by-name/xr/xrestop/package.nix
index b73f51b8b2a4..f35f076b1135 100644
--- a/pkgs/by-name/xr/xrestop/package.nix
+++ b/pkgs/by-name/xr/xrestop/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   xorg,
+  libxres,
   libxext,
   libx11,
   pkg-config,
@@ -21,7 +22,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libx11
-    xorg.libXres
+    libxres
     libxext
     ncurses
   ];
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index 88b772a73b59..4e270f151f21 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -21,7 +21,7 @@
   libxmu,
   libxpm,
   libxrender,
-  libXres,
+  libxres,
   libXt,
   libdrm,
   libtirpc,
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
     libxmu
     libxpm
     libxrender
-    libXres
+    libxres
     libXt
     libdrm
     libtirpc
diff --git a/pkgs/desktops/mate/marco/default.nix b/pkgs/desktops/mate/marco/default.nix
index 57fbcb307876..11560f733914 100644
--- a/pkgs/desktops/mate/marco/default.nix
+++ b/pkgs/desktops/mate/marco/default.nix
@@ -10,7 +10,7 @@
   libgtop,
   libxdamage,
   libxpresent,
-  libXres,
+  libxres,
   libstartup_notification,
   zenity,
   glib,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgtop
     libxdamage
     libxpresent
-    libXres
+    libxres
     libstartup_notification
     gtk3
     zenity
diff --git a/pkgs/development/libraries/libwnck/2.nix b/pkgs/development/libraries/libwnck/2.nix
index e5ab98b8cc4d..73d79128de05 100644
--- a/pkgs/development/libraries/libwnck/2.nix
+++ b/pkgs/development/libraries/libwnck/2.nix
@@ -5,7 +5,7 @@
   pkg-config,
   gtk2,
   intltool,
-  xorg,
+  libxres,
   libx11,
 }:
 
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gtk2
     libx11
-    xorg.libXres
+    libxres
   ];
   # ?another optional: startup-notification
 
diff --git a/pkgs/development/libraries/libwnck/default.nix b/pkgs/development/libraries/libwnck/default.nix
index 8a246a8ac033..dbb478e62aba 100644
--- a/pkgs/development/libraries/libwnck/default.nix
+++ b/pkgs/development/libraries/libwnck/default.nix
@@ -14,7 +14,7 @@
   gtk3,
   pango,
   cairo,
-  libXres,
+  libxres,
   libxi,
   libstartup_notification,
   gettext,
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     libstartup_notification
     pango
     cairo
-    libXres
+    libxres
     libxi
   ];
 
diff --git a/pkgs/development/python-modules/ueberzug/default.nix b/pkgs/development/python-modules/ueberzug/default.nix
index 14949a7d1f2a..71d98a4f7849 100644
--- a/pkgs/development/python-modules/ueberzug/default.nix
+++ b/pkgs/development/python-modules/ueberzug/default.nix
@@ -6,7 +6,7 @@
   fetchPypi,
   libx11,
   libxext,
-  libXres,
+  libxres,
   meson-python,
   meson,
   pillow,
@@ -34,7 +34,7 @@ buildPythonPackage rec {
 
   buildInputs = [
     libx11
-    libXres
+    libxres
     libxext
   ];
 
