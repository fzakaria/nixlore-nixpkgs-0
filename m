From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lxappearance{,-gtk2}: move from lxde.lxappearance{,-gtk2}
Date: Sat, 30 Aug 2025 22:36:04 +0000
Message-ID: <438741.patch.4cb0b20affdc@nixpkgs.nixlore.dev>
In-Reply-To: <438741@nixpkgs.nixlore.dev>
References: <438741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438741/commits/4cb0b20affdcad4f2016521539ada5d5ec545904
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ppearance-0.6.3-xdg.system.data.dirs.patch | 27 +++++++++
 pkgs/by-name/lx/lxappearance/package.nix      | 60 +++++++++++++++++++
 .../lxde/core/lxappearance/default.nix        | 60 -------------------
 ...ppearance-0.6.3-xdg.system.data.dirs.patch | 27 ---------
 pkgs/desktops/lxde/default.nix                |  7 +--
 pkgs/top-level/all-packages.nix               | 10 ++--
 6 files changed, 94 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/by-name/lx/lxappearance/lxappearance-0.6.3-xdg.system.data.dirs.patch
 create mode 100644 pkgs/by-name/lx/lxappearance/package.nix
 delete mode 100644 pkgs/desktops/lxde/core/lxappearance/default.nix
 delete mode 100644 pkgs/desktops/lxde/core/lxappearance/lxappearance-0.6.3-xdg.system.data.dirs.patch

