From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gthumb: clean up dependencies and improve available media types
Date: Mon, 30 Nov 2026 11:51:05 +0000
Message-ID: <595531.patch.af461c418ffc@nixpkgs.nixlore.dev>
In-Reply-To: <595531@nixpkgs.nixlore.dev>
References: <595531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595531/commits/af461c418ffc31a775f45d9bfd122e1866ddce36
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add `giflib` and `gst_all_1.gst-plugins-rs`: without `giflib` the meson
  `libgif` option silently disables GIF support and `gst-plugins-rs`
  provides the `gtk4paintablesink` used by the video viewer
- use plain `gst-plugins-good`: the GTK3 based `gtksink` from the `gtkSupport`
  override is useless in a GTK4 application and pulled GTK3 into the
  closure
- drop `gsettings-desktop-schemas` and `python3`, nothing uses them
  directly anymore (`gsettings-desktop-schemas` is still propagated by
  `gtk4` and thus picked up by `wrapGAppsHook4`) and drop the
  `patchShebangs` for a script that is never executed
- use `hash =`, sort arguments and `buildInputs` alphabetically

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gt/gthumb/package.nix | 49 ++++++++++++++----------------
 1 file changed, 22 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/gt/gthumb/package.nix b/pkgs/by-name/gt/gthumb/package.nix
index bd203c944a39..ca17c23657cc 100644
--- a/pkgs/by-name/gt/gthumb/package.nix
+++ b/pkgs/by-name/gt/gthumb/package.nix
@@ -1,32 +1,31 @@
 {
   stdenv,
   lib,
+  colord,
+  desktop-file-utils,
+  exiv2,
   fetchurl,
+  giflib,
+  glib,
   gnome,
-  pkg-config,
-  meson,
-  ninja,
-  exiv2,
-  libheif,
-  libjpeg,
-  libtiff,
-  libadwaita,
   gst_all_1,
-  libraw,
-  glib,
   gtk4,
-  libportal-gtk4,
-  gsettings-desktop-schemas,
+  lcms2,
+  libadwaita,
+  libheif,
+  libjpeg,
   libjxl,
+  libportal-gtk4,
+  libraw,
   librsvg,
+  libtiff,
   libwebp,
-  lcms2,
-  colord,
-  wrapGAppsHook4,
+  meson,
+  ninja,
+  pkg-config,
   shared-mime-info,
-  python3,
-  desktop-file-utils,
   vala,
+  wrapGAppsHook4,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -35,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gthumb/${lib.versions.majorMinor finalAttrs.version}/gthumb-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-N9F8jqsAELAB16bNp3bYHHP7Fpq8KPmpMOCvxXrIl40=";
+    hash = "sha256-N9F8jqsAELAB16bNp3bYHHP7Fpq8KPmpMOCvxXrIl40=";
   };
 
   strictDeps = true;
@@ -45,20 +44,20 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    python3
-    wrapGAppsHook4
     vala
+    wrapGAppsHook4
   ];
 
   buildInputs = [
     colord
     exiv2
+    giflib
     glib
-    gsettings-desktop-schemas
-    gst_all_1.gst-plugins-base
-    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
     gst_all_1.gst-libav
     gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-rs # for gtk4paintablesink
     gst_all_1.gst-plugins-ugly
     gtk4
     lcms2
@@ -73,10 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     libwebp
   ];
 
-  postPatch = ''
-    patchShebangs po/make-potfiles-in.py
-  '';
-
   preFixup = ''
     gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share")
   '';
