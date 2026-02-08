From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/52] mate.mate-gsettings-overrides: move to top-level
Date: Sun, 08 Feb 2026 21:25:03 +0000
Message-ID: <488488.patch.60176d67e8f1@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/60176d67e8f1375a43f070bcaf6e1e5e76fa5713
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mate-gsettings-overrides/package.nix   | 28 +++++++++++++++++++
 pkgs/desktops/mate/default.nix                |  2 +-
 .../mate/mate-gsettings-overrides/default.nix | 28 -------------------
 3 files changed, 29 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-gsettings-overrides/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-gsettings-overrides/default.nix

diff --git a/pkgs/by-name/ma/mate-gsettings-overrides/package.nix b/pkgs/by-name/ma/mate-gsettings-overrides/package.nix
new file mode 100644
index 000000000000..1945bf53103d
--- /dev/null
+++ b/pkgs/by-name/ma/mate-gsettings-overrides/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  runCommand,
+  gsettings-desktop-schemas,
+  mate-wayland-session,
+  glib,
+}:
+
+let
+  gsettingsOverridePackages = [
+    gsettings-desktop-schemas
+    mate-wayland-session
+  ];
+in
+runCommand "mate-gsettings-overrides" { preferLocalBuild = true; } ''
+  data_dir="$out/share/gsettings-schemas/nixos-gsettings-overrides"
+  schema_dir="$data_dir/glib-2.0/schemas"
+  mkdir -p "$schema_dir"
+
+  ${lib.concatMapStringsSep "\n" (
+    pkg:
+    "cp -rf \"${glib.getSchemaPath pkg}\"/*.xml \"${glib.getSchemaPath pkg}\"/*.gschema.override \"$schema_dir\""
+  ) gsettingsOverridePackages}
+
+  chmod -R a+w "$data_dir"
+
+  ${glib.dev}/bin/glib-compile-schemas --strict "$schema_dir"
+''
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 3663afd20bfd..0e41c941cb75 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -25,7 +25,6 @@ let
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
-      mate-gsettings-overrides = callPackage ./mate-gsettings-overrides { };
       mate-icon-theme = callPackage ./mate-icon-theme { };
       mate-icon-theme-faenza = callPackage ./mate-icon-theme-faenza { };
       mate-indicator-applet = callPackage ./mate-indicator-applet { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-common = lib.warnOnInstantiate "‘mate.mate-common’ was moved to top-level. Please use ‘pkgs.mate-common’ directly" pkgs.mate-common; # Added on 2026-02-08
   mate-control-center = lib.warnOnInstantiate "‘mate.mate-control-center’ was moved to top-level. Please use ‘pkgs.mate-control-center’ directly" pkgs.mate-control-center; # Added on 2026-02-08
   mate-desktop = lib.warnOnInstantiate "‘mate.mate-desktop’ was moved to top-level. Please use ‘pkgs.mate-desktop’ directly" pkgs.mate-desktop; # Added on 2026-02-08
+  mate-gsettings-overrides = lib.warnOnInstantiate "‘mate.mate-gsettings-overrides’ was moved to top-level. Please use ‘pkgs.mate-gsettings-overrides’ directly" pkgs.mate-gsettings-overrides; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-gsettings-overrides/default.nix b/pkgs/desktops/mate/mate-gsettings-overrides/default.nix
deleted file mode 100644
index 1945bf53103d..000000000000
--- a/pkgs/desktops/mate/mate-gsettings-overrides/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  runCommand,
-  gsettings-desktop-schemas,
-  mate-wayland-session,
-  glib,
-}:
-
-let
-  gsettingsOverridePackages = [
-    gsettings-desktop-schemas
-    mate-wayland-session
-  ];
-in
-runCommand "mate-gsettings-overrides" { preferLocalBuild = true; } ''
-  data_dir="$out/share/gsettings-schemas/nixos-gsettings-overrides"
-  schema_dir="$data_dir/glib-2.0/schemas"
-  mkdir -p "$schema_dir"
-
-  ${lib.concatMapStringsSep "\n" (
-    pkg:
-    "cp -rf \"${glib.getSchemaPath pkg}\"/*.xml \"${glib.getSchemaPath pkg}\"/*.gschema.override \"$schema_dir\""
-  ) gsettingsOverridePackages}
-
-  chmod -R a+w "$data_dir"
-
-  ${glib.dev}/bin/glib-compile-schemas --strict "$schema_dir"
-''
