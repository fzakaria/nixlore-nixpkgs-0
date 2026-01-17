From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/32] gtk{2,3,4}: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:14 +0000
Message-ID: <480855.patch.23d433a5dcda@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/23d433a5dcda8e191b68139bcf4e6fddb368c23d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds

I unfortunately had to duplicate the setup hooks, however i think it
is ok because they don't change a lot.
---
 .../gt/gtk2/hooks/clean-immodules-cache.sh    |  15 +
 .../gt/gtk2/hooks/drop-icon-theme-cache.sh    |  19 +
 pkgs/by-name/gt/gtk2/package.nix              | 180 ++++++++++
 pkgs/by-name/gt/gtk2/patches/2.0-clang.patch  |  49 +++
 .../gt/gtk2/patches/2.0-darwin-x11.patch      |  22 ++
 ...ugzilla_557780_306776_freeciv_darwin.patch |  54 +++
 .../gt/gtk2/patches/2.0-immodules.cache.patch |  27 ++
 .../gt/gtk2/patches/gtk2-theme-paths.patch    |  40 +++
 .../gt/gtk3/hooks/clean-immodules-cache.sh    |  15 +
 .../gt/gtk3/hooks/drop-icon-theme-cache.sh    |  19 +
 pkgs/by-name/gt/gtk3/package.nix              | 305 ++++++++++++++++
 ...etting-fallback-compute-DPI-properly.patch |  34 ++
 .../gt/gtk3/patches/3.0-darwin-x11.patch      |  28 ++
 .../gt/gtk3/patches/3.0-immodules.cache.patch |  27 ++
 .../gt/gtk3/patches/3.0-mr5531-backport.patch |  93 +++++
 .../gt/gtk4/hooks/clean-immodules-cache.sh    |  15 +
 .../gt/gtk4/hooks/drop-icon-theme-cache.sh    |  19 +
 pkgs/by-name/gt/gtk4/package.nix              | 326 ++++++++++++++++++
 pkgs/development/libraries/gtk/2.x.nix        | 180 ----------
 pkgs/development/libraries/gtk/3.x.nix        | 305 ----------------
 pkgs/development/libraries/gtk/4.x.nix        | 326 ------------------
 .../gtk/hooks/clean-immodules-cache.sh        |  15 -
 .../gtk/hooks/drop-icon-theme-cache.sh        |  19 -
 .../libraries/gtk/patches/2.0-clang.patch     |  49 ---
 .../gtk/patches/2.0-darwin-x11.patch          |  22 --
 ...ugzilla_557780_306776_freeciv_darwin.patch |  54 ---
 .../gtk/patches/2.0-immodules.cache.patch     |  27 --
 ...etting-fallback-compute-DPI-properly.patch |  34 --
 .../gtk/patches/3.0-darwin-x11.patch          |  28 --
 .../gtk/patches/3.0-immodules.cache.patch     |  27 --
 .../gtk/patches/3.0-mr5531-backport.patch     |  93 -----
 .../gtk/patches/gtk2-theme-paths.patch        |  40 ---
 pkgs/top-level/all-packages.nix               |   6 -
 33 files changed, 1287 insertions(+), 1225 deletions(-)
 create mode 100644 pkgs/by-name/gt/gtk2/hooks/clean-immodules-cache.sh
 create mode 100644 pkgs/by-name/gt/gtk2/hooks/drop-icon-theme-cache.sh
 create mode 100644 pkgs/by-name/gt/gtk2/package.nix
 create mode 100644 pkgs/by-name/gt/gtk2/patches/2.0-clang.patch
 create mode 100644 pkgs/by-name/gt/gtk2/patches/2.0-darwin-x11.patch
 create mode 100644 pkgs/by-name/gt/gtk2/patches/2.0-gnome_bugzilla_557780_306776_freeciv_darwin.patch
 create mode 100644 pkgs/by-name/gt/gtk2/patches/2.0-immodules.cache.patch
 create mode 100644 pkgs/by-name/gt/gtk2/patches/gtk2-theme-paths.patch
 create mode 100644 pkgs/by-name/gt/gtk3/hooks/clean-immodules-cache.sh
 create mode 100644 pkgs/by-name/gt/gtk3/hooks/drop-icon-theme-cache.sh
 create mode 100644 pkgs/by-name/gt/gtk3/package.nix
 create mode 100644 pkgs/by-name/gt/gtk3/patches/3.0-Xft-setting-fallback-compute-DPI-properly.patch
 create mode 100644 pkgs/by-name/gt/gtk3/patches/3.0-darwin-x11.patch
 create mode 100644 pkgs/by-name/gt/gtk3/patches/3.0-immodules.cache.patch
 create mode 100644 pkgs/by-name/gt/gtk3/patches/3.0-mr5531-backport.patch
 create mode 100644 pkgs/by-name/gt/gtk4/hooks/clean-immodules-cache.sh
 create mode 100644 pkgs/by-name/gt/gtk4/hooks/drop-icon-theme-cache.sh
 create mode 100644 pkgs/by-name/gt/gtk4/package.nix
 delete mode 100644 pkgs/development/libraries/gtk/2.x.nix
 delete mode 100644 pkgs/development/libraries/gtk/3.x.nix
 delete mode 100644 pkgs/development/libraries/gtk/4.x.nix
 delete mode 100644 pkgs/development/libraries/gtk/hooks/clean-immodules-cache.sh
 delete mode 100644 pkgs/development/libraries/gtk/hooks/drop-icon-theme-cache.sh
 delete mode 100644 pkgs/development/libraries/gtk/patches/2.0-clang.patch
 delete mode 100644 pkgs/development/libraries/gtk/patches/2.0-darwin-x11.patch
 delete mode 100644 pkgs/development/libraries/gtk/patches/2.0-gnome_bugzilla_557780_306776_freeciv_darwin.patch
 delete mode 100644 pkgs/development/libraries/gtk/patches/2.0-immodules.cache.patch
 delete mode 100644 pkgs/development/libraries/gtk/patches/3.0-Xft-setting-fallback-compute-DPI-properly.patch
 delete mode 100644 pkgs/development/libraries/gtk/patches/3.0-darwin-x11.patch
 delete mode 100644 pkgs/development/libraries/gtk/patches/3.0-immodules.cache.patch
 delete mode 100644 pkgs/development/libraries/gtk/patches/3.0-mr5531-backport.patch
 delete mode 100644 pkgs/development/libraries/gtk/patches/gtk2-theme-paths.patch

