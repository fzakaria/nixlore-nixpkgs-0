From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brasero: 3.12.3 -> 3.12.4
Date: Wed, 28 Oct 2026 23:47:08 +0000
Message-ID: <580300.patch.f25b1d450209@nixpkgs.nixlore.dev>
In-Reply-To: <580300@nixpkgs.nixlore.dev>
References: <580300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580300/commits/f25b1d4502094948eefa55b02a73aeea1fff421a
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brasero-unwrapped/package.nix | 30 ++++++++++---------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/br/brasero-unwrapped/package.nix b/pkgs/by-name/br/brasero-unwrapped/package.nix
index c3de9670b44a..269bcc91f811 100644
--- a/pkgs/by-name/br/brasero-unwrapped/package.nix
+++ b/pkgs/by-name/br/brasero-unwrapped/package.nix
@@ -3,8 +3,13 @@
   lib,
   fetchurl,
   pkg-config,
+  meson,
+  ninja,
   gtk3,
+  shared-mime-info,
+  desktop-file-utils,
   itstool,
+  appstream,
   gst_all_1,
   libxml2,
   libnotify,
@@ -14,13 +19,15 @@
   libburn,
   libisofs,
   vcdimager,
+  totem-pl-parser,
+  tinysparql,
   wrapGAppsHook3,
   hicolor-icon-theme,
 }:
 
 let
   major = "3.12";
-  minor = "3";
+  minor = "4";
   binpath = lib.makeBinPath [
     dvdauthor
     vcdimager
@@ -33,13 +40,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/brasero/${major}/brasero-${finalAttrs.version}.tar.xz";
-    hash = "sha256-h3SerjOhQSB9GwC+IzttgEWYLtMkntS5ja4fOpdf6hU=";
+    hash = "sha256-MiYEmsQJaQk8V1b5iS5229oe/rEFzaMvOf1S9lR+1bM=";
   };
 
   nativeBuildInputs = [
     pkg-config
+    meson
+    ninja
+    shared-mime-info
+    desktop-file-utils
     itstool
-    intltool
+    appstream
     wrapGAppsHook3
   ];
 
@@ -50,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     libcanberra-gtk3
     libburn
     libisofs
+    totem-pl-parser
+    tinysparql
     hicolor-icon-theme
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
@@ -63,21 +76,10 @@ stdenv.mkDerivation (finalAttrs: {
   # will obviously not work on nix
   patches = [ ./remove-symlink-check.patch ];
 
-  enableParallelBuilding = true;
-
-  configureFlags = [
-    "--with-girdir=$out/share/gir-1.0"
-    "--with-typelibdir=$out/lib/girepository-1.0"
-  ];
-
   preFixup = ''
     gappsWrapperArgs+=(--prefix PATH : "${binpath}")
   '';
 
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-  };
-
   meta = {
     description = "Gnome CD/DVD Burner";
     homepage = "https://gitlab.gnome.org/GNOME/brasero";
