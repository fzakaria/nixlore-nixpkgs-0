From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnome-pomodoro: 0.28.1 -> 1.1.1
Date: Sun, 17 May 2026 13:49:12 +0000
Message-ID: <521258.patch.8bf6d26673e4@nixpkgs.nixlore.dev>
In-Reply-To: <521258@nixpkgs.nixlore.dev>
References: <521258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521258/commits/8bf6d26673e45abbc96492ff9a5e9424a57234a0
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gn/gnome-pomodoro/fix-schema-path.patch   | 33 ++++++++++---------
 pkgs/by-name/gn/gnome-pomodoro/package.nix    | 26 ++++++++-------
 2 files changed, 32 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-pomodoro/fix-schema-path.patch b/pkgs/by-name/gn/gnome-pomodoro/fix-schema-path.patch
index b7e6dfaa327b..3d6b8439f2ff 100644
--- a/pkgs/by-name/gn/gnome-pomodoro/fix-schema-path.patch
+++ b/pkgs/by-name/gn/gnome-pomodoro/fix-schema-path.patch
@@ -1,23 +1,24 @@
-diff --git a/meson.build b/meson.build
-index 09857a1..a07d27c 100644
---- a/meson.build
-+++ b/meson.build
-@@ -40,7 +40,8 @@ add_project_arguments(
- )
- 
- # We are going to use these variables later on for the plugins
--gschema_dir = get_option('prefix') / get_option('datadir') / 'glib-2.0' / 'schemas'
-+nix_package_name = '@pname@' + '-' + '@version@'
-+gschema_dir = get_option('prefix') / get_option('datadir') / 'gsettings-schemas' / nix_package_name / 'glib-2.0' / 'schemas'
- plugin_libdir = get_option('prefix') / get_option('libdir') / meson.project_name() / 'plugins'
- extension_dir = get_option('prefix') / get_option('datadir') / 'gnome-shell' / 'extensions' / 'pomodoro@arun.codito.in'
- 
-@@ -134,7 +135,7 @@
- subdir('tests')
+diff --git a/data/meson.build b/data/meson.build
+--- a/data/meson.build
++++ b/data/meson.build
+@@ -96,7 +96,7 @@
  
+ # Run required post-install steps
  gnome.post_install(
 -  glib_compile_schemas: true,
 +  glib_compile_schemas: false,
    gtk_update_icon_cache: true,
    update_desktop_database: true,
  )
+diff --git a/meson.build b/meson.build
+--- a/meson.build
++++ b/meson.build
+@@ -121,7 +121,7 @@
+ package_donate_url = 'https://liberapay.com/kamilprusko'
+ package_datadir = get_option('prefix') / get_option('datadir') / meson.project_name()
+ package_localedir = get_option('prefix') / get_option('datadir') / 'locale'
+-gschema_dir = get_option('prefix') / get_option('datadir') / 'glib-2.0' / 'schemas'
++gschema_dir = get_option('prefix') / get_option('datadir') / 'gsettings-schemas' / '@pname@-@version@' / 'glib-2.0' / 'schemas'
+ gettext_package = package_name
+ 
+ # Change app id for development builds
diff --git a/pkgs/by-name/gn/gnome-pomodoro/package.nix b/pkgs/by-name/gn/gnome-pomodoro/package.nix
index 9ecc2e4d1e63..84995cf40519 100644
--- a/pkgs/by-name/gn/gnome-pomodoro/package.nix
+++ b/pkgs/by-name/gn/gnome-pomodoro/package.nix
@@ -6,31 +6,33 @@
   meson,
   ninja,
   pkg-config,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   desktop-file-utils,
-  libcanberra,
   gst_all_1,
   vala,
-  gtk3,
+  gtk4,
+  libadwaita,
+  graphene,
+  pango,
   gom,
   sqlite,
   libxml2,
   glib,
   gobject-introspection,
   json-glib,
-  libpeas,
+  libpeas2,
   gsettings-desktop-schemas,
   gettext,
 }:
 stdenv.mkDerivation rec {
   pname = "gnome-pomodoro";
-  version = "0.28.1";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "focustimerhq";
     repo = "FocusTimer";
     rev = version;
-    hash = "sha256-1G0Sv6uR4rE+/TZqEM57mCdBaXoJNpC0cznY4pnPEa4=";
+    hash = "sha256-ZtHyOsxRDEGwnfwyNGlIVebDayvIobePTOOs3xyw/VM=";
   };
 
   patches = [
@@ -56,7 +58,7 @@ stdenv.mkDerivation rec {
     libxml2
     pkg-config
     vala
-    wrapGAppsHook3
+    wrapGAppsHook4
     desktop-file-utils
   ];
 
@@ -67,17 +69,19 @@ stdenv.mkDerivation rec {
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
     gst_all_1.gstreamer
-    gtk3
+    gtk4
+    libadwaita
+    graphene
+    pango
     json-glib
-    libcanberra
-    libpeas
+    libpeas2
     sqlite
   ];
 
   meta = {
     homepage = "https://gnomepomodoro.org/";
     description = "Time management utility for GNOME based on the pomodoro technique";
-    mainProgram = "gnome-pomodoro";
+    mainProgram = "focus-timer";
     longDescription = ''
       This GNOME utility helps to manage time according to Pomodoro Technique.
       It intends to improve productivity and focus by taking short breaks.
