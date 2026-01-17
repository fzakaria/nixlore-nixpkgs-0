From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/32] goocanvas_{1,2,3}: move to pkgs/by-name, rename from goocanvas{,23}
Date: Sat, 17 Jan 2026 00:06:12 +0000
Message-ID: <480855.patch.b819e031548a@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/b819e031548a4b827653275fa0e52cdb78ac32e9
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds

I removed the "default" goocanvas because it was stuck on the old and
deprecated goocanvas 1. Newer goocanvas versions are incompatible with
old ones.
---
 pkgs/by-name/ak/akira-unstable/package.nix    |  4 +-
 pkgs/by-name/gn/gnome-inform7/package.nix     |  4 +-
 pkgs/by-name/go/goocanvas_1/package.nix       | 44 ++++++++++
 pkgs/by-name/go/goocanvas_2/package.nix       | 80 +++++++++++++++++++
 pkgs/by-name/go/goocanvas_3/gcc14-fix.patch   | 36 +++++++++
 pkgs/by-name/go/goocanvas_3/package.nix       | 80 +++++++++++++++++++
 pkgs/by-name/go/goocanvasmm2/package.nix      |  4 +-
 pkgs/by-name/gp/gpredict-unstable/package.nix |  4 +-
 pkgs/by-name/gp/gpredict/package.nix          |  4 +-
 pkgs/by-name/oc/ocrfeeder/package.nix         |  4 +-
 pkgs/by-name/pd/pdf-quench/package.nix        |  2 +-
 pkgs/by-name/so/soundtracker/package.nix      |  4 +-
 pkgs/by-name/tr/tryton/package.nix            |  4 +-
 pkgs/development/libraries/goocanvas/2.x.nix  | 80 -------------------
 pkgs/development/libraries/goocanvas/3.x.nix  | 80 -------------------
 .../libraries/goocanvas/default.nix           | 44 ----------
 .../libraries/goocanvas/gcc14-fix.patch       | 36 ---------
 .../python-modules/goocalendar/default.nix    |  4 +-
 pkgs/top-level/aliases.nix                    |  3 +
 pkgs/top-level/all-packages.nix               |  4 -
 pkgs/top-level/perl-packages.nix              |  6 +-
 21 files changed, 265 insertions(+), 266 deletions(-)
 create mode 100644 pkgs/by-name/go/goocanvas_1/package.nix
 create mode 100644 pkgs/by-name/go/goocanvas_2/package.nix
 create mode 100644 pkgs/by-name/go/goocanvas_3/gcc14-fix.patch
 create mode 100644 pkgs/by-name/go/goocanvas_3/package.nix
 delete mode 100644 pkgs/development/libraries/goocanvas/2.x.nix
 delete mode 100644 pkgs/development/libraries/goocanvas/3.x.nix
 delete mode 100644 pkgs/development/libraries/goocanvas/default.nix
 delete mode 100644 pkgs/development/libraries/goocanvas/gcc14-fix.patch

diff --git a/pkgs/by-name/ak/akira-unstable/package.nix b/pkgs/by-name/ak/akira-unstable/package.nix
index 006315c43ef0..4af6b8f8ab8b 100644
--- a/pkgs/by-name/ak/akira-unstable/package.nix
+++ b/pkgs/by-name/ak/akira-unstable/package.nix
@@ -13,7 +13,7 @@
   wrapGAppsHook3,
   cairo,
   glib,
-  goocanvas3,
+  goocanvas_3,
   gtk3,
   gtksourceview3,
   json-glib,
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     cairo
     glib
-    goocanvas3
+    goocanvas_3
     pantheon.granite
     gtk3
     gtksourceview3
diff --git a/pkgs/by-name/gn/gnome-inform7/package.nix b/pkgs/by-name/gn/gnome-inform7/package.nix
index 7641a6deb55a..3a3aaeccc1bc 100644
--- a/pkgs/by-name/gn/gnome-inform7/package.nix
+++ b/pkgs/by-name/gn/gnome-inform7/package.nix
@@ -24,7 +24,7 @@
   gtksourceview3,
   gspell,
   libxml2,
