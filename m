From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] nixos/dms-shell: rename to dux-shell
Date: Wed, 21 Oct 2026 14:49:16 +0000
Message-ID: <576876.patch.3f595acaffe5@nixpkgs.nixlore.dev>
In-Reply-To: <576876@nixpkgs.nixlore.dev>
References: <576876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576876/commits/3f595acaffe55fa94b6370268d4da3891b9365e0
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +-
 nixos/modules/module-list.nix                 |   2 +-
 nixos/modules/programs/wayland/dms-shell.nix  | 172 -----------------
 nixos/modules/programs/wayland/dux-shell.nix  | 173 ++++++++++++++++++
 4 files changed, 175 insertions(+), 174 deletions(-)
 delete mode 100644 nixos/modules/programs/wayland/dms-shell.nix
 create mode 100644 nixos/modules/programs/wayland/dux-shell.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 7552ce53787e..43cf5669e3ff 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -116,7 +116,7 @@
 
 - [hyprwhspr-rs](https://github.com/better-slop/hyprwhspr-rs), a keybind activated speech-to-text voice dictation utility built for use with Hyprland. Available as [services.hyprwhspr-rs](#opt-services.hyprwhspr-rs.enable).
 
-- [DankMaterialShell](https://danklinux.com), a complete desktop shell for Wayland compositors built with Quickshell. Available as [programs.dms-shell](#opt-programs.dms-shell.enable).
+- [DankMaterialShell](https://danklinux.com), a complete desktop shell for Wayland compositors built with Quickshell. Available as `programs.dms-shell`.
 
 - [pyroscope](https://github.com/grafana/pyroscope), a continuous profiling platform that allows for performance debugging. Available as [services.pyroscope](#opt-services.pyroscope.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b16cf08b663e..89d630ea3418 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -363,7 +363,7 @@
   ./programs/vivid.nix
   ./programs/vscode.nix
   ./programs/wavemon.nix
-  ./programs/wayland/dms-shell.nix
+  ./programs/wayland/dux-shell.nix
   ./programs/wayland/dwl.nix
   ./programs/wayland/gtklock.nix
   ./programs/wayland/hyprland.nix
diff --git a/nixos/modules/programs/wayland/dms-shell.nix b/nixos/modules/programs/wayland/dms-shell.nix
deleted file mode 100644
index 0db8a0f7896c..000000000000
--- a/nixos/modules/programs/wayland/dms-shell.nix
+++ /dev/null
@@ -1,172 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  utils,
-  ...
-}:
-
-let
-  inherit (lib)
-    mkEnableOption
-    mkOption
-    mkIf
-    mkPackageOption
-    types
-    mapAttrs
-    mapAttrs'
-    filterAttrs
-    ;
-
-  cfg = config.programs.dms-shell;
-
-  path = [
-    "programs"
-    "dms-shell"
-  ];
-
-  builtInRemovedMsg = "This is now built-in in DMS and doesn't need additional dependencies.";
-in
-{
-  imports = [
-    (lib.mkRemovedOptionModule (path ++ [ "enableBrightnessControl" ]) builtInRemovedMsg)
-    (lib.mkRemovedOptionModule (path ++ [ "enableColorPicker" ]) builtInRemovedMsg)
-    (lib.mkRemovedOptionModule (
-      path ++ [ "enableSystemSound" ]
-    ) "qtmultimedia is now included on dms-shell package.")
-    (lib.mkRemovedOptionModule (path ++ [ "enableClipboard" ]) builtInRemovedMsg)
-    (lib.mkRemovedOptionModule (path ++ [ "enableSystemMonitoring" ]) builtInRemovedMsg)
-    (lib.mkRemovedOptionModule (path ++ [ "enableClipboardPaste" ]) builtInRemovedMsg)
-    (lib.mkRemovedOptionModule (path ++ [ "enableVPN" ])
-      "Networking backends are detected by DMS at runtime. Configure the desired networking service separately."
-    )
-    (lib.mkRemovedOptionModule (path ++ [ "enableDynamicTheming" ])
-      "matugen is included in the default DMS environment. Use programs.dms-shell.excludePackages to exclude it."
-    )
-    (lib.mkRemovedOptionModule (path ++ [ "enableAudioWavelength" ])
-      "cava is included in the default DMS environment. Use programs.dms-shell.excludePackages to exclude it."
-    )
-    (lib.mkRemovedOptionModule (
-      path ++ [ "enableCalendarEvents" ]
-    ) "Install a supported calendar backend separately and select it in DMS settings.")
-  ];
-
-  options.programs.dms-shell = {
-    enable = mkEnableOption "DankMaterialShell, a complete desktop shell for Wayland compositors";
-
-    package = mkPackageOption pkgs "dms-shell" { };
-
-    excludePackages = mkOption {
-      type = types.listOf types.package;
-      default = [ ];
-      description = "Which packages DMS should exclude from its default environment.";
-    };
-
-    systemd = {
-      enable = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Whether to enable DankMaterialShell systemd startup service.
-        '';
-      };
-
-      target = mkOption {
-        type = types.str;
-        default = "graphical-session.target";
-        description = ''
-          The systemd target that will automatically start the DankMaterialShell service.
-
-          Common targets include:
-          - `graphical-session.target` for most desktop environments
-          - `wayland-session.target` for Wayland-specific sessions
-        '';
-      };
-
-      restartIfChanged = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Whether to restart the dms.service when the DankMaterialShell package or
-          configuration changes. This ensures the latest version is always running
-          after a system rebuild.
-        '';
-      };
-    };
-
-    quickshell = {
-      package = mkPackageOption pkgs "quickshell" { };
-    };
-
-    plugins = mkOption {
-      type = types.attrsOf (
-        types.submodule {
-          options = {
-            enable = mkOption {
-              type = types.bool;
-              default = true;
-              description = "Whether to enable this plugin";
-            };
-            src = mkOption {
-              type = types.either types.package types.path;
-              description = "Source of the plugin package or path";
-            };
-          };
-        }
-      );
-      default = { };
-      description = "DMS Plugins to install and enable";
-      example = lib.literalExpression ''
-        {
-          DockerManager = {
-            src = pkgs.fetchFromGitHub {
-              owner = "LuckShiba";
-              repo = "DmsDockerManager";
-              rev = "v1.2.0";
-              sha256 = "sha256-VoJCaygWnKpv0s0pqTOmzZnPM922qPDMHk4EPcgVnaU=";
-            };
-          };
-          AnotherPlugin = {
-            enable = true;
-            src = pkgs.another-plugin;
-          };
-        }
-      '';
-    };
-  };
-
-  config = mkIf cfg.enable {
-    systemd.packages = lib.mkIf cfg.systemd.enable [ cfg.package ];
-
-    systemd.user.services.dms = lib.mkIf cfg.systemd.enable {
-      wantedBy = [ cfg.systemd.target ];
-      restartIfChanged = cfg.systemd.restartIfChanged;
-      path = lib.mkForce [ ];
-    };
-
-    environment.systemPackages = utils.removePackagesByName [
-      cfg.package
-      cfg.quickshell.package
-      pkgs.matugen
-      pkgs.cava
-    ] cfg.excludePackages;
-
-    environment.etc =
-      mapAttrs'
-        (name: value: {
-          name = "xdg/quickshell/dms-plugins/${name}";
-          inherit value;
-        })
-        (
-          mapAttrs (name: plugin: {
-            source = plugin.src;
-          }) (filterAttrs (n: v: v.enable) cfg.plugins)
-        );
-
-    services.accounts-daemon.enable = lib.mkDefault true;
-    hardware.i2c.enable = lib.mkDefault true;
-    hardware.graphics.enable = lib.mkDefault true;
-  };
-
-  meta.teams = [ lib.teams.duxlabs ];
-}
diff --git a/nixos/modules/programs/wayland/dux-shell.nix b/nixos/modules/programs/wayland/dux-shell.nix
new file mode 100644
index 000000000000..639677631354
--- /dev/null
+++ b/nixos/modules/programs/wayland/dux-shell.nix
@@ -0,0 +1,173 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkEnableOption
+    mkOption
+    mkIf
+    mkPackageOption
+    types
+    mapAttrs
+    mapAttrs'
+    filterAttrs
+    ;
+
+  cfg = config.programs.dux-shell;
+
+  path = [
+    "programs"
+    "dux-shell"
+  ];
+
+  builtInRemovedMsg = "This is now built-in in Dux Shell and doesn't need additional dependencies.";
+in
+{
+  imports = [
+    (lib.mkRenamedOptionModule [ "programs" "dms-shell" ] [ "programs" "dux-shell" ])
+    (lib.mkRemovedOptionModule (path ++ [ "enableBrightnessControl" ]) builtInRemovedMsg)
+    (lib.mkRemovedOptionModule (path ++ [ "enableColorPicker" ]) builtInRemovedMsg)
+    (lib.mkRemovedOptionModule (
+      path ++ [ "enableSystemSound" ]
+    ) "qtmultimedia is now included in the dux-shell package.")
+    (lib.mkRemovedOptionModule (path ++ [ "enableClipboard" ]) builtInRemovedMsg)
+    (lib.mkRemovedOptionModule (path ++ [ "enableSystemMonitoring" ]) builtInRemovedMsg)
+    (lib.mkRemovedOptionModule (path ++ [ "enableClipboardPaste" ]) builtInRemovedMsg)
+    (lib.mkRemovedOptionModule (path ++ [ "enableVPN" ])
+      "Networking backends are detected by Dux Shell at runtime. Configure the desired networking service separately."
+    )
+    (lib.mkRemovedOptionModule (path ++ [ "enableDynamicTheming" ])
+      "matugen is included in the default Dux Shell environment. Use programs.dux-shell.excludePackages to exclude it."
+    )
+    (lib.mkRemovedOptionModule (path ++ [ "enableAudioWavelength" ])
+      "cava is included in the default Dux Shell environment. Use programs.dux-shell.excludePackages to exclude it."
+    )
+    (lib.mkRemovedOptionModule (
+      path ++ [ "enableCalendarEvents" ]
+    ) "Install a supported calendar backend separately and select it in Dux Shell settings.")
+  ];
+
+  options.programs.dux-shell = {
+    enable = mkEnableOption "Dux Shell, a complete desktop shell for Wayland compositors";
+
+    package = mkPackageOption pkgs "dux-shell" { };
+
+    excludePackages = mkOption {
+      type = types.listOf types.package;
+      default = [ ];
+      description = "Which packages Dux Shell should exclude from its default environment.";
+    };
+
+    systemd = {
+      enable = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to enable the Dux Shell systemd startup service.
+        '';
+      };
+
+      target = mkOption {
+        type = types.str;
+        default = "graphical-session.target";
+        description = ''
+          The systemd target that will automatically start the Dux Shell service.
+
+          Common targets include:
+          - `graphical-session.target` for most desktop environments
+          - `wayland-session.target` for Wayland-specific sessions
+        '';
+      };
+
+      restartIfChanged = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to restart the dms.service when the Dux Shell package or
+          configuration changes. This ensures the latest version is always running
+          after a system rebuild.
+        '';
+      };
+    };
+
+    quickshell = {
+      package = mkPackageOption pkgs "quickshell" { };
+    };
+
+    plugins = mkOption {
+      type = types.attrsOf (
+        types.submodule {
+          options = {
+            enable = mkOption {
+              type = types.bool;
+              default = true;
+              description = "Whether to enable this plugin";
+            };
+            src = mkOption {
+              type = types.either types.package types.path;
+              description = "Source of the plugin package or path";
+            };
+          };
+        }
+      );
+      default = { };
+      description = "Dux Shell plugins to install and enable";
+      example = lib.literalExpression ''
+        {
+          DockerManager = {
+            src = pkgs.fetchFromGitHub {
+              owner = "LuckShiba";
+              repo = "DmsDockerManager";
+              rev = "v1.2.0";
+              sha256 = "sha256-VoJCaygWnKpv0s0pqTOmzZnPM922qPDMHk4EPcgVnaU=";
+            };
+          };
+          AnotherPlugin = {
+            enable = true;
+            src = pkgs.another-plugin;
+          };
+        }
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.packages = lib.mkIf cfg.systemd.enable [ cfg.package ];
+
+    systemd.user.services.dms = lib.mkIf cfg.systemd.enable {
+      wantedBy = [ cfg.systemd.target ];
+      restartIfChanged = cfg.systemd.restartIfChanged;
+      path = lib.mkForce [ ];
+    };
+
+    environment.systemPackages = utils.removePackagesByName [
+      cfg.package
+      cfg.quickshell.package
+      pkgs.matugen
+      pkgs.cava
+    ] cfg.excludePackages;
+
+    environment.etc =
+      mapAttrs'
+        (name: value: {
+          name = "xdg/quickshell/dms-plugins/${name}";
+          inherit value;
+        })
+        (
+          mapAttrs (name: plugin: {
+            source = plugin.src;
+          }) (filterAttrs (n: v: v.enable) cfg.plugins)
+        );
+
+    services.accounts-daemon.enable = lib.mkDefault true;
+    hardware.i2c.enable = lib.mkDefault true;
+    hardware.graphics.enable = lib.mkDefault true;
+  };
+
+  meta.teams = [ lib.teams.duxlabs ];
+}
