From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] focustimer: rename gnome-pomodoro to focustimer
Date: Sun, 17 May 2026 13:49:13 +0000
Message-ID: <521258.patch.ada8e2e28039@nixpkgs.nixlore.dev>
In-Reply-To: <521258@nixpkgs.nixlore.dev>
References: <521258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521258/commits/ada8e2e280392c8609d6b1dc250fc0e7e956cfae
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fo/focustimer/fix-schema-path.patch       |  24 ++++
 pkgs/by-name/fo/focustimer/package.nix        | 103 ++++++++++++++++++
 .../gn/gnome-pomodoro/fix-schema-path.patch   |  24 ----
 pkgs/by-name/gn/gnome-pomodoro/package.nix    |  96 ----------------
 pkgs/top-level/aliases.nix                    |   1 +
 5 files changed, 128 insertions(+), 120 deletions(-)
 create mode 100644 pkgs/by-name/fo/focustimer/fix-schema-path.patch
 create mode 100644 pkgs/by-name/fo/focustimer/package.nix
 delete mode 100644 pkgs/by-name/gn/gnome-pomodoro/fix-schema-path.patch
 delete mode 100644 pkgs/by-name/gn/gnome-pomodoro/package.nix

diff --git a/pkgs/by-name/fo/focustimer/fix-schema-path.patch b/pkgs/by-name/fo/focustimer/fix-schema-path.patch
new file mode 100644
index 000000000000..3d6b8439f2ff
--- /dev/null
+++ b/pkgs/by-name/fo/focustimer/fix-schema-path.patch
@@ -0,0 +1,24 @@
+diff --git a/data/meson.build b/data/meson.build
+--- a/data/meson.build
++++ b/data/meson.build
+@@ -96,7 +96,7 @@
+ 
+ # Run required post-install steps
+ gnome.post_install(
+-  glib_compile_schemas: true,
++  glib_compile_schemas: false,
+   gtk_update_icon_cache: true,
+   update_desktop_database: true,
+ )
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
diff --git a/pkgs/by-name/fo/focustimer/package.nix b/pkgs/by-name/fo/focustimer/package.nix
new file mode 100644
index 000000000000..4dc3c812314c
--- /dev/null
+++ b/pkgs/by-name/fo/focustimer/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  replaceVars,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  gst_all_1,
+  vala,
+  gtk4,
+  libadwaita,
+  graphene,
+  pango,
+  gom,
+  sqlite,
+  libxml2,
+  glib,
+  gobject-introspection,
+  json-glib,
+  libpeas2,
+  gsettings-desktop-schemas,
+  gettext,
+}:
+stdenv.mkDerivation rec {
+  pname = "focustimer";
+  version = "1.1.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "focustimerhq";
+    repo = "FocusTimer";
+    tag = version;
+    hash = "sha256-ZtHyOsxRDEGwnfwyNGlIVebDayvIobePTOOs3xyw/VM=";
+  };
+
+  patches = [
+    # Our glib setup hooks moves GSettings schemas to a subdirectory to prevent conflicts.
+    # We need to patch the build script so that the extension can find them.
+    (replaceVars ./fix-schema-path.patch {
+      inherit pname version;
+    })
+  ];
+
+  # Manually compile schemas for package since meson option
+  # gnome.post_install(glib_compile_schemas) used by package tries to compile in
+  # the wrong dir.
+  preFixup = ''
+    glib-compile-schemas ${glib.makeSchemaPath "$out" "${pname}-${version}"}
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    gettext
+    gobject-introspection
+    libxml2
+    pkg-config
+    vala
+    wrapGAppsHook4
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    glib
+    gom
+    gsettings-desktop-schemas
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gstreamer
+    gtk4
+    libadwaita
+    graphene
+    pango
+    json-glib
+    libpeas2
+    sqlite
+  ];
+
+  postInstall = ''
+    ln -s $out/bin/focus-timer $out/bin/gnome-pomodoro
+  '';
+
+  meta = {
+    homepage = "https://gnomepomodoro.org/";
+    description = "Time management utility for GNOME based on the pomodoro technique";
+    mainProgram = "focus-timer";
+    longDescription = ''
+      This GNOME utility helps to manage time according to Pomodoro Technique.
+      It intends to improve productivity and focus by taking short breaks.
+    '';
+    maintainers = with lib.maintainers; [
+      aleksana
+      herschenglime
+    ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/gn/gnome-pomodoro/fix-schema-path.patch b/pkgs/by-name/gn/gnome-pomodoro/fix-schema-path.patch
deleted file mode 100644
index 3d6b8439f2ff..000000000000
--- a/pkgs/by-name/gn/gnome-pomodoro/fix-schema-path.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/data/meson.build b/data/meson.build
---- a/data/meson.build
-+++ b/data/meson.build
-@@ -96,7 +96,7 @@
- 
- # Run required post-install steps
- gnome.post_install(
--  glib_compile_schemas: true,
-+  glib_compile_schemas: false,
-   gtk_update_icon_cache: true,
-   update_desktop_database: true,
- )
-diff --git a/meson.build b/meson.build
---- a/meson.build
-+++ b/meson.build
-@@ -121,7 +121,7 @@
- package_donate_url = 'https://liberapay.com/kamilprusko'
- package_datadir = get_option('prefix') / get_option('datadir') / meson.project_name()
- package_localedir = get_option('prefix') / get_option('datadir') / 'locale'
--gschema_dir = get_option('prefix') / get_option('datadir') / 'glib-2.0' / 'schemas'
-+gschema_dir = get_option('prefix') / get_option('datadir') / 'gsettings-schemas' / '@pname@-@version@' / 'glib-2.0' / 'schemas'
- gettext_package = package_name
- 
- # Change app id for development builds
diff --git a/pkgs/by-name/gn/gnome-pomodoro/package.nix b/pkgs/by-name/gn/gnome-pomodoro/package.nix
deleted file mode 100644
index 84995cf40519..000000000000
--- a/pkgs/by-name/gn/gnome-pomodoro/package.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  replaceVars,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook4,
-  desktop-file-utils,
-  gst_all_1,
-  vala,
-  gtk4,
-  libadwaita,
-  graphene,
-  pango,
-  gom,
-  sqlite,
-  libxml2,
-  glib,
-  gobject-introspection,
-  json-glib,
-  libpeas2,
-  gsettings-desktop-schemas,
-  gettext,
-}:
-stdenv.mkDerivation rec {
-  pname = "gnome-pomodoro";
-  version = "1.1.1";
-
-  src = fetchFromGitHub {
-    owner = "focustimerhq";
-    repo = "FocusTimer";
-    rev = version;
-    hash = "sha256-ZtHyOsxRDEGwnfwyNGlIVebDayvIobePTOOs3xyw/VM=";
-  };
-
-  patches = [
-    # Our glib setup hooks moves GSettings schemas to a subdirectory to prevent conflicts.
-    # We need to patch the build script so that the extension can find them.
-    (replaceVars ./fix-schema-path.patch {
-      inherit pname version;
-    })
-  ];
-
-  # Manually compile schemas for package since meson option
-  # gnome.post_install(glib_compile_schemas) used by package tries to compile in
-  # the wrong dir.
-  preFixup = ''
-    glib-compile-schemas ${glib.makeSchemaPath "$out" "${pname}-${version}"}
-  '';
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    gettext
-    gobject-introspection
-    libxml2
-    pkg-config
-    vala
-    wrapGAppsHook4
-    desktop-file-utils
-  ];
-
-  buildInputs = [
-    glib
-    gom
-    gsettings-desktop-schemas
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gstreamer
-    gtk4
-    libadwaita
-    graphene
-    pango
-    json-glib
-    libpeas2
-    sqlite
-  ];
-
-  meta = {
-    homepage = "https://gnomepomodoro.org/";
-    description = "Time management utility for GNOME based on the pomodoro technique";
-    mainProgram = "focus-timer";
-    longDescription = ''
-      This GNOME utility helps to manage time according to Pomodoro Technique.
-      It intends to improve productivity and focus by taking short breaks.
-    '';
-    maintainers = with lib.maintainers; [
-      aleksana
-      herschenglime
-    ];
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 15503d265304..44cc5c69821f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1155,6 +1155,7 @@ mapAliases {
   gnome-nettool = throw "'gnome-nettool' has been removed as it was archived upstream"; # Added 2026-08-11
   gnome-passwordsafe = throw "'gnome-passwordsafe' has been renamed to/replaced by 'gnome-secrets'"; # Converted to throw 2025-10-27
   gnome-photos = throw "'gnome-photos' has been removed as it was archived upstream and image editing was broken. Consider using 'loupe' or 'shotwell' instead."; # Added 2026-08-27
+  gnome-pomodoro = focustimer; # Added 2026-05-24
   gnome-recipes = throw "'gnome-recipes' has been removed due to lack of upstream maintenance and dependency on insecure libraries"; # Added 2025-09-06
   gnome-resources = throw "'gnome-resources' has been renamed to/replaced by 'resources'"; # Converted to throw 2025-10-27
   gnome-settings-daemon46 = throw "'gnome-settings-daemon46' has been removed, no longer used by Pantheon"; # Added 2026-01-24
