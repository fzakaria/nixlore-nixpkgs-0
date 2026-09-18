From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] astal: drop
Date: Fri, 18 Sep 2026 15:46:32 +0000
Message-ID: <564635.patch.0185ed5a7eb9@nixpkgs.nixlore.dev>
In-Reply-To: <564635@nixpkgs.nixlore.dev>
References: <564635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564635/commits/0185ed5a7eb928074a545a5fce6c8767df354a1d
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/astal.section.md     | 43 ----------
 doc/nav.json                                  |  6 +-
 doc/redirects.json                            |  6 --
 doc/release-notes/rl-2611.section.md          |  2 +
 .../libraries/astal/buildAstalModule.nix      | 83 -------------------
 pkgs/development/libraries/astal/default.nix  | 27 ------
 .../libraries/astal/modules/apps.nix          |  9 --
 .../libraries/astal/modules/astal3.nix        | 16 ----
 .../libraries/astal/modules/astal4.nix        | 16 ----
 .../libraries/astal/modules/auth.nix          |  9 --
 .../libraries/astal/modules/battery.nix       |  9 --
 .../libraries/astal/modules/bluetooth.nix     |  5 --
 .../libraries/astal/modules/brightness.nix    | 13 ---
 .../libraries/astal/modules/cava.nix          | 13 ---
 .../libraries/astal/modules/gjs.nix           | 27 ------
 .../libraries/astal/modules/greet.nix         | 13 ---
 .../libraries/astal/modules/hyprland.nix      |  6 --
 .../libraries/astal/modules/io.nix            |  6 --
 .../libraries/astal/modules/mpris.nix         | 17 ----
 .../libraries/astal/modules/network.nix       |  6 --
 .../libraries/astal/modules/notifd.nix        | 15 ----
 .../libraries/astal/modules/powerprofiles.nix |  6 --
 .../libraries/astal/modules/quarrel.nix       |  5 --
 .../libraries/astal/modules/river.nix         | 21 -----
 .../libraries/astal/modules/tray.nix          | 13 ---
 .../libraries/astal/modules/wireplumber.nix   |  6 --
 .../libraries/astal/modules/wl.nix            |  6 --
 pkgs/development/libraries/astal/source.nix   | 36 --------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 30 files changed, 4 insertions(+), 439 deletions(-)
 delete mode 100644 doc/languages-frameworks/astal.section.md
 delete mode 100644 pkgs/development/libraries/astal/buildAstalModule.nix
 delete mode 100644 pkgs/development/libraries/astal/default.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/apps.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/astal3.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/astal4.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/auth.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/battery.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/bluetooth.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/brightness.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/cava.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/gjs.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/greet.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/hyprland.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/io.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/mpris.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/network.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/notifd.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/powerprofiles.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/quarrel.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/river.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/tray.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/wireplumber.nix
 delete mode 100644 pkgs/development/libraries/astal/modules/wl.nix
 delete mode 100644 pkgs/development/libraries/astal/source.nix

diff --git a/doc/languages-frameworks/astal.section.md b/doc/languages-frameworks/astal.section.md
deleted file mode 100644
index 6ad23b19ce8a..000000000000
--- a/doc/languages-frameworks/astal.section.md
+++ /dev/null
@@ -1,43 +0,0 @@
-# Astal {#astal}
-
-Astal is a collection of building blocks for creating custom desktop shells.
-
-## Bundling {#astal-bundling}
-
-Bundling an Astal application is done using the `ags` tool. You can use it like this:
-
-```nix
-ags.bundle {
-  pname = "hyprpanel";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    #...
-  };
-
-  # change your entry file (default is `app.ts`)
-  entry = "app.ts";
-
-  dependencies = [
-    # list here astal modules that your package depends on
-    # `astal3`, `astal4` and `astal.io` are automatically included
-    astal.apps
-    astal.battery
-    astal.bluetooth
-
-    # you can also list here other runtime dependencies
-    hypridle
-    hyprpicker
-    hyprsunset
-  ];
-
-  # GTK 4 support is opt-in
-  enableGtk4 = true;
-
-  meta = {
-    #...
-  };
-}
-```
-
-You can also pass all other arguments that are supported by `stdenv.mkDerivation`.
diff --git a/doc/nav.json b/doc/nav.json
index b5dcda1a62ea..e14321b88635 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -101,10 +101,6 @@
               "id": "android",
               "file": "languages-frameworks/android.section.md"
             },
