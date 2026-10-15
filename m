From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gthumb: 3.12.11 -> 4.0
Date: Thu, 15 Oct 2026 13:56:28 +0000
Message-ID: <574468.patch.f9907ad84f7f@nixpkgs.nixlore.dev>
In-Reply-To: <574468@nixpkgs.nixlore.dev>
References: <574468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574468/commits/f9907ad84f7ff8dd3e340e8fc777d225df3d344d
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gthumb/package.nix | 38 ++++++++++--------------------
 1 file changed, 13 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/gt/gthumb/package.nix b/pkgs/by-name/gt/gthumb/package.nix
index 6d41e5848764..8b8a9453e59f 100644
--- a/pkgs/by-name/gt/gthumb/package.nix
+++ b/pkgs/by-name/gt/gthumb/package.nix
@@ -10,54 +10,47 @@
   libheif,
   libjpeg,
   libtiff,
+  libadwaita,
   gst_all_1,
   libraw,
   glib,
-  gtk3,
+  gtk4,
+  libportal-gtk4,
   gsettings-desktop-schemas,
   libjxl,
   librsvg,
   libwebp,
-  libx11,
   lcms2,
-  bison,
-  brasero,
-  flex,
-  clutter-gtk,
   colord,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   shared-mime-info,
   python3,
   desktop-file-utils,
-  itstool,
+  vala,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gthumb";
-  version = "3.12.11";
+  version = "4.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gthumb/${lib.versions.majorMinor finalAttrs.version}/gthumb-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-HDGuxNoV7Ma6AcAa8LH4JTf7JQuXDIboBm1enDEfZIE=";
+    sha256 = "sha256-okqqcrVjf0kJfe3JwUGjNhXadw0CkxXzKF6/IVbPe2E=";
   };
 
   strictDeps = true;
 
   nativeBuildInputs = [
-    bison
     desktop-file-utils
-    flex
-    itstool
     meson
     ninja
     pkg-config
     python3
-    wrapGAppsHook3
+    wrapGAppsHook4
+    vala
   ];
 
   buildInputs = [
-    brasero
-    clutter-gtk
     colord
     exiv2
     glib
@@ -67,25 +60,21 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-libav
     gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-ugly
-    gtk3
+    gtk4
     lcms2
+    libadwaita
     libheif
     libjpeg
     libjxl
+    libportal-gtk4
     libraw
     librsvg
     libtiff
     libwebp
-    libx11
   ];
 
   postPatch = ''
-    chmod +x gthumb/make-gthumb-h.py
-
-    patchShebangs data/gschemas/make-enums.py \
-      gthumb/make-gthumb-h.py \
-      po/make-potfiles-in.py \
-      gthumb/make-authors-tab.py
+    patchShebangs po/make-potfiles-in.py
   '';
 
   preFixup = ''
@@ -95,7 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "gthumb";
-      versionPolicy = "odd-unstable";
     };
   };
 