diff --git a/pkgs/by-name/lx/lxappearance/lxappearance-0.6.3-xdg.system.data.dirs.patch b/pkgs/by-name/lx/lxappearance/lxappearance-0.6.3-xdg.system.data.dirs.patch
new file mode 100644
index 000000000000..a63882aa2a7a
--- /dev/null
+++ b/pkgs/by-name/lx/lxappearance/lxappearance-0.6.3-xdg.system.data.dirs.patch
@@ -0,0 +1,27 @@
+--- lxappearance-0.6.3/src/widget-theme.c.orig	2016-02-20 20:48:38.000000000 -0200
++++ lxappearance-0.6.3/src/widget-theme.c	2017-06-09 17:37:53.369555085 -0300
+@@ -66,6 +66,7 @@
+ static void load_themes()
+ {
+     char* dir;
++    const gchar * const * dirs;
+     GSList* themes = NULL, *l;
+     GtkTreeIter sel_it = {0};
+     GtkTreeSelection* tree_sel;
+@@ -85,6 +86,16 @@
+     themes = load_themes_in_dir(dir, themes);
+     g_free(dir);
+ 
++    /* load from sharedata theme dirs */
++    dirs = g_get_system_data_dirs();
++    while (*dirs != NULL)
++    {
++        dir = g_build_filename(*dirs, "themes", NULL);
++        themes = load_themes_in_dir(dir, themes);
++        g_free(dir);
++        dirs++;
++    }
++
+     themes = g_slist_sort(themes, (GCompareFunc)strcmp);
+     for(l = themes; l; l=l->next)
+     {
diff --git a/pkgs/by-name/lx/lxappearance/package.nix b/pkgs/by-name/lx/lxappearance/package.nix
new file mode 100644
index 000000000000..4897e6613d8a
--- /dev/null
+++ b/pkgs/by-name/lx/lxappearance/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  intltool,
+  pkg-config,
+  libX11,
+  gtk2,
+  gtk3,
+  libxslt,
+  docbook_xsl,
+  wrapGAppsHook3,
+  withGtk3 ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lxappearance";
+  version = "0.6.4";
+
+  src = fetchFromGitHub {
+    owner = "lxde";
+    repo = "lxappearance";
+    tag = finalAttrs.version;
+    hash = "sha256-t5P3JYGZzhTaJ3s23r6yrAQoFcCV5uteHh67sWY1KrI=";
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+    wrapGAppsHook3
+    autoreconfHook
+    libxslt
+    docbook_xsl
+  ];
+
+  buildInputs = [
+    libX11
+    (if withGtk3 then gtk3 else gtk2)
+  ];
+
+  patches = [
+    ./lxappearance-0.6.3-xdg.system.data.dirs.patch
+  ];
+
+  env.XSLTPROC = lib.getExe' libxslt "xsltproc";
+
+  configureFlags = lib.optional withGtk3 "--enable-gtk3";
+
+  meta = {
+    description = "Lightweight program for configuring the theme and fonts of gtk applications";
+    mainProgram = "lxappearance";
+    homepage = "https://lxde.org/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ romildo ];
+  };
+})
diff --git a/pkgs/desktops/lxde/core/lxappearance/default.nix b/pkgs/desktops/lxde/core/lxappearance/default.nix
deleted file mode 100644
index 4897e6613d8a..000000000000
--- a/pkgs/desktops/lxde/core/lxappearance/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  intltool,
-  pkg-config,
-  libX11,
-  gtk2,
-  gtk3,
-  libxslt,
-  docbook_xsl,
-  wrapGAppsHook3,
-  withGtk3 ? true,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "lxappearance";
-  version = "0.6.4";
-
-  src = fetchFromGitHub {
-    owner = "lxde";
-    repo = "lxappearance";
-    tag = finalAttrs.version;
-    hash = "sha256-t5P3JYGZzhTaJ3s23r6yrAQoFcCV5uteHh67sWY1KrI=";
-  };
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-    wrapGAppsHook3
-    autoreconfHook
-    libxslt
-    docbook_xsl
-  ];
-
-  buildInputs = [
-    libX11
-    (if withGtk3 then gtk3 else gtk2)
-  ];
-
-  patches = [
-    ./lxappearance-0.6.3-xdg.system.data.dirs.patch
-  ];
-
-  env.XSLTPROC = lib.getExe' libxslt "xsltproc";
-
-  configureFlags = lib.optional withGtk3 "--enable-gtk3";
-
-  meta = {
-    description = "Lightweight program for configuring the theme and fonts of gtk applications";
-    mainProgram = "lxappearance";
-    homepage = "https://lxde.org/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ romildo ];
-  };
-})
diff --git a/pkgs/desktops/lxde/core/lxappearance/lxappearance-0.6.3-xdg.system.data.dirs.patch b/pkgs/desktops/lxde/core/lxappearance/lxappearance-0.6.3-xdg.system.data.dirs.patch
deleted file mode 100644
index a63882aa2a7a..000000000000
--- a/pkgs/desktops/lxde/core/lxappearance/lxappearance-0.6.3-xdg.system.data.dirs.patch
+++ /dev/null
@@ -1,27 +0,0 @@
---- lxappearance-0.6.3/src/widget-theme.c.orig	2016-02-20 20:48:38.000000000 -0200
-+++ lxappearance-0.6.3/src/widget-theme.c	2017-06-09 17:37:53.369555085 -0300
-@@ -66,6 +66,7 @@
- static void load_themes()
- {
-     char* dir;
-+    const gchar * const * dirs;
-     GSList* themes = NULL, *l;
-     GtkTreeIter sel_it = {0};
-     GtkTreeSelection* tree_sel;
-@@ -85,6 +86,16 @@
-     themes = load_themes_in_dir(dir, themes);
-     g_free(dir);
- 
-+    /* load from sharedata theme dirs */
-+    dirs = g_get_system_data_dirs();
-+    while (*dirs != NULL)
-+    {
-+        dir = g_build_filename(*dirs, "themes", NULL);
-+        themes = load_themes_in_dir(dir, themes);
-+        g_free(dir);
-+        dirs++;
-+    }
-+
-     themes = g_slist_sort(themes, (GCompareFunc)strcmp);
-     for(l = themes; l; l=l->next)
-     {
diff --git a/pkgs/desktops/lxde/default.nix b/pkgs/desktops/lxde/default.nix
index f6fdf02f3643..ae365d7d7d2c 100644
--- a/pkgs/desktops/lxde/default.nix
+++ b/pkgs/desktops/lxde/default.nix
@@ -9,12 +9,9 @@ lib.makeScope pkgs.newScope (
 
     inherit (pkgs) gtk2-x11;
 
-    lxappearance = callPackage ./core/lxappearance { };
+    lxappearance = throw "'lxappearance' has been moved to top-level."; # added 2025-08-31
 
-    lxappearance-gtk2 = callPackage ./core/lxappearance {
-      gtk2 = gtk2-x11;
-      withGtk3 = false;
-    };
+    lxappearance-gtk2 = throw "'lxappearance-gtk2' has been moved to top-level."; # added 2025-08-31
 
     lxmenu-data = throw "'lxmenu-data' has been moved to top-level."; # added 2025-08-31
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index afa7e0da07e6..be2f0d876c39 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14422,11 +14422,11 @@ with pkgs;
   ### DESKTOPS/LXDE
 
   lxde = recurseIntoAttrs (callPackage ../desktops/lxde { });
-  # Backwards compatibility aliases
-  inherit (lxde)
-    lxappearance
-    lxappearance-gtk2
-    ;
+
+  lxappearance-gtk2 = callPackage ../by-name/lx/lxappearance/package.nix {
+    gtk2 = gtk2-x11;
+    withGtk3 = false;
+  };
 
   lxqt = recurseIntoAttrs (
     import ../desktops/lxqt {
