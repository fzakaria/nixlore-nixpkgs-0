From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] gwyddion: 2.71 -> 3.12
Date: Thu, 12 Nov 2026 11:09:20 +0000
Message-ID: <587132.patch.4bc81fbeb1ea@nixpkgs.nixlore.dev>
In-Reply-To: <587132@nixpkgs.nixlore.dev>
References: <587132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587132/commits/4bc81fbeb1ea79c78c5e30036f00e5754964a48d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream still lists version 2.71 as the latest stable[1], but the
sourceforge websites allows to grab version 3.12 too.

[1]: https://gwyddion.net/download.php
---
 pkgs/by-name/gw/gwyddion/codegen.patch | 22 ---------
 pkgs/by-name/gw/gwyddion/package.nix   | 64 ++++++++++++++------------
 2 files changed, 34 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/gw/gwyddion/codegen.patch

diff --git a/pkgs/by-name/gw/gwyddion/codegen.patch b/pkgs/by-name/gw/gwyddion/codegen.patch
deleted file mode 100644
index eb306d99f8a3..000000000000
--- a/pkgs/by-name/gw/gwyddion/codegen.patch
+++ /dev/null
@@ -1,22 +0,0 @@
---- gwyddion-2.55.orig/configure	2019-11-04 01:25:31.000000000 -0800
-+++ gwyddion-2.55/configure	2020-03-20 18:49:43.860452655 -0700
-@@ -18560,7 +18560,7 @@
- fi
-   if test "x$embed_pygtk" = xno; then
-     if test "x$PYGTK_CODEGENDIR" = 'x'; then
--      PYGTK_CODEGENDIR=`$PKG_CONFIG --variable=codegendir pygtk-2.0`
-+      PYGTK_CODEGENDIR=`$PKG_CONFIG --variable=codegendir pygobject-2.0`
-     fi
-   else
-     # Some silly OSes want to remove pygtk2.  We can build pygwy without
---- gwyddion-2.55.orig/configure.ac	2019-11-04 01:25:16.000000000 -0800
-+++ gwyddion-2.55/configure.ac	2020-03-20 18:52:55.042724547 -0700
-@@ -270,7 +270,7 @@
-                     [embed_pygtk=yes; pygwy_warn=" (embedded pygtk2)"])
-   if test "x$embed_pygtk" = xno; then
-     if test "x$PYGTK_CODEGENDIR" = 'x'; then
--      PYGTK_CODEGENDIR=`$PKG_CONFIG --variable=codegendir pygtk-2.0`
-+      PYGTK_CODEGENDIR=`$PKG_CONFIG --variable=codegendir pygobject-2.0`
-     fi
-   else
-     # Some silly OSes want to remove pygtk2.  We can build pygwy without
diff --git a/pkgs/by-name/gw/gwyddion/package.nix b/pkgs/by-name/gw/gwyddion/package.nix
index 83eb31e6b0e0..b16d5b9e25d4 100644
--- a/pkgs/by-name/gw/gwyddion/package.nix
+++ b/pkgs/by-name/gw/gwyddion/package.nix
@@ -5,11 +5,17 @@
 
   # nativeBuildInputs
   pkg-config,
-  file,
+  gettext,
+  glib,
+  gobject-introspection,
+  python3,
+  wrapGAppsHook3,
 
   # buildInputs
-  gtk2,
+  gtk3,
   fftw,
+  libpng,
+  zlib,
   openexrSupport ? true,
   openexr,
   libzipSupport ? true,
@@ -18,56 +24,54 @@
   libxml2,
   libwebpSupport ? true,
   libwebp,
-  libXmuSupport ? false,
-  libxmu,
-  libxsltSupport ? true,
-  libxslt,
+  jsonGlibSupport ? true,
+  json-glib,
   fitsSupport ? true,
   cfitsio,
-  zlibSupport ? true,
-  zlib,
-  libpngSupport ? true,
-  libpng,
+  hdf5Support ? true,
+  hdf5,
+  bzip2Support ? true,
+  bzip2,
+  zstdSupport ? true,
+  zstd,
   openglSupport ? !stdenv.hostPlatform.isDarwin,
-  gtkglext,
-  libGL,
+  libepoxy,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gwyddion";
-  version = "2.71";
+  version = "3.12";
 
   src = fetchurl {
     url = "mirror://sourceforge/gwyddion/gwyddion-${finalAttrs.version}.tar.xz";
-    hash = "sha256-LfchvvzL5NXuK6Vksy5pNB+M4d5jfiBFg4oJotRrXbo=";
+    hash = "sha256-1EWh9LcLO3xe5OnNHT0VPhWhNZIzk3YC/b9HGFx0xYg=";
   };
-  patches = [
-    # Corrects problems with python support, but should apply cleanly
-    # regardless of whether python support is enabled, and have no effects if
-    # it is disabled.
-    ./codegen.patch
-  ];
 
   nativeBuildInputs = [
     pkg-config
+    gettext
+    glib # glib-mkenums, glib-genmarshal
+    gobject-introspection
+    python3
+    wrapGAppsHook3
   ];
 
   buildInputs = [
-    gtk2
+    glib
+    gtk3
     fftw
+    libpng
+    zlib
   ]
-  ++ lib.optionals openglSupport [
-    gtkglext
-    libGL
-  ]
+  ++ lib.optional openglSupport libepoxy
   ++ lib.optional openexrSupport openexr
-  ++ lib.optional libXmuSupport libxmu
   ++ lib.optional fitsSupport cfitsio
-  ++ lib.optional libpngSupport libpng
-  ++ lib.optional libxsltSupport libxslt
+  ++ lib.optional hdf5Support hdf5
   ++ lib.optional libxml2Support libxml2
   ++ lib.optional libwebpSupport libwebp
-  ++ lib.optional zlibSupport zlib
+  ++ lib.optional jsonGlibSupport json-glib
+  ++ lib.optional bzip2Support bzip2
+  ++ lib.optional zstdSupport zstd
   ++ lib.optional libzipSupport libzip;
 
   meta = {
@@ -90,6 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     # never built on aarch64-darwin since first introduction in nixpkgs
     broken = stdenv.hostPlatform.isDarwin;
-    mainProgram = "gwyddion";
+    mainProgram = "gwyddion3";
   };
 })
