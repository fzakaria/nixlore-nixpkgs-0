From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/niri: add xwayland-satellite option
Date: Sun, 14 Sep 2025 16:55:19 +0000
Message-ID: <442948.patch.71ba0309fafb@nixpkgs.nixlore.dev>
In-Reply-To: <442948@nixpkgs.nixlore.dev>
References: <442948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442948/commits/71ba0309fafb43903b195165d79a246230fabab9
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |  2 +
 nixos/modules/module-list.nix                 |  3 +-
 nixos/modules/programs/wayland/niri.nix       | 69 -------------------
 .../modules/programs/wayland/niri/default.nix | 69 +++++++++++++++++++
 .../wayland/niri/xwayland-satellite.nix       | 27 ++++++++
 5 files changed, 100 insertions(+), 70 deletions(-)
 delete mode 100644 nixos/modules/programs/wayland/niri.nix
 create mode 100644 nixos/modules/programs/wayland/niri/default.nix
 create mode 100644 nixos/modules/programs/wayland/niri/xwayland-satellite.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 91cb788a4c53..2d4f73b2b2e2 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -532,3 +532,5 @@ and [release notes for v18](https://goteleport.com/docs/changelog/#1800-070325).
 - `prl-tools` has been moved out of `linuxPackages` because Parallels Guest Tools become driverless since 26.1.0.
 
 - `services.opentelemetry-collector` has a new option `validateConfigFile` option that checks the configuration file during build. It is enabled by default if the configuration file is in the Nix store.
+
+- The `niri` module now has an `xwayland-satellite` option, which is enabled by default.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0e27de7945bf..a03faeae4a7e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -346,7 +346,8 @@
   ./programs/wayland/hyprlock.nix
   ./programs/wayland/labwc.nix
   ./programs/wayland/miracle-wm.nix
-  ./programs/wayland/niri.nix
+  ./programs/wayland/niri/default.nix
+  ./programs/wayland/niri/xwayland-satellite.nix
   ./programs/wayland/river.nix
   ./programs/wayland/sway.nix
   ./programs/wayland/uwsm.nix
diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
deleted file mode 100644
index b571326acd9b..000000000000
--- a/nixos/modules/programs/wayland/niri.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.programs.niri;
-in
-{
-  options.programs.niri = {
-    enable = lib.mkEnableOption "Niri, a scrollable-tiling Wayland compositor";
-
-    package = lib.mkPackageOption pkgs "niri" { };
-
-    useNautilus = lib.mkEnableOption "Nautilus as file-chooser for xdg-desktop-portal-gnome" // {
-      default = true;
-    };
-  };
-
-  config = lib.mkIf cfg.enable (
-    lib.mkMerge [
-      {
-        environment.systemPackages = [
-          cfg.package
-        ]
-        # Required for xdg-desktop-portal-gnome's FileChooser to work properly
-        ++ lib.optionals cfg.useNautilus [
-          pkgs.nautilus
-        ];
-
-        services = {
-          displayManager.sessionPackages = [ cfg.package ];
-
-          # Recommended by upstream
-          # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
-          gnome.gnome-keyring.enable = lib.mkDefault true;
-        };
-
-        systemd.packages = [ cfg.package ];
-
-        xdg.portal = {
-          enable = lib.mkDefault true;
-
-          configPackages = [ cfg.package ];
-
-          config.niri = lib.mkIf (!cfg.useNautilus) {
-            "org.freedesktop.impl.portal.FileChooser" = lib.mkDefault "gtk";
-          };
-
-          # Recommended by upstream, required for screencast support
-          # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
-          extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
-        };
-      }
-
-      (import ./wayland-session.nix {
-        inherit lib pkgs;
-        enableWlrPortal = false;
-        enableXWayland = false;
-      })
-    ]
-  );
-
-  meta.maintainers = with lib.maintainers; [
-    getchoo
-    sodiboo
-  ];
-}
diff --git a/nixos/modules/programs/wayland/niri/default.nix b/nixos/modules/programs/wayland/niri/default.nix
new file mode 100644
index 000000000000..9dc3aff57ffc
--- /dev/null
+++ b/nixos/modules/programs/wayland/niri/default.nix
@@ -0,0 +1,69 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.niri;
+in
+{
+  options.programs.niri = {
+    enable = lib.mkEnableOption "Niri, a scrollable-tiling Wayland compositor";
+
+    package = lib.mkPackageOption pkgs "niri" { };
+
+    useNautilus = lib.mkEnableOption "Nautilus as file-chooser for xdg-desktop-portal-gnome" // {
+      default = true;
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [
+          cfg.package
+        ]
+        # Required for xdg-desktop-portal-gnome's FileChooser to work properly
+        ++ lib.optionals cfg.useNautilus [
+          pkgs.nautilus
+        ];
+
+        services = {
+          displayManager.sessionPackages = [ cfg.package ];
+
+          # Recommended by upstream
+          # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
+          gnome.gnome-keyring.enable = lib.mkDefault true;
+        };
+
+        systemd.packages = [ cfg.package ];
+
+        xdg.portal = {
+          enable = lib.mkDefault true;
+
+          configPackages = [ cfg.package ];
+
+          config.niri = lib.mkIf (!cfg.useNautilus) {
+            "org.freedesktop.impl.portal.FileChooser" = lib.mkDefault "gtk";
+          };
+
+          # Recommended by upstream, required for screencast support
+          # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
+          extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
+        };
+      }
+
+      (import ../wayland-session.nix {
+        inherit lib pkgs;
+        enableWlrPortal = false;
+        enableXWayland = false;
+      })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [
+    getchoo
+    sodiboo
+  ];
+}
diff --git a/nixos/modules/programs/wayland/niri/xwayland-satellite.nix b/nixos/modules/programs/wayland/niri/xwayland-satellite.nix
new file mode 100644
index 000000000000..c434bd0d6134
--- /dev/null
+++ b/nixos/modules/programs/wayland/niri/xwayland-satellite.nix
@@ -0,0 +1,27 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.niri;
+in
+{
+  options.programs.niri.xwayland-satellite = {
+    enable = lib.mkEnableOption "xwayland-satellite for Niri" // {
+      default = true;
+    };
+
+    package = lib.mkPackageOption pkgs "xwayland-satellite" { };
+  };
+
+  config = lib.mkIf (cfg.enable && cfg.xwayland-satellite.enable) {
+    environment.systemPackages = [ cfg.xwayland-satellite.package ];
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    getchoo
+    sodiboo
+  ];
+}