-            {
-              "id": "astal",
-              "file": "languages-frameworks/astal.section.md"
-            },
             {
               "id": "beam",
               "file": "languages-frameworks/beam.section.md"
@@ -859,4 +855,4 @@
       "file": "contributing.md"
     }
   ]
-}
\ No newline at end of file
+}
diff --git a/doc/redirects.json b/doc/redirects.json
index 0bf223e00414..817904ebb262 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -3204,12 +3204,6 @@
   "using-predefined-android-package-compositions": [
     "index.html#using-predefined-android-package-compositions"
   ],
-  "astal": [
-    "index.html#astal"
-  ],
-  "astal-bundling": [
-    "index.html#astal-bundling"
-  ],
   "spawning-emulator-instances": [
     "index.html#spawning-emulator-instances"
   ],
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index d1dc0e785353..7032eae24d00 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -93,6 +93,8 @@
 
 - `praat` has been updated to `7.x.x`, which changes the location of the settings file, buttons file, and plug-ins to standardized locations for each platform. This is a breaking change for plug-in writers and users of the sendpraat subroutine.
 
+- `astal`, `ags` and `ags_1` have been dropped, as they were largely untested and the main and only consumer (`hyprpanel`) has been also dropped. Instead, use upstream flake.
+
 - `databricks-cli` has been updated from `0.290.2` to `1.x.x`, the first major release. OAuth tokens for interactive logins (`auth_type = databricks-cli`) are now stored in the OS-native secure store by default (Secret Service on Linux) instead of `~/.databricks/token-cache.json`; cached tokens from older versions are not migrated, so run `databricks auth login` once per profile after upgrading. To keep the previous file-backed storage, set `DATABRICKS_AUTH_STORAGE=plaintext` or add `auth_storage = plaintext` under `[__settings__]` in `~/.databrickscfg`. Additionally, the `vector_search_endpoints` DABs resource renamed `min_qps` to `target_qps` (and the `vector-search-endpoints` command renamed `--min-qps` to `--target-qps`). See the [upstream changelog](https://github.com/databricks/cli/blob/main/CHANGELOG.md) for details.
 
 - `mermaid-cli` has been updated to 12.0.0, which changes default diagram themes and layouts.
diff --git a/pkgs/development/libraries/astal/buildAstalModule.nix b/pkgs/development/libraries/astal/buildAstalModule.nix
deleted file mode 100644
index 8f69f476d8ad..000000000000
--- a/pkgs/development/libraries/astal/buildAstalModule.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  source, # this is ./source.nix
-
-  glib,
-  wrapGAppsHook3,
-  gobject-introspection,
-  meson,
-  pkg-config,
-  ninja,
-  vala,
-  wayland,
-  wayland-scanner,
-  python3,
-}:
-let
-  cleanArgs = lib.flip removeAttrs [
-    "name"
-    "sourceRoot"
-    "nativeBuildInputs"
-    "buildInputs"
-    "website-path"
-    "meta"
-  ];
-
-  buildAstalModule =
-    {
-      name,
-      sourceRoot ? "lib/${name}",
-      nativeBuildInputs ? [ ],
-      buildInputs ? [ ],
-      website-path ? name,
-      meta ? { },
-      ...
-    }@args:
-    stdenv.mkDerivation (
-      finalAttrs:
-      cleanArgs args
-      // {
-        pname = "astal-${name}";
-        inherit (source) version;
-
-        __structuredAttrs = true;
-        strictDeps = true;
-
-        src = source;
-
-        sourceRoot = "${finalAttrs.src.name}/${sourceRoot}";
-
-        nativeBuildInputs = nativeBuildInputs ++ [
-          wrapGAppsHook3
-          gobject-introspection
-          meson
-          pkg-config
-          ninja
-          vala
-          wayland
-          wayland-scanner
-          python3
-        ];
-
-        buildInputs = [ glib ] ++ buildInputs;
-
-        meta = {
-          homepage = "https://aylur.github.io/astal/guide/libraries/${website-path}";
-          license = lib.licenses.lgpl21;
-          platforms = [
-            "aarch64-linux"
-            "x86_64-linux"
-          ];
-        }
-        // meta;
-      }
-    );
-in
-
-args:
-# to support (finalAttrs: {...})
-if builtins.typeOf args == "function" then
-  buildAstalModule (lib.fix args)
-else
-  buildAstalModule args
diff --git a/pkgs/development/libraries/astal/default.nix b/pkgs/development/libraries/astal/default.nix
deleted file mode 100644
index 208c9b6f68ec..000000000000
--- a/pkgs/development/libraries/astal/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ wireplumber }:
-self: {
-  source = self.callPackage ./source.nix { };
-  buildAstalModule = self.callPackage ./buildAstalModule.nix { };
-
-  apps = self.callPackage ./modules/apps.nix { };
-  astal3 = self.callPackage ./modules/astal3.nix { };
-  astal4 = self.callPackage ./modules/astal4.nix { };
-  auth = self.callPackage ./modules/auth.nix { };
-  battery = self.callPackage ./modules/battery.nix { };
-  bluetooth = self.callPackage ./modules/bluetooth.nix { };
-  brightness = self.callPackage ./modules/brightness.nix { };
-  cava = self.callPackage ./modules/cava.nix { };
-  gjs = self.callPackage ./modules/gjs.nix { };
-  greet = self.callPackage ./modules/greet.nix { };
-  hyprland = self.callPackage ./modules/hyprland.nix { };
-  io = self.callPackage ./modules/io.nix { };
-  mpris = self.callPackage ./modules/mpris.nix { };
-  network = self.callPackage ./modules/network.nix { };
-  notifd = self.callPackage ./modules/notifd.nix { };
-  powerprofiles = self.callPackage ./modules/powerprofiles.nix { };
-  quarrel = self.callPackage ./modules/quarrel.nix { };
-  river = self.callPackage ./modules/river.nix { };
-  tray = self.callPackage ./modules/tray.nix { };
-  wireplumber = self.callPackage ./modules/wireplumber.nix { inherit wireplumber; };
-  wl = self.callPackage ./modules/wl.nix { };
-}
diff --git a/pkgs/development/libraries/astal/modules/apps.nix b/pkgs/development/libraries/astal/modules/apps.nix
deleted file mode 100644
index b6f45ff9a655..000000000000
--- a/pkgs/development/libraries/astal/modules/apps.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  buildAstalModule,
-  json-glib,
-}:
-buildAstalModule {
-  name = "apps";
-  buildInputs = [ json-glib ];
-  meta.description = "Astal module for application query";
-}
diff --git a/pkgs/development/libraries/astal/modules/astal3.nix b/pkgs/development/libraries/astal/modules/astal3.nix
deleted file mode 100644
index 85c6168885d5..000000000000
--- a/pkgs/development/libraries/astal/modules/astal3.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{
-  buildAstalModule,
-  gtk3,
-  gtk-layer-shell,
-  io,
-}:
-buildAstalModule {
-  name = "astal3";
-  sourceRoot = "lib/astal/gtk3";
-  buildInputs = [ io ];
-  propagatedBuildInputs = [
-    gtk3
-    gtk-layer-shell
-  ];
-  meta.description = "Astal module for GTK3 widgets";
-}
diff --git a/pkgs/development/libraries/astal/modules/astal4.nix b/pkgs/development/libraries/astal/modules/astal4.nix
deleted file mode 100644
index 7bdb7c67e5f2..000000000000
--- a/pkgs/development/libraries/astal/modules/astal4.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{
-  buildAstalModule,
-  gtk4,
-  gtk4-layer-shell,
-  io,
-}:
-buildAstalModule {
-  name = "astal4";
-  sourceRoot = "lib/astal/gtk4";
-  buildInputs = [
-    io
-    gtk4
-    gtk4-layer-shell
-  ];
-  meta.description = "Astal module for GTK4 widgets";
-}
diff --git a/pkgs/development/libraries/astal/modules/auth.nix b/pkgs/development/libraries/astal/modules/auth.nix
deleted file mode 100644
index 027cd3a198a7..000000000000
--- a/pkgs/development/libraries/astal/modules/auth.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  buildAstalModule,
-  pam,
-}:
-buildAstalModule {
-  name = "auth";
-  buildInputs = [ pam ];
-  meta.description = "Astal module for authentication using pam";
-}
diff --git a/pkgs/development/libraries/astal/modules/battery.nix b/pkgs/development/libraries/astal/modules/battery.nix
deleted file mode 100644
index e2fc3474a046..000000000000
--- a/pkgs/development/libraries/astal/modules/battery.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  buildAstalModule,
-  json-glib,
-}:
-buildAstalModule {
-  name = "battery";
-  buildInputs = [ json-glib ];
-  meta.description = "Astal module for upowerd devices (DBus proxy)";
-}
diff --git a/pkgs/development/libraries/astal/modules/bluetooth.nix b/pkgs/development/libraries/astal/modules/bluetooth.nix
deleted file mode 100644
index 64467f4a120c..000000000000
--- a/pkgs/development/libraries/astal/modules/bluetooth.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{ buildAstalModule }:
-buildAstalModule {
-  name = "bluetooth";
-  meta.description = "Astal module for bluez using DBus";
-}
diff --git a/pkgs/development/libraries/astal/modules/brightness.nix b/pkgs/development/libraries/astal/modules/brightness.nix
deleted file mode 100644
index 412d881b30c9..000000000000
--- a/pkgs/development/libraries/astal/modules/brightness.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{
-  buildAstalModule,
-  json-glib,
-  quarrel,
-}:
-buildAstalModule {
-  name = "brightness";
-  buildInputs = [
-    json-glib
-    quarrel
-  ];
-  meta.description = "Astal module for brightness devices";
-}
diff --git a/pkgs/development/libraries/astal/modules/cava.nix b/pkgs/development/libraries/astal/modules/cava.nix
deleted file mode 100644
index e4b55f6ad8f0..000000000000
--- a/pkgs/development/libraries/astal/modules/cava.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{
-  buildAstalModule,
-  libcava,
-  fftw,
-}:
-buildAstalModule {
-  name = "cava";
-  buildInputs = [
-    libcava
-    fftw
-  ];
-  meta.description = "Astal module for audio visualization using cava";
-}
diff --git a/pkgs/development/libraries/astal/modules/gjs.nix b/pkgs/development/libraries/astal/modules/gjs.nix
deleted file mode 100644
index 00e57c54417c..000000000000
--- a/pkgs/development/libraries/astal/modules/gjs.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  buildAstalModule,
-  astal3,
-  io,
-
-  meson,
-  ninja,
-  pkg-config,
-}:
-(buildAstalModule {
-  name = "gjs";
-  sourceRoot = "lang/gjs";
-  meta.description = "Astal module for GJS";
-}).overrideAttrs
-  {
-    # Remove all unused here inputs
-    nativeBuildInputs = [
-      meson
-      ninja
-      pkg-config
-    ];
-    buildInputs = [
-      astal3
-      io
-    ];
-    propagatedBuildInputs = [ ];
-  }
diff --git a/pkgs/development/libraries/astal/modules/greet.nix b/pkgs/development/libraries/astal/modules/greet.nix
deleted file mode 100644
index f01ef1c3968d..000000000000
--- a/pkgs/development/libraries/astal/modules/greet.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{
-  buildAstalModule,
-  json-glib,
-  quarrel,
-}:
-buildAstalModule {
-  name = "greet";
-  buildInputs = [
-    json-glib
-    quarrel
-  ];
-  meta.description = "Astal module for greetd using IPC";
-}
diff --git a/pkgs/development/libraries/astal/modules/hyprland.nix b/pkgs/development/libraries/astal/modules/hyprland.nix
deleted file mode 100644
index a5c5038342f7..000000000000
--- a/pkgs/development/libraries/astal/modules/hyprland.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ buildAstalModule, json-glib }:
-buildAstalModule {
-  name = "hyprland";
-  buildInputs = [ json-glib ];
-  meta.description = "Astal module for Hyprland using IPC";
-}
diff --git a/pkgs/development/libraries/astal/modules/io.nix b/pkgs/development/libraries/astal/modules/io.nix
deleted file mode 100644
index f60188d29454..000000000000
--- a/pkgs/development/libraries/astal/modules/io.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ buildAstalModule }:
-buildAstalModule {
-  name = "io";
-  sourceRoot = "lib/astal/io";
-  meta.description = "Astal core library";
-}
diff --git a/pkgs/development/libraries/astal/modules/mpris.nix b/pkgs/development/libraries/astal/modules/mpris.nix
deleted file mode 100644
index db93f55052a9..000000000000
--- a/pkgs/development/libraries/astal/modules/mpris.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{
-  buildAstalModule,
-  gvfs,
-  json-glib,
-  libsoup_3,
-  quarrel,
-}:
-buildAstalModule {
-  name = "mpris";
-  buildInputs = [
-    gvfs
-    json-glib
-    libsoup_3
-    quarrel
-  ];
-  meta.description = "Astal module for mpris players";
-}
diff --git a/pkgs/development/libraries/astal/modules/network.nix b/pkgs/development/libraries/astal/modules/network.nix
deleted file mode 100644
index efd84459c9f8..000000000000
--- a/pkgs/development/libraries/astal/modules/network.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ buildAstalModule, networkmanager }:
-buildAstalModule {
-  name = "network";
-  buildInputs = [ networkmanager ];
-  meta.description = "Astal module for NetworkManager";
-}
diff --git a/pkgs/development/libraries/astal/modules/notifd.nix b/pkgs/development/libraries/astal/modules/notifd.nix
deleted file mode 100644
index d64ecd38b1d6..000000000000
--- a/pkgs/development/libraries/astal/modules/notifd.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{
-  buildAstalModule,
-  json-glib,
-  gdk-pixbuf,
-  quarrel,
-}:
-buildAstalModule {
-  name = "notifd";
-  buildInputs = [
-    json-glib
-    gdk-pixbuf
-    quarrel
-  ];
-  meta.description = "Astal module for notification daemon";
-}
diff --git a/pkgs/development/libraries/astal/modules/powerprofiles.nix b/pkgs/development/libraries/astal/modules/powerprofiles.nix
deleted file mode 100644
index 6eee36c2b6cf..000000000000
--- a/pkgs/development/libraries/astal/modules/powerprofiles.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ buildAstalModule, json-glib }:
-buildAstalModule {
-  name = "powerprofiles";
-  buildInputs = [ json-glib ];
-  meta.description = "Astal module for upowerd profiles using DBus";
-}
diff --git a/pkgs/development/libraries/astal/modules/quarrel.nix b/pkgs/development/libraries/astal/modules/quarrel.nix
deleted file mode 100644
index ee96c6de22fb..000000000000
--- a/pkgs/development/libraries/astal/modules/quarrel.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{ buildAstalModule }:
-buildAstalModule {
-  name = "quarrel";
-  meta.description = "Astal module for command line argument parsing";
-}
diff --git a/pkgs/development/libraries/astal/modules/river.nix b/pkgs/development/libraries/astal/modules/river.nix
deleted file mode 100644
index ad45a5308f7b..000000000000
--- a/pkgs/development/libraries/astal/modules/river.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  buildAstalModule,
-  json-glib,
-  wl,
-  wl-vapi-gen,
-}:
-buildAstalModule {
-  name = "river";
-  nativeBuildInputs = [ wl-vapi-gen ];
-  buildInputs = [
-    json-glib
-    wl
-  ];
-  meta.description = "Astal module for River using IPC";
-
-  postUnpack = ''
-    rm -rf $sourceRoot/subprojects
-    mkdir -p $sourceRoot/subprojects
-    cp -r --remove-destination $src/lib/wayland-glib $sourceRoot/subprojects/wayland-glib
-  '';
-}
diff --git a/pkgs/development/libraries/astal/modules/tray.nix b/pkgs/development/libraries/astal/modules/tray.nix
deleted file mode 100644
index f56c8e2111c8..000000000000
--- a/pkgs/development/libraries/astal/modules/tray.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{
-  buildAstalModule,
-  json-glib,
-  appmenu-glib-translator,
-}:
-buildAstalModule {
-  name = "tray";
-  buildInputs = [
-    json-glib
-    appmenu-glib-translator
-  ];
-  meta.description = "Astal module for StatusNotifierItem";
-}
diff --git a/pkgs/development/libraries/astal/modules/wireplumber.nix b/pkgs/development/libraries/astal/modules/wireplumber.nix
deleted file mode 100644
index 1180bad621ed..000000000000
--- a/pkgs/development/libraries/astal/modules/wireplumber.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ buildAstalModule, wireplumber }:
-buildAstalModule {
-  name = "wireplumber";
-  buildInputs = [ wireplumber ];
-  meta.description = "Astal module for wireplumber";
-}
diff --git a/pkgs/development/libraries/astal/modules/wl.nix b/pkgs/development/libraries/astal/modules/wl.nix
deleted file mode 100644
index ec6fb9f53bc5..000000000000
--- a/pkgs/development/libraries/astal/modules/wl.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ buildAstalModule, wl-vapi-gen }:
-buildAstalModule {
-  name = "wl";
-  nativeBuildInputs = [ wl-vapi-gen ];
-  meta.description = "Central wayland connection manager";
-}
diff --git a/pkgs/development/libraries/astal/source.nix b/pkgs/development/libraries/astal/source.nix
deleted file mode 100644
index 77f440b8bb2a..000000000000
--- a/pkgs/development/libraries/astal/source.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  nix-update-script,
-  fetchFromGitHub,
-}:
-let
-  originalDrv = fetchFromGitHub {
-    owner = "Aylur";
-    repo = "astal";
-    rev = "fd94e333c8bd45557291c805f1df79d5f787d590";
-    hash = "sha256-flVUft590tsDX9z97O4DzVFg6zvOOmGeYhPeDdaP1DI=";
-  };
-in
-originalDrv.overrideAttrs (
-  final: prev: {
-    name = "${final.pname}-${final.version}"; # fetchFromGitHub already defines name
-    pname = "astal-source";
-    version = "0-unstable-2026-07-19";
-
-    meta = prev.meta // {
-      description = "Building blocks for creating custom desktop shells (source)";
-      longDescription = ''
-        Please don't use this package directly, use one of subpackages in
-        `astal` namespace. This package is just a `fetchFromGitHub`, which is
-        reused between all subpackages.
-      '';
-      maintainers = with lib.maintainers; [ PerchunPak ];
-      platforms = lib.platforms.linux;
-    };
-
-    passthru = prev.passthru // {
-      updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
-      src = originalDrv;
-    };
-  }
-)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4bf71234e00a..1ebc01d53866 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -367,6 +367,7 @@ mapAliases {
   aseprite-unfree = throw "'aseprite-unfree' has been renamed to/replaced by 'aseprite'"; # Converted to throw 2025-10-27
   asio_1_10 = throw "'asio_1_10' has been removed as it is outdated and unused. Use 'asio' instead"; # Added 2025-12-03
   asitop = throw "'asitop' has been renamed to/replaced by 'macpm'"; # Converted to throw 2025-10-27
+  astal = throw "'ags' and 'astal' ecosystem is no longer packaged in nixpkgs, use upstream flake instead."; # Added 2026-09-18
   asterisk_18 = throw "asterisk_18: Asterisk 18 is end of life and has been removed"; # Added 2025-10-19
   astronomer = throw "'astronomer' has been removed, as it has been unmaintained upstream since August 2020"; # Added 2026-01-01
   atlassian-cli = appfire-cli; # Added 2025-09-29
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5642ca0a9b32..405ccb593df5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5201,8 +5201,6 @@ with pkgs;
     aspell = aspell.override { searchNixProfiles = false; };
   };
 
-  astal = recurseIntoAttrs (lib.makeScope newScope (callPackage ../development/libraries/astal { }));
-
   attr = callPackage ../development/libraries/attr { };
 
   # Not moved to aliases while we decide if we should split the package again.
