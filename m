From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnome.nixos-gsettings-overrides: rename to gnome-gsettings-overrides
Date: Wed, 14 Oct 2026 17:22:26 +0000
Message-ID: <574072.patch.3f5751229d7e@nixpkgs.nixlore.dev>
In-Reply-To: <574072@nixpkgs.nixlore.dev>
References: <574072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574072/commits/3f5751229d7efb965eeee5c8e79e6b7f743e445e
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...and move to `pkgs/by-name` in the process.
---
 .../services/desktop-managers/gnome.nix       |  2 +-
 .../gn/gnome-gsettings-overrides/package.nix  | 61 +++++++++++++++++++
 pkgs/by-name/th/themechanger/package.nix      |  4 +-
 pkgs/desktops/gnome/default.nix               |  4 +-
 .../nixos/gsettings-overrides/default.nix     | 61 -------------------
 5 files changed, 65 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-gsettings-overrides/package.nix
 delete mode 100644 pkgs/desktops/gnome/nixos/gsettings-overrides/default.nix

diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
index d6537622102f..b08325f34f91 100644
--- a/nixos/modules/services/desktop-managers/gnome.nix
+++ b/nixos/modules/services/desktop-managers/gnome.nix
@@ -37,7 +37,7 @@ let
   nixos-background-dark = pkgs.nixos-artwork.wallpapers.simple-dark-gray;
 
   # TODO: Having https://github.com/NixOS/nixpkgs/issues/54150 would supersede this
-  nixos-gsettings-desktop-schemas = pkgs.gnome.nixos-gsettings-overrides.override {
+  nixos-gsettings-desktop-schemas = pkgs.gnome-gsettings-overrides.override {
     inherit (cfg) extraGSettingsOverrides extraGSettingsOverridePackages favoriteAppsOverride;
     inherit flashbackEnabled nixos-background-dark nixos-background-light;
   };
diff --git a/pkgs/by-name/gn/gnome-gsettings-overrides/package.nix b/pkgs/by-name/gn/gnome-gsettings-overrides/package.nix
new file mode 100644
index 000000000000..3b64fc498ab1
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-gsettings-overrides/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  runCommand,
+  gsettings-desktop-schemas,
+  gnome-shell,
+  glib,
+  gnome-flashback,
+  nixos-artwork,
+  nixos-background-light ? nixos-artwork.wallpapers.simple-blue,
+  nixos-background-dark ? nixos-artwork.wallpapers.simple-dark-gray,
+  extraGSettingsOverrides ? "",
+  extraGSettingsOverridePackages ? [ ],
+  favoriteAppsOverride ? "",
+  flashbackEnabled ? false,
+}:
+
+let
+
+  inherit (lib) concatMapStringsSep;
+
+  gsettingsOverridePackages = [
+    gsettings-desktop-schemas
+    gnome-shell
+  ]
+  ++ lib.optionals flashbackEnabled [
+    gnome-flashback
+  ]
+  ++ extraGSettingsOverridePackages;
+
+  gsettingsOverrides = ''
+    [org.gnome.desktop.background]
+    picture-uri='file://${nixos-background-light.gnomeFilePath}'
+    picture-uri-dark='file://${nixos-background-dark.gnomeFilePath}'
+
+    [org.gnome.desktop.screensaver]
+    picture-uri='file://${nixos-background-dark.gnomeFilePath}'
+
+    ${favoriteAppsOverride}
+
+    ${extraGSettingsOverrides}
+  '';
+
+in
+
+runCommand "gnome-gsettings-overrides" { preferLocalBuild = true; } ''
+  data_dir="$out/share/gsettings-schemas/nixos-gsettings-overrides"
+  schema_dir="$data_dir/glib-2.0/schemas"
+  mkdir -p "$schema_dir"
+
+  ${concatMapStringsSep "\n" (
+    pkg:
+    "cp -rf \"${glib.getSchemaPath pkg}\"/*.xml \"${glib.getSchemaPath pkg}\"/*.gschema.override \"$schema_dir\""
+  ) gsettingsOverridePackages}
+
+  chmod -R a+w "$data_dir"
+  cat - > "$schema_dir/zz-nixos-defaults.gschema.override" <<- EOF
+  ${gsettingsOverrides}
+  EOF
+
+  ${glib.dev}/bin/glib-compile-schemas --strict "$schema_dir"
+''
diff --git a/pkgs/by-name/th/themechanger/package.nix b/pkgs/by-name/th/themechanger/package.nix
index 9f35e962288a..6be2ef1c89e8 100644
--- a/pkgs/by-name/th/themechanger/package.nix
+++ b/pkgs/by-name/th/themechanger/package.nix
@@ -8,7 +8,7 @@
   cinnamon-gsettings-overrides,
   desktop-file-utils,
   glib,