diff --git a/pkgs/by-name/gt/gtk2/hooks/clean-immodules-cache.sh b/pkgs/by-name/gt/gtk2/hooks/clean-immodules-cache.sh
new file mode 100644
index 000000000000..0868a4a39101
--- /dev/null
+++ b/pkgs/by-name/gt/gtk2/hooks/clean-immodules-cache.sh
@@ -0,0 +1,15 @@
+# shellcheck shell=bash
+
+fixupOutputHooks+=(_gtkCleanImmodulesCache)
+
+# Clean comments that link to generator of the file
+_gtkCleanImmodulesCache() {
+    # gtk_module_path is where the modules are installed
+    # https://gitlab.gnome.org/GNOME/gtk/-/blob/3.24.24/gtk/gtkmodules.c#L68
+    # gtk_binary_version can be retrived with:
+    # pkg-config --variable=gtk_binary_version gtk+-3.0
+    local f="${prefix:?}/lib/@gtk_module_path@/@gtk_binary_version@/immodules.cache"
+    if [ -f "$f" ]; then
+        sed 's|Created by .*bin/gtk-query-|Created by bin/gtk-query-|' -i "$f"
+    fi
+}
diff --git a/pkgs/by-name/gt/gtk2/hooks/drop-icon-theme-cache.sh b/pkgs/by-name/gt/gtk2/hooks/drop-icon-theme-cache.sh
new file mode 100644
index 000000000000..0762285843eb
--- /dev/null
+++ b/pkgs/by-name/gt/gtk2/hooks/drop-icon-theme-cache.sh
@@ -0,0 +1,19 @@
+# shellcheck shell=bash
+
+# Packages often run gtk-update-icon-cache to include their icons in themes’ icon cache.
+# However, since each package is installed to its own prefix, the files will only collide.
+dropIconThemeCache() {
+    if [[ -z "${dontDropIconThemeCache:-}" ]]; then
+        local icondir="${out:?}/share/icons"
+        if [[ -d "${icondir}" ]]; then
+            # App icons are supposed to go to hicolor theme, since it is a fallback theme as per [icon-theme-spec], but some might still choose to install stylized icons to other themes.
+            find "${icondir}" -name 'icon-theme.cache' -print0 \
+              | while IFS= read -r -d '' file; do
+                echo "Removing ${file}"
+                rm -f "${file}"
+            done
+        fi
+    fi
+}
+
+appendToVar preFixupPhases dropIconThemeCache
diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
new file mode 100644
index 000000000000..c8c62632c9ef
--- /dev/null
+++ b/pkgs/by-name/gt/gtk2/package.nix
@@ -0,0 +1,180 @@
+{
+  config,
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  atk,
+  buildPackages,
+  cairo,
+  cups,
+  gdk-pixbuf,
+  gettext,
+  glib,
+  gobject-introspection,
+  libXcomposite,
+  libXcursor,
+  libXdamage,
+  libXi,
+  libXinerama,
+  libXrandr,
+  libXrender,
+  pango,
+  perl,
+  pkg-config,
+  replaceVars,
+  testers,
+  gdktarget ? if stdenv.hostPlatform.isDarwin then "quartz" else "x11",
+  cupsSupport ? config.gtk2.cups or stdenv.hostPlatform.isLinux,
+  xineramaSupport ? stdenv.hostPlatform.isLinux,
+}:
+
+let
+  gtkCleanImmodulesCache = replaceVars ./hooks/clean-immodules-cache.sh {
+    gtk_module_path = "gtk-2.0";
+    gtk_binary_version = "2.10.0";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gtk+";
+  version = "2.24.33";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gtk+/2.24/gtk+-${finalAttrs.version}.tar.xz";
+    hash = "sha256-rCrHV/WULTGKMRpUsMgLXvKV8pnCpzxjL2v7H/Scxto=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
+  outputBin = "dev";
+
+  setupHooks = [
+    ./hooks/drop-icon-theme-cache.sh
+    gtkCleanImmodulesCache
+  ];
+
+  nativeBuildInputs = finalAttrs.setupHooks ++ [
+    gdk-pixbuf
+    gettext
+    gobject-introspection
+    perl
+    pkg-config
+  ];
+
+  patches = [
+    ./patches/2.0-immodules.cache.patch
+    ./patches/gtk2-theme-paths.patch
+    (fetchpatch {
+      # https://gitlab.gnome.org/GNOME/gtk/-/issues/6786
+      name = "CVE-2024-6655.patch";
+      url = "https://gitlab.gnome.org/GNOME/gtk/-/commit/3bbf0b6176d42836d23c36a6ac410e807ec0a7a7.patch";
+      hash = "sha256-mstOPk9NNpUwScrdEbvGhmAv8jlds3SBdj53T0q33vM=";
+    })
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    ./patches/2.0-gnome_bugzilla_557780_306776_freeciv_darwin.patch
+    ./patches/2.0-darwin-x11.patch
+    # Fixes an incompatible function pointer conversion and implicit int errors with clang 16.
+    ./patches/2.0-clang.patch
+  ];
+
+  propagatedBuildInputs = [
+    atk
+    cairo
+    gdk-pixbuf
+    glib
+    pango
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin) [
+    libXcomposite
+    libXcursor
+    libXi
+    libXrandr
+    libXrender
+  ]
+  ++ lib.optional xineramaSupport libXinerama
+  ++ lib.optional cupsSupport cups
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libXdamage
+  ];
+
+  preConfigure = lib.optionalString (
+    stdenv.hostPlatform.isDarwin && lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11"
+  ) "MACOSX_DEPLOYMENT_TARGET=10.16";
+
+  configureFlags = [
+    "--sysconfdir=/etc"
+    "--with-gdktarget=${gdktarget}"
+    "--with-xinput=yes"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--disable-glibtest"
+    "--disable-introspection"
+    "--disable-visibility"
+  ]
+  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    "ac_cv_path_GTK_UPDATE_ICON_CACHE=${buildPackages.gtk2}/bin/gtk-update-icon-cache"
+    "ac_cv_path_GDK_PIXBUF_CSOURCE=${buildPackages.gdk-pixbuf.dev}/bin/gdk-pixbuf-csource"
+  ];
+
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=implicit-int"
+      "-Wno-error=incompatible-pointer-types"
+    ];
+  };
+
+  enableParallelBuilding = true;
+
+  installFlags = [
+    "sysconfdir=${placeholder "out"}/etc"
+  ];
+
+  doCheck = false; # needs X11
+
+  postInstall = ''
+    moveToOutput share/gtk-2.0/demo "$devdoc"
+    # The updater is needed for nixos env and it's tiny.
+    moveToOutput bin/gtk-update-icon-cache "$out"
+  '';
+
+  passthru = {
+    gtkExeEnvPostBuild = ''
+      rm $out/lib/gtk-2.0/2.10.0/immodules.cache
+      $out/bin/gtk-query-immodules-2.0 $out/lib/gtk-2.0/2.10.0/immodules/*.so > $out/lib/gtk-2.0/2.10.0/immodules.cache
+    ''; # workaround for bug of nix-mode for Emacs */ '';
+    inherit gdktarget;
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  meta = {
+    homepage = "https://www.gtk.org/";
+    description = "Multi-platform toolkit for creating graphical user interfaces";
+    longDescription = ''
+      GTK is a highly usable, feature rich toolkit for creating graphical user
+      interfaces which boasts cross platform compatibility and an easy to use
+      API.  GTK it is written in C, but has bindings to many other popular
+      programming languages such as C++, Python and C# among others.  GTK is
+      licensed under the GNU LGPL 2.1 allowing development of both free and
+      proprietary software with GTK without any license fees or royalties.
+    '';
+    changelog = "https://gitlab.gnome.org/GNOME/gtk/-/raw/${finalAttrs.version}/NEWS";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [
+      lovek323
+      raskin
+    ];
+    platforms = lib.platforms.all;
+    pkgConfigModules = [
+      "gdk-2.0"
+      "gtk+-2.0"
+    ]
+    ++ lib.optionals (gdktarget == "x11") [
+      "gdk-x11-2.0"
+      "gtk+-x11-2.0"
+    ];
+  };
+})
diff --git a/pkgs/by-name/gt/gtk2/patches/2.0-clang.patch b/pkgs/by-name/gt/gtk2/patches/2.0-clang.patch
new file mode 100644
index 000000000000..1e2e73b9833d
--- /dev/null
+++ b/pkgs/by-name/gt/gtk2/patches/2.0-clang.patch
@@ -0,0 +1,49 @@
+diff --git a/gtk/gtkscale.c b/gtk/gtkscale.c
+index 4317523fb8..3c09cd3ae8 100644
+--- a/gtk/gtkscale.c
++++ b/gtk/gtkscale.c
+@@ -1471,7 +1471,7 @@ gtk_scale_add_mark (GtkScale        *scale,
+   mark->position = position;
+  
+   priv->marks = g_slist_insert_sorted_with_data (priv->marks, mark,
+-                                                 (GCompareFunc) compare_marks,
++                                                 (GCompareDataFunc) compare_marks,
+                                                  GINT_TO_POINTER (
+                                                    gtk_range_get_inverted (GTK_RANGE (scale)) 
+                                                    ));
+diff --git a/tests/testmenubars.c b/tests/testmenubars.c
+index 416a939861..c65e82be26 100644
+--- a/tests/testmenubars.c
++++ b/tests/testmenubars.c
+@@ -21,7 +21,7 @@
+ #include <gtk/gtk.h>
+ 
+ static GtkWidget *
+-create_menu (depth)
++create_menu (int depth, gboolean _unused)
+ {
+     GtkWidget *menu;
+     GtkWidget *menuitem;
+@@ -35,19 +35,19 @@ create_menu (depth)
+     gtk_menu_shell_append (GTK_MENU_SHELL (menu), menuitem);
+     gtk_widget_show (menuitem);
+     gtk_menu_item_set_submenu (GTK_MENU_ITEM (menuitem),
+-			       create_menu (depth - 1));
++			       create_menu (depth - 1, _unused));
+ 
+     menuitem = gtk_menu_item_new_with_mnemonic ("Two");
+     gtk_menu_shell_append (GTK_MENU_SHELL (menu), menuitem);
+     gtk_widget_show (menuitem);
+     gtk_menu_item_set_submenu (GTK_MENU_ITEM (menuitem),
+-			       create_menu (depth - 1));
++			       create_menu (depth - 1, _unused));
+ 
+     menuitem = gtk_menu_item_new_with_mnemonic ("Three");
+     gtk_menu_shell_append (GTK_MENU_SHELL (menu), menuitem);
+     gtk_widget_show (menuitem);
+     gtk_menu_item_set_submenu (GTK_MENU_ITEM (menuitem),
+-			       create_menu (depth - 1));
++			       create_menu (depth - 1, _unused));
+ 
+     return menu;
+ }
diff --git a/pkgs/by-name/gt/gtk2/patches/2.0-darwin-x11.patch b/pkgs/by-name/gt/gtk2/patches/2.0-darwin-x11.patch
new file mode 100644
index 000000000000..9725cfb84260
--- /dev/null
+++ b/pkgs/by-name/gt/gtk2/patches/2.0-darwin-x11.patch
@@ -0,0 +1,22 @@
+--- a/gdk/x11/gdkapplaunchcontext-x11.c
++++ b/gdk/x11/gdkapplaunchcontext-x11.c
+@@ -26,7 +26,6 @@
+ #include <unistd.h>
+ 
+ #include <glib.h>
+-#include <gio/gdesktopappinfo.h>
+ 
+ #include "gdkx.h"
+ #include "gdkapplaunchcontext.h"
+@@ -363,10 +362,7 @@
+   else
+     workspace_str = NULL;
+ 
+-  if (G_IS_DESKTOP_APP_INFO (info))
+-    application_id = g_desktop_app_info_get_filename (G_DESKTOP_APP_INFO (info));
+-  else
+-    application_id = NULL;
++  application_id = NULL;
+ 
+   startup_id = g_strdup_printf ("%s-%lu-%s-%s-%d_TIME%lu",
+                                 g_get_prgname (),
diff --git a/pkgs/by-name/gt/gtk2/patches/2.0-gnome_bugzilla_557780_306776_freeciv_darwin.patch b/pkgs/by-name/gt/gtk2/patches/2.0-gnome_bugzilla_557780_306776_freeciv_darwin.patch
new file mode 100644
index 000000000000..3b1c080abf08
--- /dev/null
+++ b/pkgs/by-name/gt/gtk2/patches/2.0-gnome_bugzilla_557780_306776_freeciv_darwin.patch
@@ -0,0 +1,54 @@
+From 8b822ab0060acdf4217f589411fe71574cbb09c0 Mon Sep 17 00:00:00 2001
+From: Daniel Trebbien <dtrebbien@gmail.com>
+Date: Fri, 3 Jul 2015 12:08:18 -0400
+Subject: [PATCH] quartz: Bug 557780 - Missing support for depth == 1 in
+ gdk_image_new_for_depth()
+
+When the gtk2 client of Freeciv is started, an assertion failure is seen
+immediately and the client stops:
+"Gdk:ERROR:gdkimage-quartz.c:325:_gdk_image_new_for_depth: assertion
+failed: (depth == 24 || depth == 32)"
+
+In this case, _gdk_image_new_for_depth() is being called from
+_gdk_quartz_image_copy_to_image(). The GdkImage passed to this function
+is NULL so a new GdkImage is created. However, the depth of the passed
+GdkDrawable is 1 and this is passed directly as the `depth' parameter to
+_gdk_image_new_for_depth(), leading to the assertion failure.
+
+In _gdk_quartz_image_copy_to_image(), rather than directly pass the
+GdkDrawable's depth to _gdk_image_new_for_depth(), if the depth is 1,
+then create the new GdkImage with depth 24. The case where the depth is
+1 is already handled in _gdk_quartz_image_copy_to_image().
+
+This allows the Freeciv 2.5.0 gtk2 client to start and play a game.
+---
+ gdk/quartz/gdkimage-quartz.c | 13 +++++++++----
+ 1 file changed, 9 insertions(+), 4 deletions(-)
+
+diff --git a/gdk/quartz/gdkimage-quartz.c b/gdk/quartz/gdkimage-quartz.c
+index 493efba..853ef61 100644
+--- a/gdk/quartz/gdkimage-quartz.c
++++ b/gdk/quartz/gdkimage-quartz.c
+@@ -43,10 +43,15 @@ _gdk_quartz_image_copy_to_image (GdkDrawable *drawable,
+ 
+   screen = gdk_drawable_get_screen (drawable);
+   if (!image)
+-    image = _gdk_image_new_for_depth (screen, GDK_IMAGE_FASTEST, NULL, 
+-				      width, height,
+-				      gdk_drawable_get_depth (drawable));
+-  
++    {
++      gint drawable_depth = gdk_drawable_get_depth (drawable);
++      if (drawable_depth == 1)
++        drawable_depth = 24;
++      image = _gdk_image_new_for_depth (screen, GDK_IMAGE_FASTEST, NULL,
++                                        width, height,
++                                        drawable_depth);
++    }
++
+   if (GDK_IS_PIXMAP_IMPL_QUARTZ (drawable))
+     {
+       GdkPixmapImplQuartz *pix_impl;
+-- 
+2.3.2 (Apple Git-55)
+
diff --git a/pkgs/by-name/gt/gtk2/patches/2.0-immodules.cache.patch b/pkgs/by-name/gt/gtk2/patches/2.0-immodules.cache.patch
new file mode 100644
index 000000000000..1b8231756e71
--- /dev/null
+++ b/pkgs/by-name/gt/gtk2/patches/2.0-immodules.cache.patch
@@ -0,0 +1,27 @@
+--- a/gtk/gtkrc.c	2014-09-30 05:02:17.000000000 +0900
++++ b/gtk/gtkrc.c	2016-04-09 17:39:51.363288355 +0900
+@@ -445,5 +445,23 @@
+   if (var)
+     result = g_strdup (var);
+ 
++  // check NIX_PROFILES paths.
++  const gchar *nixProfilesEnv = g_getenv ("NIX_PROFILES");
++  gchar *cachePath;
++  guint i;
++
++  if(nixProfilesEnv && !result){
++    gchar **paths = g_strsplit(nixProfilesEnv, " ", -1);
++    for (i = 0; paths[i] != NULL; i++){
++      cachePath = g_build_filename(paths[i], "etc", "gtk-2.0", "immodules.cache", NULL);
++      if( g_file_test( cachePath, G_FILE_TEST_EXISTS) ){
++        if(result) g_free(result);
++        result = g_strdup(cachePath);
++      }
++      g_free(cachePath);
++    }
++    g_strfreev(paths);
++  }
++
+   if (!result)
+     {
+
diff --git a/pkgs/by-name/gt/gtk2/patches/gtk2-theme-paths.patch b/pkgs/by-name/gt/gtk2/patches/gtk2-theme-paths.patch
new file mode 100644
index 000000000000..edd69b078076
--- /dev/null
+++ b/pkgs/by-name/gt/gtk2/patches/gtk2-theme-paths.patch
@@ -0,0 +1,40 @@
+Subject: [PATCHv2] gtk: Patch GTK+ to look for themes in profiles.
+To: guix-devel@gnu.org
+Date: Sun, 13 Mar 2016 15:17:37 +1100
+Url: https://lists.gnu.org/archive/html/guix-devel/2016-03/msg00492.html
+
+diff -Naur gtk+-2.24.28.new/gtk/gtkrc.c gtk+-2.24.28/gtk/gtkrc.c
+--- gtk+-2.24.28.new/gtk/gtkrc.c	2016-03-13 10:31:14.413644362 +1100
++++ gtk+-2.24.28/gtk/gtkrc.c	2016-03-13 12:51:34.723398423 +1100
+@@ -808,6 +808,8 @@
+   gchar *path = NULL;
+   const gchar *home_dir;
+   gchar *subpath;
++  const gchar * const *xdg_data_dirs;
++  gint i;
+ 
+   if (type)
+     subpath = g_strconcat ("gtk-2.0-", type,
+@@ -830,6 +832,22 @@
+     }
+ 
+   if (!path)
++    {
++      xdg_data_dirs = g_get_system_data_dirs ();
++      for (i = 0; xdg_data_dirs[i]; i++)
++        {
++          path = g_build_filename (xdg_data_dirs[i], "themes", name, subpath, NULL);
++          if (g_file_test (path, G_FILE_TEST_EXISTS))
++            break;
++          else
++            {
++              g_free (path);
++              path = NULL;
++            }
++        }
++    }
++
++  if (!path)
+     {
+       gchar *theme_dir = gtk_rc_get_theme_dir ();
+       path = g_build_filename (theme_dir, name, subpath, NULL);
diff --git a/pkgs/by-name/gt/gtk3/hooks/clean-immodules-cache.sh b/pkgs/by-name/gt/gtk3/hooks/clean-immodules-cache.sh
new file mode 100644
index 000000000000..0868a4a39101
--- /dev/null
+++ b/pkgs/by-name/gt/gtk3/hooks/clean-immodules-cache.sh
@@ -0,0 +1,15 @@
+# shellcheck shell=bash
+
+fixupOutputHooks+=(_gtkCleanImmodulesCache)
+
+# Clean comments that link to generator of the file
+_gtkCleanImmodulesCache() {
+    # gtk_module_path is where the modules are installed
+    # https://gitlab.gnome.org/GNOME/gtk/-/blob/3.24.24/gtk/gtkmodules.c#L68
+    # gtk_binary_version can be retrived with:
+    # pkg-config --variable=gtk_binary_version gtk+-3.0
+    local f="${prefix:?}/lib/@gtk_module_path@/@gtk_binary_version@/immodules.cache"
+    if [ -f "$f" ]; then
+        sed 's|Created by .*bin/gtk-query-|Created by bin/gtk-query-|' -i "$f"
+    fi
+}
diff --git a/pkgs/by-name/gt/gtk3/hooks/drop-icon-theme-cache.sh b/pkgs/by-name/gt/gtk3/hooks/drop-icon-theme-cache.sh
new file mode 100644
index 000000000000..0762285843eb
--- /dev/null
+++ b/pkgs/by-name/gt/gtk3/hooks/drop-icon-theme-cache.sh
@@ -0,0 +1,19 @@
+# shellcheck shell=bash
+
+# Packages often run gtk-update-icon-cache to include their icons in themes’ icon cache.
+# However, since each package is installed to its own prefix, the files will only collide.
+dropIconThemeCache() {
+    if [[ -z "${dontDropIconThemeCache:-}" ]]; then
+        local icondir="${out:?}/share/icons"
+        if [[ -d "${icondir}" ]]; then
+            # App icons are supposed to go to hicolor theme, since it is a fallback theme as per [icon-theme-spec], but some might still choose to install stylized icons to other themes.
+            find "${icondir}" -name 'icon-theme.cache' -print0 \
+              | while IFS= read -r -d '' file; do
+                echo "Removing ${file}"
+                rm -f "${file}"
+            done
+        fi
+    fi
+}
+
+appendToVar preFixupPhases dropIconThemeCache
diff --git a/pkgs/by-name/gt/gtk3/package.nix b/pkgs/by-name/gt/gtk3/package.nix
new file mode 100644
index 000000000000..df643c263bbc
--- /dev/null
+++ b/pkgs/by-name/gt/gtk3/package.nix
@@ -0,0 +1,305 @@
+{
+  lib,
+  stdenv,
+  replaceVars,
+  fetchurl,
+  pkg-config,
+  gettext,
+  docbook-xsl-nons,
+  docbook_xml_dtd_43,
+  gtk-doc,
+  meson,
+  mesonEmulatorHook,
+  ninja,
+  python3,
+  makeWrapper,
+  shared-mime-info,
+  isocodes,
+  expat,
+  glib,
+  cairo,
+  pango,
+  gdk-pixbuf,
+  atk,
+  at-spi2-atk,
+  gobject-introspection,
+  buildPackages,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  compileSchemas ? stdenv.hostPlatform.emulatorAvailable buildPackages,
+  fribidi,
+  xorg,
+  libepoxy,
+  libxkbcommon,
+  libxml2,
+  gnome,
+  gsettings-desktop-schemas,
+  sassc,
+  trackerSupport ? stdenv.hostPlatform.isLinux && (stdenv.buildPlatform == stdenv.hostPlatform),
+  tinysparql,
+  x11Support ? stdenv.hostPlatform.isLinux,
+  waylandSupport ? stdenv.hostPlatform.isLinux,
+  libGL,
+  wayland,
+  wayland-protocols,
+  xineramaSupport ? stdenv.hostPlatform.isLinux,
+  cupsSupport ? stdenv.hostPlatform.isLinux,
+  cups,
+  broadwaySupport ? true,
+  wayland-scanner,
+  testers,
+}:
+
+let
+
+  gtkCleanImmodulesCache = replaceVars ./hooks/clean-immodules-cache.sh {
+    gtk_module_path = "gtk-3.0";
+    gtk_binary_version = "3.0.0";
+  };
+
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gtk+3";
+  version = "3.24.51";
+
+  outputs = [
+    "out"
+    "dev"
+  ]
+  ++ lib.optional withIntrospection "devdoc";
+  outputBin = "dev";
+
+  setupHooks = [
+    ./hooks/drop-icon-theme-cache.sh
+    gtkCleanImmodulesCache
+  ];
+
+  src =
+    let
+      inherit (finalAttrs) version;
+    in
+    fetchurl {
+      url = "mirror://gnome/sources/gtk/${lib.versions.majorMinor version}/gtk-${version}.tar.xz";
+      hash = "sha256-ABOHfGvSPC2+Qq18cKBT0ORJvmZzZXTjeGfEnF+QWk8=";
+    };
+
+  patches = [
+    ./patches/3.0-immodules.cache.patch
+    ./patches/3.0-Xft-setting-fallback-compute-DPI-properly.patch
+    # Backport of MR 5531 to fix sincos detection with clang
+    # Adds proper headers and -D_GNU_SOURCE to function checks
+    # MR 5531 was only merged into GTK 4, never backported to gtk-3-24
+    # See: https://github.com/NixOS/nixpkgs/pull/449689
+    # Upstream: https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5531
+    ./patches/3.0-mr5531-backport.patch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # X11 module requires <gio/gdesktopappinfo.h> which is not installed on Darwin
+    # let’s drop that dependency in similar way to how other parts of the library do it
+    # e.g. https://gitlab.gnome.org/GNOME/gtk/blob/3.24.4/gtk/gtk-launch.c#L31-33
+    # https://gitlab.gnome.org/GNOME/gtk/merge_requests/536
+    ./patches/3.0-darwin-x11.patch
+  ];
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+  nativeBuildInputs = [
+    gettext
+    makeWrapper
+    meson
+    ninja
+    pkg-config
+    python3
+    sassc
+    gdk-pixbuf
+  ]
+  ++ finalAttrs.setupHooks
+  ++ lib.optionals withIntrospection [
+    gobject-introspection
+    docbook_xml_dtd_43
+    docbook-xsl-nons
+    gtk-doc
+    # For xmllint
+    libxml2
+  ]
+  ++
+    lib.optionals
+      ((withIntrospection || compileSchemas) && !stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+      [
+        mesonEmulatorHook
+      ]
+  ++ lib.optionals waylandSupport [
+    wayland-scanner
+  ];
+
+  buildInputs =
+    lib.optionals (x11Support || waylandSupport) [
+      # TODO: Reorder me on `staging`.
+      libxkbcommon
+    ]
+    ++ [
+      (libepoxy.override { inherit x11Support; })
+    ]
+    ++ lib.optionals (x11Support || waylandSupport) [
+      isocodes
+    ]
+    ++ lib.optionals trackerSupport [
+      tinysparql
+    ];
+  #TODO: colord?
+
+  propagatedBuildInputs = [
+    at-spi2-atk
+    atk
+    cairo
+    expat
+    fribidi
+    gdk-pixbuf
+    glib
+    gsettings-desktop-schemas
+  ]
+  ++ lib.optionals x11Support (
+    with xorg;
+    [
+      libICE
+      libSM
+      libXcomposite
+      libXcursor
+      libXdamage
+      libXfixes
+      libXi
+      libXrandr
+      libXrender
+    ]
+  )
+  ++ [
+    # TODO: Reorder me on `staging`.
+    pango
+  ]
+  ++ lib.optionals waylandSupport [
+    libGL
+    wayland
+    wayland-protocols
+  ]
+  ++ lib.optionals xineramaSupport [
+    xorg.libXinerama
+  ]
+  ++ lib.optionals cupsSupport [
+    cups
+  ];
+
+  mesonFlags = [
+    "-Dgtk_doc=${lib.boolToString withIntrospection}"
+    "-Dtests=false"
+    "-Dtracker3=${lib.boolToString trackerSupport}"
+    "-Dbroadway_backend=${lib.boolToString broadwaySupport}"
+    "-Dx11_backend=${lib.boolToString x11Support}"
+    "-Dquartz_backend=${lib.boolToString (stdenv.hostPlatform.isDarwin && !x11Support)}"
+    "-Dintrospection=${lib.boolToString withIntrospection}"
+  ];
+
+  doCheck = false; # needs X11
+
+  separateDebugInfo = stdenv.hostPlatform.isLinux;
+
+  # These are the defines that'd you'd get with --enable-debug=minimum (default).
+  # See: https://developer.gnome.org/gtk3/stable/gtk-building.html#extra-configuration-options
+  env.NIX_CFLAGS_COMPILE = "-DG_ENABLE_DEBUG -DG_DISABLE_CAST_CHECKS";
+
+  postPatch = ''
+    # See https://github.com/NixOS/nixpkgs/issues/132259
+    substituteInPlace meson.build \
+      --replace "x11_enabled = false" ""
+
+    # this conditional gates the installation of share/gsettings-schemas/.../glib-2.0/schemas/gschemas.compiled.
+    substituteInPlace meson.build \
+      --replace 'if not meson.is_cross_build()' 'if ${lib.boolToString compileSchemas}'
+
+    files=(
+      build-aux/meson/post-install.py
+      demos/gtk-demo/geninclude.py
+      gdk/broadway/gen-c-array.py
+      gdk/gen-gdk-gresources-xml.py
+      gtk/cursor/dnd-copy.png
+      gtk/gen-gtk-gresources-xml.py
+      gtk/gen-rc.py
+      gtk/gentypefuncs.py
+    )
+
+    chmod +x ''${files[@]}
+    patchShebangs ''${files[@]}
+  '';
+
+  postInstall =
+    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      # The updater is needed for nixos env and it's tiny.
+      moveToOutput bin/gtk-update-icon-cache "$out"
+      # Launcher
+      moveToOutput bin/gtk-launch "$out"
+      # Broadway daemon
+      moveToOutput bin/broadwayd "$out"
+
+      # TODO: patch glib directly
+      for f in $dev/bin/gtk-encode-symbolic-svg; do
+        wrapProgram $f --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
+      done
+    ''
+    + lib.optionalString (stdenv.buildPlatform == stdenv.hostPlatform) ''
+      GTK_PATH="''${out:?}/lib/gtk-3.0/3.0.0/immodules/" ''${dev:?}/bin/gtk-query-immodules-3.0 > "''${out:?}/lib/gtk-3.0/3.0.0/immodules.cache"
+    '';
+
+  # Wrap demos
+  postFixup =
+    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      demos=(gtk3-demo gtk3-demo-application gtk3-icon-browser gtk3-widget-factory)
+
+      for program in ''${demos[@]}; do
+        wrapProgram $dev/bin/$program \
+          --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share/gsettings-schemas/${finalAttrs.pname}-${finalAttrs.version}"
+      done
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # a comment created a cycle between outputs
+      sed '/^# ModulesPath =/d' -i "$out"/lib/gtk-*/*/immodules.cache
+    '';
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "gtk";
+      attrPath = "gtk3";
+      freeze = true;
+    };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Multi-platform toolkit for creating graphical user interfaces";
+    longDescription = ''
+      GTK is a highly usable, feature rich toolkit for creating
+      graphical user interfaces which boasts cross platform
+      compatibility and an easy to use API.  GTK it is written in C,
+      but has bindings to many other popular programming languages
+      such as C++, Python and C# among others.  GTK is licensed
+      under the GNU LGPL 2.1 allowing development of both free and
+      proprietary software with GTK without any license fees or
+      royalties.
+    '';
+    homepage = "https://www.gtk.org/";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [ raskin ];
+    teams = [ lib.teams.gnome ];
+    pkgConfigModules = [
+      "gdk-3.0"
+      "gtk+-3.0"
+    ]
+    ++ lib.optionals x11Support [
+      "gdk-x11-3.0"
+      "gtk+-x11-3.0"
+    ];
+    platforms = lib.platforms.all;
+    changelog = "https://gitlab.gnome.org/GNOME/gtk/-/raw/${finalAttrs.version}/NEWS";
+  };
+})
diff --git a/pkgs/by-name/gt/gtk3/patches/3.0-Xft-setting-fallback-compute-DPI-properly.patch b/pkgs/by-name/gt/gtk3/patches/3.0-Xft-setting-fallback-compute-DPI-properly.patch
new file mode 100644
index 000000000000..247dd3ea8456
--- /dev/null
+++ b/pkgs/by-name/gt/gtk3/patches/3.0-Xft-setting-fallback-compute-DPI-properly.patch
@@ -0,0 +1,34 @@
+From 269f2d80ea41cde17612600841fbdc32e99010f5 Mon Sep 17 00:00:00 2001
+From: Giuseppe Bilotta <giuseppe.bilotta@gmail.com>
+Date: Tue, 24 Jan 2017 12:30:08 +0100
+Subject: [PATCH] Xft setting fallback: compute DPI properly
+
+This is a partial revert of bdf0820c501437a2150d8ff0d5340246e713f73f. If
+the Xft DPI settings are not explicitly set, use the values provided by
+the X server rather than hard-coding the fallback value of 96.
+
+While an auto-configured Xorg already reports 96, this value can be
+overriden by the user, and we should respect the user choice in this
+case. There is no need to require them to set the same value in
+different places (the Xorg DPI settings and Xft.dpi).
+---
+ gdk/x11/gdkxftdefaults.c | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/gdk/x11/gdkxftdefaults.c b/gdk/x11/gdkxftdefaults.c
+index fa1cfde2ec..c462b78c4b 100644
+--- a/gdk/x11/gdkxftdefaults.c
++++ b/gdk/x11/gdkxftdefaults.c
+@@ -174,7 +174,8 @@ init_xft_settings (GdkScreen *screen)
+     x11_screen->xft_rgba = FC_RGBA_UNKNOWN;
+ 
+   if (!get_double_default (xdisplay, "dpi", &dpi_double))
+-    dpi_double = 96.0;
++    dpi_double = (DisplayHeight(xdisplay, x11_screen->screen_num)*25.4)/
++		    DisplayHeightMM(xdisplay, x11_screen->screen_num);
+ 
+   x11_screen->xft_dpi = (int)(0.5 + PANGO_SCALE * dpi_double);
+ }
+-- 
+2.11.0.616.gd72966cf44.dirty
+
diff --git a/pkgs/by-name/gt/gtk3/patches/3.0-darwin-x11.patch b/pkgs/by-name/gt/gtk3/patches/3.0-darwin-x11.patch
new file mode 100644
index 000000000000..86631634b5bd
--- /dev/null
+++ b/pkgs/by-name/gt/gtk3/patches/3.0-darwin-x11.patch
@@ -0,0 +1,28 @@
+--- a/gdk/x11/gdkapplaunchcontext-x11.c
++++ b/gdk/x11/gdkapplaunchcontext-x11.c
+@@ -27,7 +27,9 @@
+ #include "gdkprivate-x11.h"
+ 
+ #include <glib.h>
++#if defined(HAVE_GIO_UNIX) && !defined(__APPLE__)
+ #include <gio/gdesktopappinfo.h>
++#endif
+ 
+ #include <string.h>
+ #include <unistd.h>
+@@ -352,10 +354,15 @@
+   else
+     workspace_str = NULL;
+ 
++#if defined(HAVE_GIO_UNIX) && !defined(__APPLE__)
+   if (G_IS_DESKTOP_APP_INFO (info))
+     application_id = g_desktop_app_info_get_filename (G_DESKTOP_APP_INFO (info));
+   else
+     application_id = NULL;
++#else
++  application_id = NULL;
++#warning Please add support for creating AppInfo from id for your OS
++#endif
+ 
+   startup_id = g_strdup_printf ("%s-%lu-%s-%s-%d_TIME%lu",
+                                 g_get_prgname (),
diff --git a/pkgs/by-name/gt/gtk3/patches/3.0-immodules.cache.patch b/pkgs/by-name/gt/gtk3/patches/3.0-immodules.cache.patch
new file mode 100644
index 000000000000..bbe5f28dbd3e
--- /dev/null
+++ b/pkgs/by-name/gt/gtk3/patches/3.0-immodules.cache.patch
@@ -0,0 +1,27 @@
+--- a/gtk/deprecated/gtkrc.c	2016-04-02 18:43:08.401663112 +0900
++++ b/gtk/deprecated/gtkrc.c	2016-04-02 18:29:19.927608592 +0900
+@@ -774,5 +774,23 @@
+   if (var)
+     result = g_strdup (var);
+ 
++  // check NIX_PROFILES paths.
++  const gchar *nixProfilesEnv = g_getenv ("NIX_PROFILES");
++  gchar *cachePath;
++  guint i;
++
++  if(nixProfilesEnv && !result){
++    gchar **paths = g_strsplit(nixProfilesEnv, " ", -1);
++    for (i = 0; paths[i] != NULL; i++){
++      cachePath = g_build_filename(paths[i], "etc", "gtk-3.0", "immodules.cache", NULL);
++      if( g_file_test( cachePath, G_FILE_TEST_EXISTS) ){
++        if(result) g_free(result);
++        result = g_strdup(cachePath);
++      }
++      g_free(cachePath);
++    }
++    g_strfreev(paths);
++  }
++
+   if (!result)
+     {
+ 
diff --git a/pkgs/by-name/gt/gtk3/patches/3.0-mr5531-backport.patch b/pkgs/by-name/gt/gtk3/patches/3.0-mr5531-backport.patch
new file mode 100644
index 000000000000..afbfb1f95eb6
--- /dev/null
+++ b/pkgs/by-name/gt/gtk3/patches/3.0-mr5531-backport.patch
@@ -0,0 +1,93 @@
+From f1fb82c739aebc6b37090f8ebf74d856129116d3 Mon Sep 17 00:00:00 2001
+From: Matteo Pacini <m+github@matteopacini.me>
+Date: Tue, 14 Oct 2025 22:03:27 +0100
+Subject: [PATCH] Backport MR 5531: Fix sincos detection with clang
+
+Add proper headers and -D_GNU_SOURCE to function checks to ensure
+functions like sincos are properly detected, especially with clang.
+
+Also fix gtkgears.c to avoid issues when sincos is in headers but
+not detected by the build system.
+
+Backport of https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5531
+adapted for GTK 3.24.49.
+---
+ meson.build      | 10 +++++++++-
+ tests/gtkgears.c | 22 ++++++++++++----------
+ 2 files changed, 21 insertions(+), 11 deletions(-)
+
+diff --git a/meson.build b/meson.build
+index 08337ec..92d7781 100644
+--- a/meson.build
++++ b/meson.build
+@@ -255,7 +255,15 @@ check_functions = [
+ ]
+ 
+ foreach func : check_functions
+-  if cc.has_function(func, dependencies: libm)
++  if cc.has_function(func,
++                     args: '-D_GNU_SOURCE',
++                     prefix:
++                       '#include <stdlib.h>\n' +
++                       '#include <unistd.h>\n' +
++                       '#include <sys/mman.h>\n' +
++                       '#include <fcntl.h>\n' +
++                       '#include <math.h>',
++                     dependencies: libm)
+     cdata.set('HAVE_' + func.underscorify().to_upper(), 1)
+   endif
+ endforeach
+diff --git a/tests/gtkgears.c b/tests/gtkgears.c
+index 062b611..ba7e196 100644
+--- a/tests/gtkgears.c
++++ b/tests/gtkgears.c
+@@ -48,14 +48,16 @@
+ #define VERTICES_PER_TOOTH 34
+ #define GEAR_VERTEX_STRIDE 6
+ 
+-#ifndef HAVE_SINCOS
+-static void
+-sincos (double x, double *_sin, double *_cos)
++static inline void
++_sincos (double x, double *_sin, double *_cos)
+ {
++#ifdef HAVE_SINCOS
++  sincos (x, _sin, _cos);
++#else
+   *_sin = sin (x);
+   *_cos = cos (x);
+-}
+ #endif
++}
+ 
+ /**
+  * Struct describing the vertices in triangle strip
+@@ -306,11 +308,11 @@ create_gear (GLfloat inner_radius,
+     struct point p[7];
+ 
+     /* Calculate needed sin/cos for varius angles */
+-    sincos(i * 2.0 * G_PI / teeth + da * 0, &s[0], &c[0]);
+-    sincos(i * 2.0 * M_PI / teeth + da * 1, &s[1], &c[1]);
+-    sincos(i * 2.0 * M_PI / teeth + da * 2, &s[2], &c[2]);
+-    sincos(i * 2.0 * M_PI / teeth + da * 3, &s[3], &c[3]);
+-    sincos(i * 2.0 * M_PI / teeth + da * 4, &s[4], &c[4]);
++    _sincos(i * 2.0 * G_PI / teeth + da * 0, &s[0], &c[0]);
++    _sincos(i * 2.0 * M_PI / teeth + da * 1, &s[1], &c[1]);
++    _sincos(i * 2.0 * M_PI / teeth + da * 2, &s[2], &c[2]);
++    _sincos(i * 2.0 * M_PI / teeth + da * 3, &s[3], &c[3]);
++    _sincos(i * 2.0 * M_PI / teeth + da * 4, &s[4], &c[4]);
+ 
+     GEAR_POINT(p[0], r2, 1);
+     GEAR_POINT(p[1], r2, 2);
+@@ -519,7 +521,7 @@ void perspective(GLfloat *m, GLfloat fovy, GLfloat aspect, GLfloat zNear, GLfloa
+    identity(tmp);
+ 
+    deltaZ = zFar - zNear;
+-   sincos(radians, &sine, &cosine);
++   _sincos(radians, &sine, &cosine);
+ 
+    if ((deltaZ == 0) || (sine == 0) || (aspect == 0))
+       return;
+-- 
+2.50.1 (Apple Git-155)
+
diff --git a/pkgs/by-name/gt/gtk4/hooks/clean-immodules-cache.sh b/pkgs/by-name/gt/gtk4/hooks/clean-immodules-cache.sh
new file mode 100644
index 000000000000..0868a4a39101
--- /dev/null
+++ b/pkgs/by-name/gt/gtk4/hooks/clean-immodules-cache.sh
@@ -0,0 +1,15 @@
+# shellcheck shell=bash
+
+fixupOutputHooks+=(_gtkCleanImmodulesCache)
+
+# Clean comments that link to generator of the file
+_gtkCleanImmodulesCache() {
+    # gtk_module_path is where the modules are installed
+    # https://gitlab.gnome.org/GNOME/gtk/-/blob/3.24.24/gtk/gtkmodules.c#L68
+    # gtk_binary_version can be retrived with:
+    # pkg-config --variable=gtk_binary_version gtk+-3.0
+    local f="${prefix:?}/lib/@gtk_module_path@/@gtk_binary_version@/immodules.cache"
+    if [ -f "$f" ]; then
+        sed 's|Created by .*bin/gtk-query-|Created by bin/gtk-query-|' -i "$f"
+    fi
+}
diff --git a/pkgs/by-name/gt/gtk4/hooks/drop-icon-theme-cache.sh b/pkgs/by-name/gt/gtk4/hooks/drop-icon-theme-cache.sh
new file mode 100644
index 000000000000..0762285843eb
--- /dev/null
+++ b/pkgs/by-name/gt/gtk4/hooks/drop-icon-theme-cache.sh
@@ -0,0 +1,19 @@
+# shellcheck shell=bash
+
+# Packages often run gtk-update-icon-cache to include their icons in themes’ icon cache.
+# However, since each package is installed to its own prefix, the files will only collide.
+dropIconThemeCache() {
+    if [[ -z "${dontDropIconThemeCache:-}" ]]; then
+        local icondir="${out:?}/share/icons"
+        if [[ -d "${icondir}" ]]; then
+            # App icons are supposed to go to hicolor theme, since it is a fallback theme as per [icon-theme-spec], but some might still choose to install stylized icons to other themes.
+            find "${icondir}" -name 'icon-theme.cache' -print0 \
+              | while IFS= read -r -d '' file; do
+                echo "Removing ${file}"
+                rm -f "${file}"
+            done
+        fi
+    fi
+}
+
+appendToVar preFixupPhases dropIconThemeCache
diff --git a/pkgs/by-name/gt/gtk4/package.nix b/pkgs/by-name/gt/gtk4/package.nix
new file mode 100644
index 000000000000..edd5393618ec
--- /dev/null
+++ b/pkgs/by-name/gt/gtk4/package.nix
@@ -0,0 +1,326 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  replaceVars,
+  fetchurl,
+  fetchpatch,
+  pkg-config,
+  docutils,
+  gettext,
+  graphene,
+  gi-docgen,
+  meson,
+  mesonEmulatorHook,
+  ninja,
+  python3,
+  makeWrapper,
+  shared-mime-info,
+  isocodes,
+  glib,
+  cairo,
+  pango,
+  gdk-pixbuf,
+  gobject-introspection,
+  fribidi,
+  harfbuzz,
+  xorg,
+  libepoxy,
+  libxkbcommon,
+  libpng,
+  libtiff,
+  librsvg,
+  libjpeg,
+  libxml2,
+  gnome,
+  gsettings-desktop-schemas,
+  gst_all_1,
+  sassc,
+  trackerSupport ? stdenv.hostPlatform.isLinux,
+  tinysparql,
+  x11Support ? stdenv.hostPlatform.isLinux,
+  waylandSupport ? stdenv.hostPlatform.isLinux,
+  libGL,
+  vulkanSupport ? stdenv.hostPlatform.isLinux,
+  shaderc,
+  vulkan-loader,
+  vulkan-headers,
+  libdrm,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  xineramaSupport ? stdenv.hostPlatform.isLinux,
+  cupsSupport ? stdenv.hostPlatform.isLinux,
+  compileSchemas ? stdenv.hostPlatform.emulatorAvailable buildPackages,
+  cups,
+  libexecinfo,
+  broadwaySupport ? true,
+  testers,
+  darwinMinVersionHook,
+}:
+
+let
+
+  gtkCleanImmodulesCache = replaceVars ./hooks/clean-immodules-cache.sh {
+    gtk_module_path = "gtk-4.0";
+    gtk_binary_version = "4.0.0";
+  };
+
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gtk4";
+  version = "4.20.3";
+
+  outputs = [
+    "out"
+    "dev"
+  ]
+  ++ lib.optionals x11Support [ "devdoc" ];
+  outputBin = "dev";
+
+  setupHooks = [
+    ./hooks/drop-icon-theme-cache.sh
+    gtkCleanImmodulesCache
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gtk/${lib.versions.majorMinor finalAttrs.version}/gtk-${finalAttrs.version}.tar.xz";
+    hash = "sha256-KHPykDCIpmxxFz6i7YX/riZqZrlyw6SEK7svbxh+wVM=";
+  };
+
+  # TODO: make it unconditional on rebuild, drop on version >= 4.20.4
+  patches = lib.optional stdenv.hostPlatform.is32bit (fetchpatch {
+    url = "https://gitlab.gnome.org/GNOME/gtk/-/commit/3b7ed49f26700c65fa9c6f41cf40d4fd5f921756.diff";
+    hash = "sha256-P6cE7fnR5W+H0EWQWJ3hYSu4MwMygPIfS6e0IiXlQv8=";
+  });
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    docutils # for rst2man, rst2html5
+    gettext
+    gobject-introspection
+    makeWrapper
+    meson
+    ninja
+    pkg-config
+    python3
+    sassc
+    gi-docgen
+    libxml2 # for xmllint
+  ]
+  ++ lib.optionals (compileSchemas && !stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    mesonEmulatorHook
+  ]
+  ++ lib.optionals waylandSupport [
+    wayland-scanner
+  ]
+  ++ lib.optionals vulkanSupport [
+    shaderc # for glslc
+  ]
+  ++ finalAttrs.setupHooks;
+
+  buildInputs = [
+    libxkbcommon
+    libpng
+    libtiff
+    librsvg
+    libjpeg
+    (libepoxy.override { inherit x11Support; })
+    isocodes
+  ]
+  ++ lib.optionals vulkanSupport [
+    vulkan-headers
+    libdrm
+  ]
+  ++ [
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-bad
+    fribidi
+    harfbuzz
+  ]
+  ++ (with xorg; [
+    libICE
+    libSM
+    libXcursor
+    libXdamage
+    libXi
+    libXrandr
+    libXrender
+  ])
+  ++ lib.optionals trackerSupport [
+    tinysparql
+  ]
+  ++ lib.optionals waylandSupport [
+    libGL
+    wayland
+    wayland-protocols
+  ]
+  ++ lib.optionals xineramaSupport [
+    xorg.libXinerama
+  ]
+  ++ lib.optionals cupsSupport [
+    cups
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isMusl [
+    libexecinfo
+  ];
+  #TODO: colord?
+
+  propagatedBuildInputs = [
+    # Required by pkg-config files.
+    cairo
+    gdk-pixbuf
+    glib
+    graphene
+    pango
+  ]
+  ++ lib.optionals waylandSupport [
+    wayland
+  ]
+  ++ lib.optionals vulkanSupport [
+    vulkan-loader
+  ]
+  ++ [
+    # Required for GSettings schemas at runtime.
+    # Will be picked up by wrapGAppsHook4.
+    gsettings-desktop-schemas
+  ];
+
+  mesonFlags = [
+    # ../docs/tools/shooter.c:4:10: fatal error: 'cairo-xlib.h' file not found
+    (lib.mesonBool "documentation" x11Support)
+    "-Dbuild-tests=false"
+    (lib.mesonEnable "tracker" trackerSupport)
+    (lib.mesonBool "broadway-backend" broadwaySupport)
+    (lib.mesonEnable "vulkan" vulkanSupport)
+    (lib.mesonEnable "print-cups" cupsSupport)
+    (lib.mesonBool "x11-backend" x11Support)
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isAarch64) [
+    "-Dmedia-gstreamer=disabled" # requires gstreamer-gl
+  ];
+
+  doCheck = false; # needs X11
+
+  separateDebugInfo = stdenv.hostPlatform.isLinux;
+
+  # These are the defines that'd you'd get with --enable-debug=minimum (default).
+  # See: https://developer.gnome.org/gtk3/stable/gtk-building.html#extra-configuration-options
+  env = {
+    NIX_CFLAGS_COMPILE = "-DG_ENABLE_DEBUG -DG_DISABLE_CAST_CHECKS";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isMusl {
+    NIX_LDFLAGS = "-lexecinfo";
+  };
+
+  postPatch = ''
+    # this conditional gates the installation of share/gsettings-schemas/.../glib-2.0/schemas/gschemas.compiled.
+    substituteInPlace meson.build \
+      --replace 'if not meson.is_cross_build()' 'if ${lib.boolToString compileSchemas}'
+
+    files=(
+      build-aux/meson/gen-profile-conf.py
+      build-aux/meson/gen-visibility-macros.py
+      demos/gtk-demo/geninclude.py
+      gdk/broadway/gen-c-array.py
+      gdk/gen-gdk-gresources-xml.py
+      gtk/gen-gtk-gresources-xml.py
+      gtk/gentypefuncs.py
+    )
+
+    chmod +x ''${files[@]}
+    patchShebangs ''${files[@]}
+
+  '';
+
+  preInstall = ''
+    OLD_PATH="$PATH"
+    PATH="$PATH:$dev/bin" # so the install script finds gtk4-update-icon-cache
+  '';
+
+  postInstall = ''
+    PATH="$OLD_PATH"
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    # The updater is needed for nixos env and it's tiny.
+    moveToOutput bin/gtk4-update-icon-cache "$out"
+    # Launcher
+    moveToOutput bin/gtk-launch "$out"
+
+    # TODO: patch glib directly
+    for f in $dev/bin/gtk4-encode-symbolic-svg; do
+      wrapProgram $f --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
+    done
+  ''
+  + lib.optionalString broadwaySupport ''
+    # Broadway daemon
+    moveToOutput bin/gtk4-broadwayd "$out"
+  '';
+
+  # Wrap demos
+  postFixup =
+    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      demos=(gtk4-demo gtk4-demo-application gtk4-widget-factory)
+
+      for program in ''${demos[@]}; do
+        wrapProgram $dev/bin/$program \
+          --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share/gsettings-schemas/${finalAttrs.pname}-${finalAttrs.version}"
+      done
+    ''
+    + lib.optionalString x11Support ''
+      # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+      moveToOutput "share/doc" "$devdoc"
+    '';
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "gtk";
+      versionPolicy = "odd-unstable";
+      attrPath = "gtk4";
+    };
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
+  };
+
+  meta = {
+    description = "Multi-platform toolkit for creating graphical user interfaces";
+    longDescription = ''
+      GTK is a highly usable, feature rich toolkit for creating
+      graphical user interfaces which boasts cross platform
+      compatibility and an easy to use API.  GTK it is written in C,
+      but has bindings to many other popular programming languages
+      such as C++, Python and C# among others.  GTK is licensed
+      under the GNU LGPL 2.1 allowing development of both free and
+      proprietary software with GTK without any license fees or
+      royalties.
+    '';
+    homepage = "https://www.gtk.org/";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [ raskin ];
+    teams = [ lib.teams.gnome ];
+    platforms = lib.platforms.all;
+    changelog = "https://gitlab.gnome.org/GNOME/gtk/-/raw/${finalAttrs.version}/NEWS";
+    pkgConfigModules = [
+      "gtk4"
+    ]
+    ++ lib.optionals broadwaySupport [
+      "gtk4-broadway"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isUnix [
+      "gtk4-unix-print"
+    ]
+    ++ lib.optionals waylandSupport [
+      "gtk4-wayland"
+    ]
+    ++ lib.optionals x11Support [
+      "gtk4-x11"
+    ];
+  };
+})
diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
deleted file mode 100644
index c8c62632c9ef..000000000000
--- a/pkgs/development/libraries/gtk/2.x.nix
+++ /dev/null
@@ -1,180 +0,0 @@
-{
-  config,
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  atk,
-  buildPackages,
-  cairo,
-  cups,
-  gdk-pixbuf,
-  gettext,
-  glib,
-  gobject-introspection,
-  libXcomposite,
-  libXcursor,
-  libXdamage,
-  libXi,
-  libXinerama,
-  libXrandr,
-  libXrender,
-  pango,
-  perl,
-  pkg-config,
-  replaceVars,
-  testers,
-  gdktarget ? if stdenv.hostPlatform.isDarwin then "quartz" else "x11",
-  cupsSupport ? config.gtk2.cups or stdenv.hostPlatform.isLinux,
-  xineramaSupport ? stdenv.hostPlatform.isLinux,
-}:
-
-let
-  gtkCleanImmodulesCache = replaceVars ./hooks/clean-immodules-cache.sh {
-    gtk_module_path = "gtk-2.0";
-    gtk_binary_version = "2.10.0";
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gtk+";
-  version = "2.24.33";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gtk+/2.24/gtk+-${finalAttrs.version}.tar.xz";
-    hash = "sha256-rCrHV/WULTGKMRpUsMgLXvKV8pnCpzxjL2v7H/Scxto=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "devdoc"
-  ];
-  outputBin = "dev";
-
-  setupHooks = [
-    ./hooks/drop-icon-theme-cache.sh
-    gtkCleanImmodulesCache
-  ];
-
-  nativeBuildInputs = finalAttrs.setupHooks ++ [
-    gdk-pixbuf
-    gettext
-    gobject-introspection
-    perl
-    pkg-config
-  ];
-
-  patches = [
-    ./patches/2.0-immodules.cache.patch
-    ./patches/gtk2-theme-paths.patch
-    (fetchpatch {
-      # https://gitlab.gnome.org/GNOME/gtk/-/issues/6786
-      name = "CVE-2024-6655.patch";
-      url = "https://gitlab.gnome.org/GNOME/gtk/-/commit/3bbf0b6176d42836d23c36a6ac410e807ec0a7a7.patch";
-      hash = "sha256-mstOPk9NNpUwScrdEbvGhmAv8jlds3SBdj53T0q33vM=";
-    })
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    ./patches/2.0-gnome_bugzilla_557780_306776_freeciv_darwin.patch
-    ./patches/2.0-darwin-x11.patch
-    # Fixes an incompatible function pointer conversion and implicit int errors with clang 16.
-    ./patches/2.0-clang.patch
-  ];
-
-  propagatedBuildInputs = [
-    atk
-    cairo
-    gdk-pixbuf
-    glib
-    pango
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin) [
-    libXcomposite
-    libXcursor
-    libXi
-    libXrandr
-    libXrender
-  ]
-  ++ lib.optional xineramaSupport libXinerama
-  ++ lib.optional cupsSupport cups
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libXdamage
-  ];
-
-  preConfigure = lib.optionalString (
-    stdenv.hostPlatform.isDarwin && lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11"
-  ) "MACOSX_DEPLOYMENT_TARGET=10.16";
-
-  configureFlags = [
-    "--sysconfdir=/etc"
-    "--with-gdktarget=${gdktarget}"
-    "--with-xinput=yes"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "--disable-glibtest"
-    "--disable-introspection"
-    "--disable-visibility"
-  ]
-  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    "ac_cv_path_GTK_UPDATE_ICON_CACHE=${buildPackages.gtk2}/bin/gtk-update-icon-cache"
-    "ac_cv_path_GDK_PIXBUF_CSOURCE=${buildPackages.gdk-pixbuf.dev}/bin/gdk-pixbuf-csource"
-  ];
-
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = toString [
-      "-Wno-error=implicit-int"
-      "-Wno-error=incompatible-pointer-types"
-    ];
-  };
-
-  enableParallelBuilding = true;
-
-  installFlags = [
-    "sysconfdir=${placeholder "out"}/etc"
-  ];
-
-  doCheck = false; # needs X11
-
-  postInstall = ''
-    moveToOutput share/gtk-2.0/demo "$devdoc"
-    # The updater is needed for nixos env and it's tiny.
-    moveToOutput bin/gtk-update-icon-cache "$out"
-  '';
-
-  passthru = {
-    gtkExeEnvPostBuild = ''
-      rm $out/lib/gtk-2.0/2.10.0/immodules.cache
-      $out/bin/gtk-query-immodules-2.0 $out/lib/gtk-2.0/2.10.0/immodules/*.so > $out/lib/gtk-2.0/2.10.0/immodules.cache
-    ''; # workaround for bug of nix-mode for Emacs */ '';
-    inherit gdktarget;
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-  };
-
-  meta = {
-    homepage = "https://www.gtk.org/";
-    description = "Multi-platform toolkit for creating graphical user interfaces";
-    longDescription = ''
-      GTK is a highly usable, feature rich toolkit for creating graphical user
-      interfaces which boasts cross platform compatibility and an easy to use
-      API.  GTK it is written in C, but has bindings to many other popular
-      programming languages such as C++, Python and C# among others.  GTK is
-      licensed under the GNU LGPL 2.1 allowing development of both free and
-      proprietary software with GTK without any license fees or royalties.
-    '';
-    changelog = "https://gitlab.gnome.org/GNOME/gtk/-/raw/${finalAttrs.version}/NEWS";
-    license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [
-      lovek323
-      raskin
-    ];
-    platforms = lib.platforms.all;
-    pkgConfigModules = [
-      "gdk-2.0"
-      "gtk+-2.0"
-    ]
-    ++ lib.optionals (gdktarget == "x11") [
-      "gdk-x11-2.0"
-      "gtk+-x11-2.0"
-    ];
-  };
-})
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
deleted file mode 100644
index df643c263bbc..000000000000
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ /dev/null
@@ -1,305 +0,0 @@
-{
-  lib,
-  stdenv,
-  replaceVars,
-  fetchurl,
-  pkg-config,
-  gettext,
-  docbook-xsl-nons,
-  docbook_xml_dtd_43,
-  gtk-doc,
-  meson,
-  mesonEmulatorHook,
-  ninja,
-  python3,
-  makeWrapper,
-  shared-mime-info,
-  isocodes,
-  expat,
-  glib,
-  cairo,
-  pango,
-  gdk-pixbuf,
-  atk,
-  at-spi2-atk,
-  gobject-introspection,
-  buildPackages,
-  withIntrospection ?
-    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.emulatorAvailable buildPackages,
-  compileSchemas ? stdenv.hostPlatform.emulatorAvailable buildPackages,
-  fribidi,
-  xorg,
-  libepoxy,
-  libxkbcommon,
-  libxml2,
-  gnome,
-  gsettings-desktop-schemas,
-  sassc,
-  trackerSupport ? stdenv.hostPlatform.isLinux && (stdenv.buildPlatform == stdenv.hostPlatform),
-  tinysparql,
-  x11Support ? stdenv.hostPlatform.isLinux,
-  waylandSupport ? stdenv.hostPlatform.isLinux,
-  libGL,
-  wayland,
-  wayland-protocols,
-  xineramaSupport ? stdenv.hostPlatform.isLinux,
-  cupsSupport ? stdenv.hostPlatform.isLinux,
-  cups,
-  broadwaySupport ? true,
-  wayland-scanner,
-  testers,
-}:
-
-let
-
-  gtkCleanImmodulesCache = replaceVars ./hooks/clean-immodules-cache.sh {
-    gtk_module_path = "gtk-3.0";
-    gtk_binary_version = "3.0.0";
-  };
-
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gtk+3";
-  version = "3.24.51";
-
-  outputs = [
-    "out"
-    "dev"
-  ]
-  ++ lib.optional withIntrospection "devdoc";
-  outputBin = "dev";
-
-  setupHooks = [
-    ./hooks/drop-icon-theme-cache.sh
-    gtkCleanImmodulesCache
-  ];
-
-  src =
-    let
-      inherit (finalAttrs) version;
-    in
-    fetchurl {
-      url = "mirror://gnome/sources/gtk/${lib.versions.majorMinor version}/gtk-${version}.tar.xz";
-      hash = "sha256-ABOHfGvSPC2+Qq18cKBT0ORJvmZzZXTjeGfEnF+QWk8=";
-    };
-
-  patches = [
-    ./patches/3.0-immodules.cache.patch
-    ./patches/3.0-Xft-setting-fallback-compute-DPI-properly.patch
-    # Backport of MR 5531 to fix sincos detection with clang
-    # Adds proper headers and -D_GNU_SOURCE to function checks
-    # MR 5531 was only merged into GTK 4, never backported to gtk-3-24
-    # See: https://github.com/NixOS/nixpkgs/pull/449689
-    # Upstream: https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5531
-    ./patches/3.0-mr5531-backport.patch
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # X11 module requires <gio/gdesktopappinfo.h> which is not installed on Darwin
-    # let’s drop that dependency in similar way to how other parts of the library do it
-    # e.g. https://gitlab.gnome.org/GNOME/gtk/blob/3.24.4/gtk/gtk-launch.c#L31-33
-    # https://gitlab.gnome.org/GNOME/gtk/merge_requests/536
-    ./patches/3.0-darwin-x11.patch
-  ];
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-  nativeBuildInputs = [
-    gettext
-    makeWrapper
-    meson
-    ninja
-    pkg-config
-    python3
-    sassc
-    gdk-pixbuf
-  ]
-  ++ finalAttrs.setupHooks
-  ++ lib.optionals withIntrospection [
-    gobject-introspection
-    docbook_xml_dtd_43
-    docbook-xsl-nons
-    gtk-doc
-    # For xmllint
-    libxml2
-  ]
-  ++
-    lib.optionals
-      ((withIntrospection || compileSchemas) && !stdenv.buildPlatform.canExecute stdenv.hostPlatform)
-      [
-        mesonEmulatorHook
-      ]
-  ++ lib.optionals waylandSupport [
-    wayland-scanner
-  ];
-
-  buildInputs =
-    lib.optionals (x11Support || waylandSupport) [
-      # TODO: Reorder me on `staging`.
-      libxkbcommon
-    ]
-    ++ [
-      (libepoxy.override { inherit x11Support; })
-    ]
-    ++ lib.optionals (x11Support || waylandSupport) [
-      isocodes
-    ]
-    ++ lib.optionals trackerSupport [
-      tinysparql
-    ];
-  #TODO: colord?
-
-  propagatedBuildInputs = [
-    at-spi2-atk
-    atk
-    cairo
-    expat
-    fribidi
-    gdk-pixbuf
-    glib
-    gsettings-desktop-schemas
-  ]
-  ++ lib.optionals x11Support (
-    with xorg;
-    [
-      libICE
-      libSM
-      libXcomposite
-      libXcursor
-      libXdamage
-      libXfixes
-      libXi
-      libXrandr
-      libXrender
-    ]
-  )
-  ++ [
-    # TODO: Reorder me on `staging`.
-    pango
-  ]
-  ++ lib.optionals waylandSupport [
-    libGL
-    wayland
-    wayland-protocols
-  ]
-  ++ lib.optionals xineramaSupport [
-    xorg.libXinerama
-  ]
-  ++ lib.optionals cupsSupport [
-    cups
-  ];
-
-  mesonFlags = [
-    "-Dgtk_doc=${lib.boolToString withIntrospection}"
-    "-Dtests=false"
-    "-Dtracker3=${lib.boolToString trackerSupport}"
-    "-Dbroadway_backend=${lib.boolToString broadwaySupport}"
-    "-Dx11_backend=${lib.boolToString x11Support}"
-    "-Dquartz_backend=${lib.boolToString (stdenv.hostPlatform.isDarwin && !x11Support)}"
-    "-Dintrospection=${lib.boolToString withIntrospection}"
-  ];
-
-  doCheck = false; # needs X11
-
-  separateDebugInfo = stdenv.hostPlatform.isLinux;
-
-  # These are the defines that'd you'd get with --enable-debug=minimum (default).
-  # See: https://developer.gnome.org/gtk3/stable/gtk-building.html#extra-configuration-options
-  env.NIX_CFLAGS_COMPILE = "-DG_ENABLE_DEBUG -DG_DISABLE_CAST_CHECKS";
-
-  postPatch = ''
-    # See https://github.com/NixOS/nixpkgs/issues/132259
-    substituteInPlace meson.build \
-      --replace "x11_enabled = false" ""
-
-    # this conditional gates the installation of share/gsettings-schemas/.../glib-2.0/schemas/gschemas.compiled.
-    substituteInPlace meson.build \
-      --replace 'if not meson.is_cross_build()' 'if ${lib.boolToString compileSchemas}'
-
-    files=(
-      build-aux/meson/post-install.py
-      demos/gtk-demo/geninclude.py
-      gdk/broadway/gen-c-array.py
-      gdk/gen-gdk-gresources-xml.py
-      gtk/cursor/dnd-copy.png
-      gtk/gen-gtk-gresources-xml.py
-      gtk/gen-rc.py
-      gtk/gentypefuncs.py
-    )
-
-    chmod +x ''${files[@]}
-    patchShebangs ''${files[@]}
-  '';
-
-  postInstall =
-    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-      # The updater is needed for nixos env and it's tiny.
-      moveToOutput bin/gtk-update-icon-cache "$out"
-      # Launcher
-      moveToOutput bin/gtk-launch "$out"
-      # Broadway daemon
-      moveToOutput bin/broadwayd "$out"
-
-      # TODO: patch glib directly
-      for f in $dev/bin/gtk-encode-symbolic-svg; do
-        wrapProgram $f --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
-      done
-    ''
-    + lib.optionalString (stdenv.buildPlatform == stdenv.hostPlatform) ''
-      GTK_PATH="''${out:?}/lib/gtk-3.0/3.0.0/immodules/" ''${dev:?}/bin/gtk-query-immodules-3.0 > "''${out:?}/lib/gtk-3.0/3.0.0/immodules.cache"
-    '';
-
-  # Wrap demos
-  postFixup =
-    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-      demos=(gtk3-demo gtk3-demo-application gtk3-icon-browser gtk3-widget-factory)
-
-      for program in ''${demos[@]}; do
-        wrapProgram $dev/bin/$program \
-          --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share/gsettings-schemas/${finalAttrs.pname}-${finalAttrs.version}"
-      done
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      # a comment created a cycle between outputs
-      sed '/^# ModulesPath =/d' -i "$out"/lib/gtk-*/*/immodules.cache
-    '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gtk";
-      attrPath = "gtk3";
-      freeze = true;
-    };
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-  };
-
-  meta = {
-    description = "Multi-platform toolkit for creating graphical user interfaces";
-    longDescription = ''
-      GTK is a highly usable, feature rich toolkit for creating
-      graphical user interfaces which boasts cross platform
-      compatibility and an easy to use API.  GTK it is written in C,
-      but has bindings to many other popular programming languages
-      such as C++, Python and C# among others.  GTK is licensed
-      under the GNU LGPL 2.1 allowing development of both free and
-      proprietary software with GTK without any license fees or
-      royalties.
-    '';
-    homepage = "https://www.gtk.org/";
-    license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [ raskin ];
-    teams = [ lib.teams.gnome ];
-    pkgConfigModules = [
-      "gdk-3.0"
-      "gtk+-3.0"
-    ]
-    ++ lib.optionals x11Support [
-      "gdk-x11-3.0"
-      "gtk+-x11-3.0"
-    ];
-    platforms = lib.platforms.all;
-    changelog = "https://gitlab.gnome.org/GNOME/gtk/-/raw/${finalAttrs.version}/NEWS";
-  };
-})
diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
deleted file mode 100644
index edd5393618ec..000000000000
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ /dev/null
@@ -1,326 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPackages,
-  replaceVars,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  docutils,
-  gettext,
-  graphene,
-  gi-docgen,
-  meson,
-  mesonEmulatorHook,
-  ninja,
-  python3,
-  makeWrapper,
-  shared-mime-info,
-  isocodes,
-  glib,
-  cairo,
-  pango,
-  gdk-pixbuf,
-  gobject-introspection,
-  fribidi,
-  harfbuzz,
-  xorg,
-  libepoxy,
-  libxkbcommon,
-  libpng,
-  libtiff,
-  librsvg,
-  libjpeg,
-  libxml2,
-  gnome,
-  gsettings-desktop-schemas,
-  gst_all_1,
-  sassc,
-  trackerSupport ? stdenv.hostPlatform.isLinux,
-  tinysparql,
-  x11Support ? stdenv.hostPlatform.isLinux,
-  waylandSupport ? stdenv.hostPlatform.isLinux,
-  libGL,
-  vulkanSupport ? stdenv.hostPlatform.isLinux,
-  shaderc,
-  vulkan-loader,
-  vulkan-headers,
-  libdrm,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
-  xineramaSupport ? stdenv.hostPlatform.isLinux,
-  cupsSupport ? stdenv.hostPlatform.isLinux,
-  compileSchemas ? stdenv.hostPlatform.emulatorAvailable buildPackages,
-  cups,
-  libexecinfo,
-  broadwaySupport ? true,
-  testers,
-  darwinMinVersionHook,
-}:
-
-let
-
-  gtkCleanImmodulesCache = replaceVars ./hooks/clean-immodules-cache.sh {
-    gtk_module_path = "gtk-4.0";
-    gtk_binary_version = "4.0.0";
-  };
-
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gtk4";
-  version = "4.20.3";
-
-  outputs = [
-    "out"
-    "dev"
-  ]
-  ++ lib.optionals x11Support [ "devdoc" ];
-  outputBin = "dev";
-
-  setupHooks = [
-    ./hooks/drop-icon-theme-cache.sh
-    gtkCleanImmodulesCache
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gtk/${lib.versions.majorMinor finalAttrs.version}/gtk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-KHPykDCIpmxxFz6i7YX/riZqZrlyw6SEK7svbxh+wVM=";
-  };
-
-  # TODO: make it unconditional on rebuild, drop on version >= 4.20.4
-  patches = lib.optional stdenv.hostPlatform.is32bit (fetchpatch {
-    url = "https://gitlab.gnome.org/GNOME/gtk/-/commit/3b7ed49f26700c65fa9c6f41cf40d4fd5f921756.diff";
-    hash = "sha256-P6cE7fnR5W+H0EWQWJ3hYSu4MwMygPIfS6e0IiXlQv8=";
-  });
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    docutils # for rst2man, rst2html5
-    gettext
-    gobject-introspection
-    makeWrapper
-    meson
-    ninja
-    pkg-config
-    python3
-    sassc
-    gi-docgen
-    libxml2 # for xmllint
-  ]
-  ++ lib.optionals (compileSchemas && !stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    mesonEmulatorHook
-  ]
-  ++ lib.optionals waylandSupport [
-    wayland-scanner
-  ]
-  ++ lib.optionals vulkanSupport [
-    shaderc # for glslc
-  ]
-  ++ finalAttrs.setupHooks;
-
-  buildInputs = [
-    libxkbcommon
-    libpng
-    libtiff
-    librsvg
-    libjpeg
-    (libepoxy.override { inherit x11Support; })
-    isocodes
-  ]
-  ++ lib.optionals vulkanSupport [
-    vulkan-headers
-    libdrm
-  ]
-  ++ [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
-    fribidi
-    harfbuzz
-  ]
-  ++ (with xorg; [
-    libICE
-    libSM
-    libXcursor
-    libXdamage
-    libXi
-    libXrandr
-    libXrender
-  ])
-  ++ lib.optionals trackerSupport [
-    tinysparql
-  ]
-  ++ lib.optionals waylandSupport [
-    libGL
-    wayland
-    wayland-protocols
-  ]
-  ++ lib.optionals xineramaSupport [
-    xorg.libXinerama
-  ]
-  ++ lib.optionals cupsSupport [
-    cups
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isMusl [
-    libexecinfo
-  ];
-  #TODO: colord?
-
-  propagatedBuildInputs = [
-    # Required by pkg-config files.
-    cairo
-    gdk-pixbuf
-    glib
-    graphene
-    pango
-  ]
-  ++ lib.optionals waylandSupport [
-    wayland
-  ]
-  ++ lib.optionals vulkanSupport [
-    vulkan-loader
-  ]
-  ++ [
-    # Required for GSettings schemas at runtime.
-    # Will be picked up by wrapGAppsHook4.
-    gsettings-desktop-schemas
-  ];
-
-  mesonFlags = [
-    # ../docs/tools/shooter.c:4:10: fatal error: 'cairo-xlib.h' file not found
-    (lib.mesonBool "documentation" x11Support)
-    "-Dbuild-tests=false"
-    (lib.mesonEnable "tracker" trackerSupport)
-    (lib.mesonBool "broadway-backend" broadwaySupport)
-    (lib.mesonEnable "vulkan" vulkanSupport)
-    (lib.mesonEnable "print-cups" cupsSupport)
-    (lib.mesonBool "x11-backend" x11Support)
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isAarch64) [
-    "-Dmedia-gstreamer=disabled" # requires gstreamer-gl
-  ];
-
-  doCheck = false; # needs X11
-
-  separateDebugInfo = stdenv.hostPlatform.isLinux;
-
-  # These are the defines that'd you'd get with --enable-debug=minimum (default).
-  # See: https://developer.gnome.org/gtk3/stable/gtk-building.html#extra-configuration-options
-  env = {
-    NIX_CFLAGS_COMPILE = "-DG_ENABLE_DEBUG -DG_DISABLE_CAST_CHECKS";
-  }
-  // lib.optionalAttrs stdenv.hostPlatform.isMusl {
-    NIX_LDFLAGS = "-lexecinfo";
-  };
-
-  postPatch = ''
-    # this conditional gates the installation of share/gsettings-schemas/.../glib-2.0/schemas/gschemas.compiled.
-    substituteInPlace meson.build \
-      --replace 'if not meson.is_cross_build()' 'if ${lib.boolToString compileSchemas}'
-
-    files=(
-      build-aux/meson/gen-profile-conf.py
-      build-aux/meson/gen-visibility-macros.py
-      demos/gtk-demo/geninclude.py
-      gdk/broadway/gen-c-array.py
-      gdk/gen-gdk-gresources-xml.py
-      gtk/gen-gtk-gresources-xml.py
-      gtk/gentypefuncs.py
-    )
-
-    chmod +x ''${files[@]}
-    patchShebangs ''${files[@]}
-
-  '';
-
-  preInstall = ''
-    OLD_PATH="$PATH"
-    PATH="$PATH:$dev/bin" # so the install script finds gtk4-update-icon-cache
-  '';
-
-  postInstall = ''
-    PATH="$OLD_PATH"
-  ''
-  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    # The updater is needed for nixos env and it's tiny.
-    moveToOutput bin/gtk4-update-icon-cache "$out"
-    # Launcher
-    moveToOutput bin/gtk-launch "$out"
-
-    # TODO: patch glib directly
-    for f in $dev/bin/gtk4-encode-symbolic-svg; do
-      wrapProgram $f --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
-    done
-  ''
-  + lib.optionalString broadwaySupport ''
-    # Broadway daemon
-    moveToOutput bin/gtk4-broadwayd "$out"
-  '';
-
-  # Wrap demos
-  postFixup =
-    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-      demos=(gtk4-demo gtk4-demo-application gtk4-widget-factory)
-
-      for program in ''${demos[@]}; do
-        wrapProgram $dev/bin/$program \
-          --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share/gsettings-schemas/${finalAttrs.pname}-${finalAttrs.version}"
-      done
-    ''
-    + lib.optionalString x11Support ''
-      # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
-      moveToOutput "share/doc" "$devdoc"
-    '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gtk";
-      versionPolicy = "odd-unstable";
-      attrPath = "gtk4";
-    };
-    tests = {
-      pkg-config = testers.hasPkgConfigModules {
-        package = finalAttrs.finalPackage;
-      };
-    };
-  };
-
-  meta = {
-    description = "Multi-platform toolkit for creating graphical user interfaces";
-    longDescription = ''
-      GTK is a highly usable, feature rich toolkit for creating
-      graphical user interfaces which boasts cross platform
-      compatibility and an easy to use API.  GTK it is written in C,
-      but has bindings to many other popular programming languages
-      such as C++, Python and C# among others.  GTK is licensed
-      under the GNU LGPL 2.1 allowing development of both free and
-      proprietary software with GTK without any license fees or
-      royalties.
-    '';
-    homepage = "https://www.gtk.org/";
-    license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [ raskin ];
-    teams = [ lib.teams.gnome ];
-    platforms = lib.platforms.all;
-    changelog = "https://gitlab.gnome.org/GNOME/gtk/-/raw/${finalAttrs.version}/NEWS";
-    pkgConfigModules = [
-      "gtk4"
-    ]
-    ++ lib.optionals broadwaySupport [
-      "gtk4-broadway"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isUnix [
-      "gtk4-unix-print"
-    ]
-    ++ lib.optionals waylandSupport [
-      "gtk4-wayland"
-    ]
-    ++ lib.optionals x11Support [
-      "gtk4-x11"
-    ];
-  };
-})
diff --git a/pkgs/development/libraries/gtk/hooks/clean-immodules-cache.sh b/pkgs/development/libraries/gtk/hooks/clean-immodules-cache.sh
deleted file mode 100644
index 0868a4a39101..000000000000
--- a/pkgs/development/libraries/gtk/hooks/clean-immodules-cache.sh
+++ /dev/null
@@ -1,15 +0,0 @@
-# shellcheck shell=bash
-
-fixupOutputHooks+=(_gtkCleanImmodulesCache)
-
-# Clean comments that link to generator of the file
-_gtkCleanImmodulesCache() {
-    # gtk_module_path is where the modules are installed
-    # https://gitlab.gnome.org/GNOME/gtk/-/blob/3.24.24/gtk/gtkmodules.c#L68
-    # gtk_binary_version can be retrived with:
-    # pkg-config --variable=gtk_binary_version gtk+-3.0
-    local f="${prefix:?}/lib/@gtk_module_path@/@gtk_binary_version@/immodules.cache"
-    if [ -f "$f" ]; then
-        sed 's|Created by .*bin/gtk-query-|Created by bin/gtk-query-|' -i "$f"
-    fi
-}
diff --git a/pkgs/development/libraries/gtk/hooks/drop-icon-theme-cache.sh b/pkgs/development/libraries/gtk/hooks/drop-icon-theme-cache.sh
deleted file mode 100644
index 0762285843eb..000000000000
--- a/pkgs/development/libraries/gtk/hooks/drop-icon-theme-cache.sh
+++ /dev/null
@@ -1,19 +0,0 @@
-# shellcheck shell=bash
-
-# Packages often run gtk-update-icon-cache to include their icons in themes’ icon cache.
-# However, since each package is installed to its own prefix, the files will only collide.
-dropIconThemeCache() {
-    if [[ -z "${dontDropIconThemeCache:-}" ]]; then
-        local icondir="${out:?}/share/icons"
-        if [[ -d "${icondir}" ]]; then
-            # App icons are supposed to go to hicolor theme, since it is a fallback theme as per [icon-theme-spec], but some might still choose to install stylized icons to other themes.
-            find "${icondir}" -name 'icon-theme.cache' -print0 \
-              | while IFS= read -r -d '' file; do
-                echo "Removing ${file}"
-                rm -f "${file}"
-            done
-        fi
-    fi
-}
-
-appendToVar preFixupPhases dropIconThemeCache
diff --git a/pkgs/development/libraries/gtk/patches/2.0-clang.patch b/pkgs/development/libraries/gtk/patches/2.0-clang.patch
deleted file mode 100644
index 1e2e73b9833d..000000000000
--- a/pkgs/development/libraries/gtk/patches/2.0-clang.patch
+++ /dev/null
@@ -1,49 +0,0 @@
-diff --git a/gtk/gtkscale.c b/gtk/gtkscale.c
-index 4317523fb8..3c09cd3ae8 100644
---- a/gtk/gtkscale.c
-+++ b/gtk/gtkscale.c
-@@ -1471,7 +1471,7 @@ gtk_scale_add_mark (GtkScale        *scale,
-   mark->position = position;
-  
-   priv->marks = g_slist_insert_sorted_with_data (priv->marks, mark,
--                                                 (GCompareFunc) compare_marks,
-+                                                 (GCompareDataFunc) compare_marks,
-                                                  GINT_TO_POINTER (
-                                                    gtk_range_get_inverted (GTK_RANGE (scale)) 
-                                                    ));
-diff --git a/tests/testmenubars.c b/tests/testmenubars.c
-index 416a939861..c65e82be26 100644
---- a/tests/testmenubars.c
-+++ b/tests/testmenubars.c
-@@ -21,7 +21,7 @@
- #include <gtk/gtk.h>
- 
- static GtkWidget *
--create_menu (depth)
-+create_menu (int depth, gboolean _unused)
- {
-     GtkWidget *menu;
-     GtkWidget *menuitem;
-@@ -35,19 +35,19 @@ create_menu (depth)
-     gtk_menu_shell_append (GTK_MENU_SHELL (menu), menuitem);
-     gtk_widget_show (menuitem);
-     gtk_menu_item_set_submenu (GTK_MENU_ITEM (menuitem),
--			       create_menu (depth - 1));
-+			       create_menu (depth - 1, _unused));
- 
-     menuitem = gtk_menu_item_new_with_mnemonic ("Two");
-     gtk_menu_shell_append (GTK_MENU_SHELL (menu), menuitem);
-     gtk_widget_show (menuitem);
-     gtk_menu_item_set_submenu (GTK_MENU_ITEM (menuitem),
--			       create_menu (depth - 1));
-+			       create_menu (depth - 1, _unused));
- 
-     menuitem = gtk_menu_item_new_with_mnemonic ("Three");
-     gtk_menu_shell_append (GTK_MENU_SHELL (menu), menuitem);
-     gtk_widget_show (menuitem);
-     gtk_menu_item_set_submenu (GTK_MENU_ITEM (menuitem),
--			       create_menu (depth - 1));
-+			       create_menu (depth - 1, _unused));
- 
-     return menu;
- }
diff --git a/pkgs/development/libraries/gtk/patches/2.0-darwin-x11.patch b/pkgs/development/libraries/gtk/patches/2.0-darwin-x11.patch
deleted file mode 100644
index 9725cfb84260..000000000000
--- a/pkgs/development/libraries/gtk/patches/2.0-darwin-x11.patch
+++ /dev/null
@@ -1,22 +0,0 @@
---- a/gdk/x11/gdkapplaunchcontext-x11.c
-+++ b/gdk/x11/gdkapplaunchcontext-x11.c
-@@ -26,7 +26,6 @@
- #include <unistd.h>
- 
- #include <glib.h>
--#include <gio/gdesktopappinfo.h>
- 
- #include "gdkx.h"
- #include "gdkapplaunchcontext.h"
-@@ -363,10 +362,7 @@
-   else
-     workspace_str = NULL;
- 
--  if (G_IS_DESKTOP_APP_INFO (info))
--    application_id = g_desktop_app_info_get_filename (G_DESKTOP_APP_INFO (info));
--  else
--    application_id = NULL;
-+  application_id = NULL;
- 
-   startup_id = g_strdup_printf ("%s-%lu-%s-%s-%d_TIME%lu",
-                                 g_get_prgname (),
diff --git a/pkgs/development/libraries/gtk/patches/2.0-gnome_bugzilla_557780_306776_freeciv_darwin.patch b/pkgs/development/libraries/gtk/patches/2.0-gnome_bugzilla_557780_306776_freeciv_darwin.patch
deleted file mode 100644
index 3b1c080abf08..000000000000
--- a/pkgs/development/libraries/gtk/patches/2.0-gnome_bugzilla_557780_306776_freeciv_darwin.patch
+++ /dev/null
@@ -1,54 +0,0 @@
-From 8b822ab0060acdf4217f589411fe71574cbb09c0 Mon Sep 17 00:00:00 2001
-From: Daniel Trebbien <dtrebbien@gmail.com>
-Date: Fri, 3 Jul 2015 12:08:18 -0400
-Subject: [PATCH] quartz: Bug 557780 - Missing support for depth == 1 in
- gdk_image_new_for_depth()
-
-When the gtk2 client of Freeciv is started, an assertion failure is seen
-immediately and the client stops:
-"Gdk:ERROR:gdkimage-quartz.c:325:_gdk_image_new_for_depth: assertion
-failed: (depth == 24 || depth == 32)"
-
-In this case, _gdk_image_new_for_depth() is being called from
-_gdk_quartz_image_copy_to_image(). The GdkImage passed to this function
-is NULL so a new GdkImage is created. However, the depth of the passed
-GdkDrawable is 1 and this is passed directly as the `depth' parameter to
-_gdk_image_new_for_depth(), leading to the assertion failure.
-
-In _gdk_quartz_image_copy_to_image(), rather than directly pass the
-GdkDrawable's depth to _gdk_image_new_for_depth(), if the depth is 1,
-then create the new GdkImage with depth 24. The case where the depth is
-1 is already handled in _gdk_quartz_image_copy_to_image().
-
-This allows the Freeciv 2.5.0 gtk2 client to start and play a game.
----
- gdk/quartz/gdkimage-quartz.c | 13 +++++++++----
- 1 file changed, 9 insertions(+), 4 deletions(-)
-
-diff --git a/gdk/quartz/gdkimage-quartz.c b/gdk/quartz/gdkimage-quartz.c
-index 493efba..853ef61 100644
---- a/gdk/quartz/gdkimage-quartz.c
-+++ b/gdk/quartz/gdkimage-quartz.c
-@@ -43,10 +43,15 @@ _gdk_quartz_image_copy_to_image (GdkDrawable *drawable,
- 
-   screen = gdk_drawable_get_screen (drawable);
-   if (!image)
--    image = _gdk_image_new_for_depth (screen, GDK_IMAGE_FASTEST, NULL, 
--				      width, height,
--				      gdk_drawable_get_depth (drawable));
--  
-+    {
-+      gint drawable_depth = gdk_drawable_get_depth (drawable);
-+      if (drawable_depth == 1)
-+        drawable_depth = 24;
-+      image = _gdk_image_new_for_depth (screen, GDK_IMAGE_FASTEST, NULL,
-+                                        width, height,
-+                                        drawable_depth);
-+    }
-+
-   if (GDK_IS_PIXMAP_IMPL_QUARTZ (drawable))
-     {
-       GdkPixmapImplQuartz *pix_impl;
--- 
-2.3.2 (Apple Git-55)
-
diff --git a/pkgs/development/libraries/gtk/patches/2.0-immodules.cache.patch b/pkgs/development/libraries/gtk/patches/2.0-immodules.cache.patch
deleted file mode 100644
index 1b8231756e71..000000000000
--- a/pkgs/development/libraries/gtk/patches/2.0-immodules.cache.patch
+++ /dev/null
@@ -1,27 +0,0 @@
---- a/gtk/gtkrc.c	2014-09-30 05:02:17.000000000 +0900
-+++ b/gtk/gtkrc.c	2016-04-09 17:39:51.363288355 +0900
-@@ -445,5 +445,23 @@
-   if (var)
-     result = g_strdup (var);
- 
-+  // check NIX_PROFILES paths.
-+  const gchar *nixProfilesEnv = g_getenv ("NIX_PROFILES");
-+  gchar *cachePath;
-+  guint i;
-+
-+  if(nixProfilesEnv && !result){
-+    gchar **paths = g_strsplit(nixProfilesEnv, " ", -1);
-+    for (i = 0; paths[i] != NULL; i++){
-+      cachePath = g_build_filename(paths[i], "etc", "gtk-2.0", "immodules.cache", NULL);
-+      if( g_file_test( cachePath, G_FILE_TEST_EXISTS) ){
-+        if(result) g_free(result);
-+        result = g_strdup(cachePath);
-+      }
-+      g_free(cachePath);
-+    }
-+    g_strfreev(paths);
-+  }
-+
-   if (!result)
-     {
-
diff --git a/pkgs/development/libraries/gtk/patches/3.0-Xft-setting-fallback-compute-DPI-properly.patch b/pkgs/development/libraries/gtk/patches/3.0-Xft-setting-fallback-compute-DPI-properly.patch
deleted file mode 100644
index 247dd3ea8456..000000000000
--- a/pkgs/development/libraries/gtk/patches/3.0-Xft-setting-fallback-compute-DPI-properly.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From 269f2d80ea41cde17612600841fbdc32e99010f5 Mon Sep 17 00:00:00 2001
-From: Giuseppe Bilotta <giuseppe.bilotta@gmail.com>
-Date: Tue, 24 Jan 2017 12:30:08 +0100
-Subject: [PATCH] Xft setting fallback: compute DPI properly
-
-This is a partial revert of bdf0820c501437a2150d8ff0d5340246e713f73f. If
-the Xft DPI settings are not explicitly set, use the values provided by
-the X server rather than hard-coding the fallback value of 96.
-
-While an auto-configured Xorg already reports 96, this value can be
-overriden by the user, and we should respect the user choice in this
-case. There is no need to require them to set the same value in
-different places (the Xorg DPI settings and Xft.dpi).
----
- gdk/x11/gdkxftdefaults.c | 3 ++-
- 1 file changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/gdk/x11/gdkxftdefaults.c b/gdk/x11/gdkxftdefaults.c
-index fa1cfde2ec..c462b78c4b 100644
---- a/gdk/x11/gdkxftdefaults.c
-+++ b/gdk/x11/gdkxftdefaults.c
-@@ -174,7 +174,8 @@ init_xft_settings (GdkScreen *screen)
-     x11_screen->xft_rgba = FC_RGBA_UNKNOWN;
- 
-   if (!get_double_default (xdisplay, "dpi", &dpi_double))
--    dpi_double = 96.0;
-+    dpi_double = (DisplayHeight(xdisplay, x11_screen->screen_num)*25.4)/
-+		    DisplayHeightMM(xdisplay, x11_screen->screen_num);
- 
-   x11_screen->xft_dpi = (int)(0.5 + PANGO_SCALE * dpi_double);
- }
--- 
-2.11.0.616.gd72966cf44.dirty
-
diff --git a/pkgs/development/libraries/gtk/patches/3.0-darwin-x11.patch b/pkgs/development/libraries/gtk/patches/3.0-darwin-x11.patch
deleted file mode 100644
index 86631634b5bd..000000000000
--- a/pkgs/development/libraries/gtk/patches/3.0-darwin-x11.patch
+++ /dev/null
@@ -1,28 +0,0 @@
---- a/gdk/x11/gdkapplaunchcontext-x11.c
-+++ b/gdk/x11/gdkapplaunchcontext-x11.c
-@@ -27,7 +27,9 @@
- #include "gdkprivate-x11.h"
- 
- #include <glib.h>
-+#if defined(HAVE_GIO_UNIX) && !defined(__APPLE__)
- #include <gio/gdesktopappinfo.h>
-+#endif
- 
- #include <string.h>
- #include <unistd.h>
-@@ -352,10 +354,15 @@
-   else
-     workspace_str = NULL;
- 
-+#if defined(HAVE_GIO_UNIX) && !defined(__APPLE__)
-   if (G_IS_DESKTOP_APP_INFO (info))
-     application_id = g_desktop_app_info_get_filename (G_DESKTOP_APP_INFO (info));
-   else
-     application_id = NULL;
-+#else
-+  application_id = NULL;
-+#warning Please add support for creating AppInfo from id for your OS
-+#endif
- 
-   startup_id = g_strdup_printf ("%s-%lu-%s-%s-%d_TIME%lu",
-                                 g_get_prgname (),
diff --git a/pkgs/development/libraries/gtk/patches/3.0-immodules.cache.patch b/pkgs/development/libraries/gtk/patches/3.0-immodules.cache.patch
deleted file mode 100644
index bbe5f28dbd3e..000000000000
--- a/pkgs/development/libraries/gtk/patches/3.0-immodules.cache.patch
+++ /dev/null
@@ -1,27 +0,0 @@
---- a/gtk/deprecated/gtkrc.c	2016-04-02 18:43:08.401663112 +0900
-+++ b/gtk/deprecated/gtkrc.c	2016-04-02 18:29:19.927608592 +0900
-@@ -774,5 +774,23 @@
-   if (var)
-     result = g_strdup (var);
- 
-+  // check NIX_PROFILES paths.
-+  const gchar *nixProfilesEnv = g_getenv ("NIX_PROFILES");
-+  gchar *cachePath;
-+  guint i;
-+
-+  if(nixProfilesEnv && !result){
-+    gchar **paths = g_strsplit(nixProfilesEnv, " ", -1);
-+    for (i = 0; paths[i] != NULL; i++){
-+      cachePath = g_build_filename(paths[i], "etc", "gtk-3.0", "immodules.cache", NULL);
-+      if( g_file_test( cachePath, G_FILE_TEST_EXISTS) ){
-+        if(result) g_free(result);
-+        result = g_strdup(cachePath);
-+      }
-+      g_free(cachePath);
-+    }
-+    g_strfreev(paths);
-+  }
-+
-   if (!result)
-     {
- 
diff --git a/pkgs/development/libraries/gtk/patches/3.0-mr5531-backport.patch b/pkgs/development/libraries/gtk/patches/3.0-mr5531-backport.patch
deleted file mode 100644
index afbfb1f95eb6..000000000000
--- a/pkgs/development/libraries/gtk/patches/3.0-mr5531-backport.patch
+++ /dev/null
@@ -1,93 +0,0 @@
-From f1fb82c739aebc6b37090f8ebf74d856129116d3 Mon Sep 17 00:00:00 2001
-From: Matteo Pacini <m+github@matteopacini.me>
-Date: Tue, 14 Oct 2025 22:03:27 +0100
-Subject: [PATCH] Backport MR 5531: Fix sincos detection with clang
-
-Add proper headers and -D_GNU_SOURCE to function checks to ensure
-functions like sincos are properly detected, especially with clang.
-
-Also fix gtkgears.c to avoid issues when sincos is in headers but
-not detected by the build system.
-
-Backport of https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5531
-adapted for GTK 3.24.49.
----
- meson.build      | 10 +++++++++-
- tests/gtkgears.c | 22 ++++++++++++----------
- 2 files changed, 21 insertions(+), 11 deletions(-)
-
-diff --git a/meson.build b/meson.build
-index 08337ec..92d7781 100644
---- a/meson.build
-+++ b/meson.build
-@@ -255,7 +255,15 @@ check_functions = [
- ]
- 
- foreach func : check_functions
--  if cc.has_function(func, dependencies: libm)
-+  if cc.has_function(func,
-+                     args: '-D_GNU_SOURCE',
-+                     prefix:
-+                       '#include <stdlib.h>\n' +
-+                       '#include <unistd.h>\n' +
-+                       '#include <sys/mman.h>\n' +
-+                       '#include <fcntl.h>\n' +
-+                       '#include <math.h>',
-+                     dependencies: libm)
-     cdata.set('HAVE_' + func.underscorify().to_upper(), 1)
-   endif
- endforeach
-diff --git a/tests/gtkgears.c b/tests/gtkgears.c
-index 062b611..ba7e196 100644
---- a/tests/gtkgears.c
-+++ b/tests/gtkgears.c
-@@ -48,14 +48,16 @@
- #define VERTICES_PER_TOOTH 34
- #define GEAR_VERTEX_STRIDE 6
- 
--#ifndef HAVE_SINCOS
--static void
--sincos (double x, double *_sin, double *_cos)
-+static inline void
-+_sincos (double x, double *_sin, double *_cos)
- {
-+#ifdef HAVE_SINCOS
-+  sincos (x, _sin, _cos);
-+#else
-   *_sin = sin (x);
-   *_cos = cos (x);
--}
- #endif
-+}
- 
- /**
-  * Struct describing the vertices in triangle strip
-@@ -306,11 +308,11 @@ create_gear (GLfloat inner_radius,
-     struct point p[7];
- 
-     /* Calculate needed sin/cos for varius angles */
--    sincos(i * 2.0 * G_PI / teeth + da * 0, &s[0], &c[0]);
--    sincos(i * 2.0 * M_PI / teeth + da * 1, &s[1], &c[1]);
--    sincos(i * 2.0 * M_PI / teeth + da * 2, &s[2], &c[2]);
--    sincos(i * 2.0 * M_PI / teeth + da * 3, &s[3], &c[3]);
--    sincos(i * 2.0 * M_PI / teeth + da * 4, &s[4], &c[4]);
-+    _sincos(i * 2.0 * G_PI / teeth + da * 0, &s[0], &c[0]);
-+    _sincos(i * 2.0 * M_PI / teeth + da * 1, &s[1], &c[1]);
-+    _sincos(i * 2.0 * M_PI / teeth + da * 2, &s[2], &c[2]);
-+    _sincos(i * 2.0 * M_PI / teeth + da * 3, &s[3], &c[3]);
-+    _sincos(i * 2.0 * M_PI / teeth + da * 4, &s[4], &c[4]);
- 
-     GEAR_POINT(p[0], r2, 1);
-     GEAR_POINT(p[1], r2, 2);
-@@ -519,7 +521,7 @@ void perspective(GLfloat *m, GLfloat fovy, GLfloat aspect, GLfloat zNear, GLfloa
-    identity(tmp);
- 
-    deltaZ = zFar - zNear;
--   sincos(radians, &sine, &cosine);
-+   _sincos(radians, &sine, &cosine);
- 
-    if ((deltaZ == 0) || (sine == 0) || (aspect == 0))
-       return;
--- 
-2.50.1 (Apple Git-155)
-
diff --git a/pkgs/development/libraries/gtk/patches/gtk2-theme-paths.patch b/pkgs/development/libraries/gtk/patches/gtk2-theme-paths.patch
deleted file mode 100644
index edd69b078076..000000000000
--- a/pkgs/development/libraries/gtk/patches/gtk2-theme-paths.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-Subject: [PATCHv2] gtk: Patch GTK+ to look for themes in profiles.
-To: guix-devel@gnu.org
-Date: Sun, 13 Mar 2016 15:17:37 +1100
-Url: https://lists.gnu.org/archive/html/guix-devel/2016-03/msg00492.html
-
-diff -Naur gtk+-2.24.28.new/gtk/gtkrc.c gtk+-2.24.28/gtk/gtkrc.c
---- gtk+-2.24.28.new/gtk/gtkrc.c	2016-03-13 10:31:14.413644362 +1100
-+++ gtk+-2.24.28/gtk/gtkrc.c	2016-03-13 12:51:34.723398423 +1100
-@@ -808,6 +808,8 @@
-   gchar *path = NULL;
-   const gchar *home_dir;
-   gchar *subpath;
-+  const gchar * const *xdg_data_dirs;
-+  gint i;
- 
-   if (type)
-     subpath = g_strconcat ("gtk-2.0-", type,
-@@ -830,6 +832,22 @@
-     }
- 
-   if (!path)
-+    {
-+      xdg_data_dirs = g_get_system_data_dirs ();
-+      for (i = 0; xdg_data_dirs[i]; i++)
-+        {
-+          path = g_build_filename (xdg_data_dirs[i], "themes", name, subpath, NULL);
-+          if (g_file_test (path, G_FILE_TEST_EXISTS))
-+            break;
-+          else
-+            {
-+              g_free (path);
-+              path = NULL;
-+            }
-+        }
-+    }
-+
-+  if (!path)
-     {
-       gchar *theme_dir = gtk_rc_get_theme_dir ();
-       path = g_build_filename (theme_dir, name, subpath, NULL);
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 76546fd788fa..67d586801fac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6983,8 +6983,6 @@ with pkgs;
 
   pangomm_2_42 = callPackage ../development/libraries/pangomm/2.42.nix { };
 
-  gtk2 = callPackage ../development/libraries/gtk/2.x.nix { };
-
   gtk2-x11 = gtk2.override {
     cairo = cairo.override { x11Support = true; };
     pango = pango.override {
@@ -6994,10 +6992,6 @@ with pkgs;
     gdktarget = "x11";
   };
 
-  gtk3 = callPackage ../development/libraries/gtk/3.x.nix { };
-
-  gtk4 = callPackage ../development/libraries/gtk/4.x.nix { };
-
   # On darwin gtk uses cocoa by default instead of x11.
   gtk3-x11 = gtk3.override {
     cairo = cairo.override { x11Support = true; };