-  goocanvas2,
+  goocanvas_2,
   libplist,
   glib,
   gst_all_1,
@@ -126,7 +126,7 @@ stdenv.mkDerivation {
     gspell
     # webkitgtk_4_0
     libxml2
-    goocanvas2
+    goocanvas_2
     libplist
     ratify
     chimara
diff --git a/pkgs/by-name/go/goocanvas_1/package.nix b/pkgs/by-name/go/goocanvas_1/package.nix
new file mode 100644
index 000000000000..d51c5814adc6
--- /dev/null
+++ b/pkgs/by-name/go/goocanvas_1/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gtk2,
+  cairo,
+  glib,
+  pkg-config,
+  gnome,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "goocanvas";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/goocanvas/${lib.versions.majorMinor finalAttrs.version}/goocanvas-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-HAcu+IVnytJB+0rd7ibpvZZ0GxUD/3NtHBUvpthlcR4=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    gtk2
+    cairo
+    glib
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "goocanvas";
+      versionPolicy = "odd-unstable";
+      freeze = true;
+    };
+  };
+
+  meta = {
+    description = "Canvas widget for GTK based on the the Cairo 2D library";
+    homepage = "https://gitlab.gnome.org/Archive/goocanvas";
+    license = lib.licenses.lgpl2;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/go/goocanvas_2/package.nix b/pkgs/by-name/go/goocanvas_2/package.nix
new file mode 100644
index 000000000000..ab1137530cee
--- /dev/null
+++ b/pkgs/by-name/go/goocanvas_2/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  pkg-config,
+  gettext,
+  gtk-doc,
+  gobject-introspection,
+  python3,
+  gtk3,
+  cairo,
+  glib,
+  gnome,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "goocanvas";
+  version = "2.0.4";
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/goocanvas/2.0/goocanvas-${version}.tar.xz";
+    sha256 = "141fm7mbqib0011zmkv3g8vxcjwa7hypmq71ahdyhnj2sjvy4a67";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    gtk-doc
+    python3
+    gobject-introspection
+  ];
+  buildInputs = [
+    gtk3
+    cairo
+    glib
+  ];
+
+  # add fedora patch to fix gcc-14 build
+  # https://src.fedoraproject.org/rpms/goocanvas2/tree/main
+  patches = [
+    (fetchpatch {
+      name = "goocanvas-2.0.4-Fix-building-with-GCC-14.patch";
+      hash = "sha256-9uqqC1uKZF9TDz5dfDTKSRCmjEiuvqkLnZ9w6U+q2TI=";
+      url = "https://src.fedoraproject.org/rpms/goocanvas2/raw/e799612a277262a0c6bd03db10a6ee9ca7871b9c/f/goocanvas-2.0.4-Fix-building-with-GCC-14.patch";
+    })
+  ];
+
+  configureFlags = [
+    "--disable-python"
+  ];
+
+  env = {
+    PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_GIRDIR = "$(dev)/share/gir-1.0";
+    PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_TYPELIBDIR = "$(out)/lib/girepository-1.0";
+  };
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      attrPath = "goocanvas${lib.versions.major version}";
+      packageName = "goocanvas";
+      versionPolicy = "odd-unstable";
+      freeze = true;
+    };
+  };
+
+  meta = {
+    description = "Canvas widget for GTK based on the the Cairo 2D library";
+    homepage = "https://gitlab.gnome.org/Archive/goocanvas";
+    license = lib.licenses.lgpl2;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/go/goocanvas_3/gcc14-fix.patch b/pkgs/by-name/go/goocanvas_3/gcc14-fix.patch
new file mode 100644
index 000000000000..9745d83c421b
--- /dev/null
+++ b/pkgs/by-name/go/goocanvas_3/gcc14-fix.patch
@@ -0,0 +1,36 @@
+From d025d0eeae1c5266063bdc1476dbdff121bcfa57 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Petr=20P=C3=ADsa=C5=99?= <ppisar@redhat.com>
+Date: Wed, 31 Jan 2024 17:44:59 +0100
+Subject: [PATCH] Fix building with GCC 14
+
+GCC 14 becomes stricter regarging pointer types:
+
+goocanvasitemsimple.c: In function 'goo_canvas_item_simple_set_model':
+goocanvasitemsimple.c:1539:15: error: assignment to 'GooCanvasItemModelSimple *' {aka 'struct _GooCanvasItemModelSimple *'} from incompatible pointer type 'GooCanvasItemModel *' {aka 'struct _GooCanvasItemModel *'} [-Wincompatible-pointer-types]
+ 1539 |   item->model = g_object_ref (model);
+      |               ^
+make[3]: *** [Makefile:595: goocanvasitemsimple.lo] Error 1
+
+It looks like missing a pointer cast.
+
+<https://bugzilla.redhat.com/show_bug.cgi?id=2261209>
+---
+ src/goocanvasitemsimple.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/goocanvasitemsimple.c b/src/goocanvasitemsimple.c
+index 19b3424..28edc77 100644
+--- a/src/goocanvasitemsimple.c
++++ b/src/goocanvasitemsimple.c
+@@ -1536,7 +1536,7 @@ goo_canvas_item_simple_set_model (GooCanvasItemSimple  *item,
+   goo_canvas_item_simple_free_data (item->simple_data);
+   g_slice_free (GooCanvasItemSimpleData, item->simple_data);
+ 
+-  item->model = g_object_ref (model);
++  item->model = (GooCanvasItemModelSimple *) g_object_ref (model);
+   item->simple_data = &item->model->simple_data;
+ 
+   if (accessibility_enabled)
+-- 
+GitLab
+
diff --git a/pkgs/by-name/go/goocanvas_3/package.nix b/pkgs/by-name/go/goocanvas_3/package.nix
new file mode 100644
index 000000000000..4d37b3f307da
--- /dev/null
+++ b/pkgs/by-name/go/goocanvas_3/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  pkg-config,
+  gettext,
+  gobject-introspection,
+  gtk-doc,
+  python3,
+  cairo,
+  gtk3,
+  glib,
+  gnome,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "goocanvas";
+  version = "3.0.0";
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/goocanvas/${lib.versions.majorMinor finalAttrs.version}/goocanvas-${finalAttrs.version}.tar.xz";
+    sha256 = "06j05g2lmwvklmv51xsb7gm7rszcarhm01sal41jfp0qzrbpa2k7";
+  };
+
+  patches = [
+    # This broke due to the introduction of anubis
+    /*
+      (fetchpatch {
+        url = "https://gitlab.gnome.org/Archive/goocanvas/-/commit/d025d0eeae1c5266063bdc1476dbdff121bcfa57.patch";
+        hash = "sha256-9uqqC1uKZF9TDz5dfDTKSRCmjEiuvqkLnZ9w6U+q2TI=";
+      })
+    */
+    ./gcc14-fix.patch
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    gobject-introspection
+    gtk-doc
+    python3
+  ];
+
+  buildInputs = [
+    cairo
+    gtk3
+    glib
+  ];
+
+  env = {
+    PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_GIRDIR = "$(dev)/share/gir-1.0";
+    PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_TYPELIBDIR = "$(out)/lib/girepository-1.0";
+  };
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      attrPath = "${finalAttrs.pname}${lib.versions.major finalAttrs.version}";
+      packageName = finalAttrs.pname;
+      versionPolicy = "odd-unstable";
+    };
+  };
+
+  meta = {
+    description = "Canvas widget for GTK based on the the Cairo 2D library";
+    homepage = "https://gitlab.gnome.org/Archive/goocanvas";
+    license = lib.licenses.lgpl2Plus; # The license contains the "or later" clause
+    maintainers = with lib.maintainers; [
+      bobby285271
+      pandapip1
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/go/goocanvasmm2/package.nix b/pkgs/by-name/go/goocanvasmm2/package.nix
index 61ea379b1b46..04f5476958a6 100644
--- a/pkgs/by-name/go/goocanvasmm2/package.nix
+++ b/pkgs/by-name/go/goocanvasmm2/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
-  goocanvas2,
+  goocanvas_2,
   gtkmm3,
   gnome,
 }:
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   propagatedBuildInputs = [
     gtkmm3
-    goocanvas2
+    goocanvas_2
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/gp/gpredict-unstable/package.nix b/pkgs/by-name/gp/gpredict-unstable/package.nix
index ece1d7dbf747..c5aee98340e0 100644
--- a/pkgs/by-name/gp/gpredict-unstable/package.nix
+++ b/pkgs/by-name/gp/gpredict-unstable/package.nix
@@ -1,13 +1,13 @@
 {
   lib,
   fetchFromGitHub,
-  goocanvas3,
+  goocanvas_3,
   nix-update-script,
   gpredict,
 }:
 
 (gpredict.override {
-  goocanvas2 = goocanvas3;
+  goocanvas_2 = goocanvas_3;
 }).overrideAttrs
   (finalAttrs: {
     version = "2.2.1-unstable-2025-09-20";
diff --git a/pkgs/by-name/gp/gpredict/package.nix b/pkgs/by-name/gp/gpredict/package.nix
index b9adf285d466..c44036ffd038 100644
--- a/pkgs/by-name/gp/gpredict/package.nix
+++ b/pkgs/by-name/gp/gpredict/package.nix
@@ -9,7 +9,7 @@
   gtk3,
   glib,
   curl,
-  goocanvas2,
+  goocanvas_2,
   gpsd,
   hamlib_4,
   wrapGAppsHook3,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     glib
     gtk3
-    goocanvas2
+    goocanvas_2
     gpsd
     hamlib_4
   ];
diff --git a/pkgs/by-name/oc/ocrfeeder/package.nix b/pkgs/by-name/oc/ocrfeeder/package.nix
index 5dc36c45b4ca..6e3dc16283b8 100644
--- a/pkgs/by-name/oc/ocrfeeder/package.nix
+++ b/pkgs/by-name/oc/ocrfeeder/package.nix
@@ -9,7 +9,7 @@
   libxml2,
   gobject-introspection,
   gtk3,
-  goocanvas2,
+  goocanvas_2,
   gtkspell3,
   isocodes,
   python3,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gtk3
-    goocanvas2
+    goocanvas_2
     gtkspell3
     isocodes
     (python3.withPackages (
diff --git a/pkgs/by-name/pd/pdf-quench/package.nix b/pkgs/by-name/pd/pdf-quench/package.nix
index cdd8d2cc0f4f..77f7ff8a12da 100644
--- a/pkgs/by-name/pd/pdf-quench/package.nix
+++ b/pkgs/by-name/pd/pdf-quench/package.nix
@@ -24,7 +24,7 @@ python3.pkgs.buildPythonApplication {
   ];
   buildInputs = with pkgs; [
     gtk3
-    goocanvas2
+    goocanvas_2
     poppler_gi
   ];
   propagatedBuildInputs = with python3.pkgs; [
diff --git a/pkgs/by-name/so/soundtracker/package.nix b/pkgs/by-name/so/soundtracker/package.nix
index 68dee8f6eda1..ff844e72587c 100644
--- a/pkgs/by-name/so/soundtracker/package.nix
+++ b/pkgs/by-name/so/soundtracker/package.nix
@@ -9,7 +9,7 @@
   SDL,
   jack2,
   audiofile,
-  goocanvas, # graphical envelope editing
+  goocanvas_1, # graphical envelope editing
   libxml2,
   libsndfile,
   libpulseaudio,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL # found by AM_PATH_SDL
     jack2
     audiofile
-    goocanvas
+    goocanvas_1
     libxml2 # found by PKG_CHECK_MODULES
     libsndfile
   ]
diff --git a/pkgs/by-name/tr/tryton/package.nix b/pkgs/by-name/tr/tryton/package.nix
index 88461e1ca578..38be9993f62a 100644
--- a/pkgs/by-name/tr/tryton/package.nix
+++ b/pkgs/by-name/tr/tryton/package.nix
@@ -10,7 +10,7 @@
   gtkspell3,
   adwaita-icon-theme,
   glib,
-  goocanvas2,
+  goocanvas_2,
   gdk-pixbuf,
   pango,
   fontconfig,
@@ -48,7 +48,7 @@ python3Packages.buildPythonApplication rec {
     gdk-pixbuf
     glib
     adwaita-icon-theme
-    goocanvas2
+    goocanvas_2
     fontconfig
     freetype
     gtk3
diff --git a/pkgs/development/libraries/goocanvas/2.x.nix b/pkgs/development/libraries/goocanvas/2.x.nix
deleted file mode 100644
index ab1137530cee..000000000000
--- a/pkgs/development/libraries/goocanvas/2.x.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  gettext,
-  gtk-doc,
-  gobject-introspection,
-  python3,
-  gtk3,
-  cairo,
-  glib,
-  gnome,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "goocanvas";
-  version = "2.0.4";
-
-  outputs = [
-    "out"
-    "dev"
-    "devdoc"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/goocanvas/2.0/goocanvas-${version}.tar.xz";
-    sha256 = "141fm7mbqib0011zmkv3g8vxcjwa7hypmq71ahdyhnj2sjvy4a67";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    gtk-doc
-    python3
-    gobject-introspection
-  ];
-  buildInputs = [
-    gtk3
-    cairo
-    glib
-  ];
-
-  # add fedora patch to fix gcc-14 build
-  # https://src.fedoraproject.org/rpms/goocanvas2/tree/main
-  patches = [
-    (fetchpatch {
-      name = "goocanvas-2.0.4-Fix-building-with-GCC-14.patch";
-      hash = "sha256-9uqqC1uKZF9TDz5dfDTKSRCmjEiuvqkLnZ9w6U+q2TI=";
-      url = "https://src.fedoraproject.org/rpms/goocanvas2/raw/e799612a277262a0c6bd03db10a6ee9ca7871b9c/f/goocanvas-2.0.4-Fix-building-with-GCC-14.patch";
-    })
-  ];
-
-  configureFlags = [
-    "--disable-python"
-  ];
-
-  env = {
-    PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_GIRDIR = "$(dev)/share/gir-1.0";
-    PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_TYPELIBDIR = "$(out)/lib/girepository-1.0";
-  };
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      attrPath = "goocanvas${lib.versions.major version}";
-      packageName = "goocanvas";
-      versionPolicy = "odd-unstable";
-      freeze = true;
-    };
-  };
-
-  meta = {
-    description = "Canvas widget for GTK based on the the Cairo 2D library";
-    homepage = "https://gitlab.gnome.org/Archive/goocanvas";
-    license = lib.licenses.lgpl2;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/goocanvas/3.x.nix b/pkgs/development/libraries/goocanvas/3.x.nix
deleted file mode 100644
index 4d37b3f307da..000000000000
--- a/pkgs/development/libraries/goocanvas/3.x.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  gettext,
-  gobject-introspection,
-  gtk-doc,
-  python3,
-  cairo,
-  gtk3,
-  glib,
-  gnome,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "goocanvas";
-  version = "3.0.0";
-
-  outputs = [
-    "out"
-    "dev"
-    "devdoc"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/goocanvas/${lib.versions.majorMinor finalAttrs.version}/goocanvas-${finalAttrs.version}.tar.xz";
-    sha256 = "06j05g2lmwvklmv51xsb7gm7rszcarhm01sal41jfp0qzrbpa2k7";
-  };
-
-  patches = [
-    # This broke due to the introduction of anubis
-    /*
-      (fetchpatch {
-        url = "https://gitlab.gnome.org/Archive/goocanvas/-/commit/d025d0eeae1c5266063bdc1476dbdff121bcfa57.patch";
-        hash = "sha256-9uqqC1uKZF9TDz5dfDTKSRCmjEiuvqkLnZ9w6U+q2TI=";
-      })
-    */
-    ./gcc14-fix.patch
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    gobject-introspection
-    gtk-doc
-    python3
-  ];
-
-  buildInputs = [
-    cairo
-    gtk3
-    glib
-  ];
-
-  env = {
-    PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_GIRDIR = "$(dev)/share/gir-1.0";
-    PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_TYPELIBDIR = "$(out)/lib/girepository-1.0";
-  };
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      attrPath = "${finalAttrs.pname}${lib.versions.major finalAttrs.version}";
-      packageName = finalAttrs.pname;
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = {
-    description = "Canvas widget for GTK based on the the Cairo 2D library";
-    homepage = "https://gitlab.gnome.org/Archive/goocanvas";
-    license = lib.licenses.lgpl2Plus; # The license contains the "or later" clause
-    maintainers = with lib.maintainers; [
-      bobby285271
-      pandapip1
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/development/libraries/goocanvas/default.nix b/pkgs/development/libraries/goocanvas/default.nix
deleted file mode 100644
index d51c5814adc6..000000000000
--- a/pkgs/development/libraries/goocanvas/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gtk2,
-  cairo,
-  glib,
-  pkg-config,
-  gnome,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "goocanvas";
-  version = "1.0.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/goocanvas/${lib.versions.majorMinor finalAttrs.version}/goocanvas-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-HAcu+IVnytJB+0rd7ibpvZZ0GxUD/3NtHBUvpthlcR4=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    gtk2
-    cairo
-    glib
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "goocanvas";
-      versionPolicy = "odd-unstable";
-      freeze = true;
-    };
-  };
-
-  meta = {
-    description = "Canvas widget for GTK based on the the Cairo 2D library";
-    homepage = "https://gitlab.gnome.org/Archive/goocanvas";
-    license = lib.licenses.lgpl2;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/development/libraries/goocanvas/gcc14-fix.patch b/pkgs/development/libraries/goocanvas/gcc14-fix.patch
deleted file mode 100644
index 9745d83c421b..000000000000
--- a/pkgs/development/libraries/goocanvas/gcc14-fix.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-From d025d0eeae1c5266063bdc1476dbdff121bcfa57 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Petr=20P=C3=ADsa=C5=99?= <ppisar@redhat.com>
-Date: Wed, 31 Jan 2024 17:44:59 +0100
-Subject: [PATCH] Fix building with GCC 14
-
-GCC 14 becomes stricter regarging pointer types:
-
-goocanvasitemsimple.c: In function 'goo_canvas_item_simple_set_model':
-goocanvasitemsimple.c:1539:15: error: assignment to 'GooCanvasItemModelSimple *' {aka 'struct _GooCanvasItemModelSimple *'} from incompatible pointer type 'GooCanvasItemModel *' {aka 'struct _GooCanvasItemModel *'} [-Wincompatible-pointer-types]
- 1539 |   item->model = g_object_ref (model);
-      |               ^
-make[3]: *** [Makefile:595: goocanvasitemsimple.lo] Error 1
-
-It looks like missing a pointer cast.
-
-<https://bugzilla.redhat.com/show_bug.cgi?id=2261209>
----
- src/goocanvasitemsimple.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/goocanvasitemsimple.c b/src/goocanvasitemsimple.c
-index 19b3424..28edc77 100644
---- a/src/goocanvasitemsimple.c
-+++ b/src/goocanvasitemsimple.c
-@@ -1536,7 +1536,7 @@ goo_canvas_item_simple_set_model (GooCanvasItemSimple  *item,
-   goo_canvas_item_simple_free_data (item->simple_data);
-   g_slice_free (GooCanvasItemSimpleData, item->simple_data);
- 
--  item->model = g_object_ref (model);
-+  item->model = (GooCanvasItemModelSimple *) g_object_ref (model);
-   item->simple_data = &item->model->simple_data;
- 
-   if (accessibility_enabled)
--- 
-GitLab
-
diff --git a/pkgs/development/python-modules/goocalendar/default.nix b/pkgs/development/python-modules/goocalendar/default.nix
index ffa6f7c57c6b..691e82319091 100644
--- a/pkgs/development/python-modules/goocalendar/default.nix
+++ b/pkgs/development/python-modules/goocalendar/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   gobject-introspection,
-  goocanvas2,
+  goocanvas_2,
   gtk3,
   pkg-config,
   pygobject3,
@@ -29,7 +29,7 @@ buildPythonPackage rec {
 
   buildInputs = [
     gtk3
-    goocanvas2
+    goocanvas_2
   ];
 
   # No upstream tests available
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fce5d3e9669c..1acca69f2bd7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -746,6 +746,9 @@ mapAliases {
   godot_4_3-export-templates = throw "'godot_4_3-export-templates' has been renamed to/replaced by 'godot_4_3-export-templates-bin'"; # Converted to throw 2025-10-27
   godot_4_4-export-templates = throw "'godot_4_4-export-templates' has been renamed to/replaced by 'godot_4_4-export-templates-bin'"; # Converted to throw 2025-10-27
   goldwarden = throw "'goldwarden' has been removed, as it no longer works with new Bitwarden versions and is abandoned upstream"; # Added 2025-09-16
+  goocanvas2 = warnAlias "'goocanvas2' has been renamed to goocanvas_2" goocanvas_2; # Added 2026-01-17
+  goocanvas3 = warnAlias "'goocanvas3' has been renamed to goocanvas_3" goocanvas_3; # Added 2026-01-17
+  goocanvas = warnAlias "'goocanvas' has been renamed to goocanvas_1" goocanvas_1; # Added 2026-01-17
   gphotos-sync = throw "'gphotos-sync' has been removed, as it was archived upstream due to API changes that ceased its functions"; # Added 2025-11-06
   gprbuild-boot = throw "'gprbuild-boot' has been renamed to/replaced by 'gnatPackages.gprbuild-boot'"; # Converted to throw 2025-10-27
   gpxsee-qt5 = throw "gpxsee-qt5 was removed, use gpxsee instead"; # Added 2025-09-09
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 566cb5480b7c..393f16618ca8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6961,10 +6961,6 @@ with pkgs;
     nixStoreDir = config.nix.storeDir or builtins.storeDir;
   };
 
-  goocanvas = callPackage ../development/libraries/goocanvas { };
-  goocanvas2 = callPackage ../development/libraries/goocanvas/2.x.nix { };
-  goocanvas3 = callPackage ../development/libraries/goocanvas/3.x.nix { };
-
   gst_all_1 = recurseIntoAttrs (callPackage ../development/libraries/gstreamer { });
 
   grantlee = libsForQt5.callPackage ../development/libraries/grantlee { };
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e15319aa85d9..794780172218 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -14952,7 +14952,7 @@ with self;
       hash = "sha256-DFiMUH7tXmLRLtHMHkkcb/Oh9ZxPs9Q14UIUs3qzklE=";
     };
     propagatedBuildInputs = [
-      pkgs.goocanvas
+      pkgs.goocanvas_1
       pkgs.gtk2
       Gtk2
     ];
@@ -14975,7 +14975,7 @@ with self;
     };
     buildInputs = [ pkgs.gtk3 ];
     propagatedBuildInputs = [
-      pkgs.goocanvas2
+      pkgs.goocanvas_2
       Gtk3
     ];
     meta = {
@@ -14995,7 +14995,7 @@ with self;
       hash = "sha256-uoBnNuvMnePYFBp2Omgr3quxy4cCveKZrf1XSs6HUFI=";
     };
     propagatedBuildInputs = [
-      pkgs.goocanvas2
+      pkgs.goocanvas_2
       Gtk3
     ];
     meta = {