-  gnome,
+  gnome-gsettings-overrides,
   gtk3,
   mate-desktop,
   mate-settings-daemon,
@@ -43,7 +43,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   buildInputs = [
     cinnamon-gsettings-overrides
     glib
-    gnome.nixos-gsettings-overrides
+    gnome-gsettings-overrides
     gtk3
     mate-desktop
     mate-settings-daemon
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 0375cc05d60f..5fac6b6bee86 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -20,9 +20,6 @@ lib.makeScope pkgs.newScope (
     #### Core (http://ftp.acc.umu.se/pub/GNOME/core/)
 
     gvfs = pkgs.gvfs.override { gnomeSupport = true; };
-
-    nixos-gsettings-overrides = callPackage ./nixos/gsettings-overrides { };
-
   }
 )
 // lib.optionalAttrs config.allowAliases {
@@ -126,6 +123,7 @@ lib.makeScope pkgs.newScope (
   networkmanager-l2tp = throw "The ‘gnome.networkmanager-l2tp’ was moved to top-level. Please use ‘pkgs.networkmanager-l2tp’ directly."; # Added on 2024-08-31.
   networkmanager-iodine = throw "The ‘gnome.networkmanager-iodine’ was moved to top-level. Please use ‘pkgs.networkmanager-iodine’ directly."; # Added on 2024-08-31.
   nautilus-python = throw "The ‘gnome.nautilus-python’ was moved to top-level. Please use ‘pkgs.nautilus-python’ directly."; # Added on 2024-06-13.
+  nixos-gsettings-overrides = throw "The ‘gnome.nixos-gsettings-overrides’ was moved to top-level. Please use ‘gnome-gsettings-overrides’ directly."; # Added on 2026-10-14.
   polari = throw "The ‘gnome.polari’ was moved to top-level. Please use ‘pkgs.polari’ directly."; # Added on 2024-08-11.
   pomodoro = throw "The ‘gnome.pomodoro’ was moved to top-level. Please use ‘pkgs.gnome-pomodoro’ directly."; # Added on 2024-06-22.
   quadrapassel = throw "The ‘gnome.quadrapassel’ was moved to top-level. Please use ‘pkgs.quadrapassel’ directly."; # Added on 2024-08-11.
diff --git a/pkgs/desktops/gnome/nixos/gsettings-overrides/default.nix b/pkgs/desktops/gnome/nixos/gsettings-overrides/default.nix
deleted file mode 100644
index 3b64fc498ab1..000000000000
--- a/pkgs/desktops/gnome/nixos/gsettings-overrides/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  runCommand,
-  gsettings-desktop-schemas,
-  gnome-shell,
-  glib,
-  gnome-flashback,
-  nixos-artwork,
-  nixos-background-light ? nixos-artwork.wallpapers.simple-blue,
-  nixos-background-dark ? nixos-artwork.wallpapers.simple-dark-gray,
-  extraGSettingsOverrides ? "",
-  extraGSettingsOverridePackages ? [ ],
-  favoriteAppsOverride ? "",
-  flashbackEnabled ? false,
-}:
-
-let
-
-  inherit (lib) concatMapStringsSep;
-
-  gsettingsOverridePackages = [
-    gsettings-desktop-schemas
-    gnome-shell
-  ]
-  ++ lib.optionals flashbackEnabled [
-    gnome-flashback
-  ]
-  ++ extraGSettingsOverridePackages;
-
-  gsettingsOverrides = ''
-    [org.gnome.desktop.background]
-    picture-uri='file://${nixos-background-light.gnomeFilePath}'
-    picture-uri-dark='file://${nixos-background-dark.gnomeFilePath}'
-
-    [org.gnome.desktop.screensaver]
-    picture-uri='file://${nixos-background-dark.gnomeFilePath}'
-
-    ${favoriteAppsOverride}
-
-    ${extraGSettingsOverrides}
-  '';
-
-in
-
-runCommand "gnome-gsettings-overrides" { preferLocalBuild = true; } ''
-  data_dir="$out/share/gsettings-schemas/nixos-gsettings-overrides"
-  schema_dir="$data_dir/glib-2.0/schemas"
-  mkdir -p "$schema_dir"
-
-  ${concatMapStringsSep "\n" (
-    pkg:
-    "cp -rf \"${glib.getSchemaPath pkg}\"/*.xml \"${glib.getSchemaPath pkg}\"/*.gschema.override \"$schema_dir\""
-  ) gsettingsOverridePackages}
-
-  chmod -R a+w "$data_dir"
-  cat - > "$schema_dir/zz-nixos-defaults.gschema.override" <<- EOF
-  ${gsettingsOverrides}
-  EOF
-
-  ${glib.dev}/bin/glib-compile-schemas --strict "$schema_dir"
-''
