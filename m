From: "assembledev" <299203145+assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/edgepad: init module
Date: Thu, 19 Nov 2026 16:18:57 +0000
Message-ID: <590512.patch.b0e66a4ccb0c@nixpkgs.nixlore.dev>
In-Reply-To: <590512@nixpkgs.nixlore.dev>
References: <590512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590512/commits/b0e66a4ccb0c5d0cc6994b869dc7566c68d88579
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |   3 +
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/hardware/edgepad.md    |  46 ++++++++
 nixos/modules/services/hardware/edgepad.nix   | 105 ++++++++++++++++++
 pkgs/by-name/ed/edgepad/package.nix           |   6 +-
 6 files changed, 162 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/hardware/edgepad.md
 create mode 100644 nixos/modules/services/hardware/edgepad.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 4745bb6a895f..3f7d71baa8ee 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1,4 +1,7 @@
 {
+  "module-edgepad": [
+    "index.html#module-edgepad"
+  ],
   "module-services-jellystat": [
     "index.html#module-services-jellystat"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d7c53bbdd4f9..8738090ed67a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -63,6 +63,8 @@
 
 - [bootvine](https://codeberg.org/wvhulle/bootvine), a boot animation that shows systemd jobs at boot and shutdown as a live dependency tree on the console, similar to nix-output-monitor. Available as [services.bootvine](#opt-services.bootvine.enable).
 
+- [Edgepad](https://github.com/assembledev/edgepad), a touchpad edge gesture daemon. Available as [services.edgepad](#opt-services.edgepad.enable).
+
 - [Atlantis](https://github.com/runatlantis/atlantis), a tool for automating Terraform pull requests. Available as [services.atlantis](#opt-services.atlantis.enable).
 
 - [Gradient](https://github.com/wavelens/gradient), a Nix-based continuous integration system. Available as [services.gradient](#opt-services.gradient.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bfdd876c5c07..2cb6e264c8ae 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -710,6 +710,7 @@
   ./services/hardware/deepcool-digital-linux.nix
   ./services/hardware/dell-bios-fan-control.nix
   ./services/hardware/display.nix
+  ./services/hardware/edgepad.nix
   ./services/hardware/fancontrol.nix
   ./services/hardware/framework-control.nix
   ./services/hardware/freefall.nix
diff --git a/nixos/modules/services/hardware/edgepad.md b/nixos/modules/services/hardware/edgepad.md
new file mode 100644
index 000000000000..5b8994bedabd
--- /dev/null
+++ b/nixos/modules/services/hardware/edgepad.md
@@ -0,0 +1,46 @@
+# Edgepad {#module-edgepad}
+
+[Edgepad](https://github.com/assembledev/edgepad) maps touchpad edge gestures to commands.
+
+This example binds the left edge to PipeWire volume control for `alice`.
+
+```nix
+{ pkgs, ... }:
+{
+  services.edgepad = {
+    enable = true;
+    users.alice.settings = {
+      device = "auto";
+      sliders = [
+        {
+          zone = "left";
+          up = [
+            "${pkgs.wireplumber}/bin/wpctl"
+            "set-volume"
+            "@DEFAULT_AUDIO_SINK@"
+            "3%+"
+          ];
+          down = [
+            "${pkgs.wireplumber}/bin/wpctl"
+            "set-volume"
+            "@DEFAULT_AUDIO_SINK@"
+            "3%-"
+          ];
+        }
+      ];
+    };
+  };
+}
+```
+
+Logind grants the active seat user access to the touchpad and `/dev/uinput`.
+The service starts with `graphical-session.target`. Check it from the user's session:
+
+```sh
+systemctl --user status edgepad.service
+edgepad doctor --config "/etc/edgepad/$USER.toml"
+```
+
+Stop the daemon with `systemctl --user stop edgepad.service` to release the touchpad.
+See the [upstream configuration reference](https://github.com/assembledev/edgepad/blob/main/docs/configuration.md)
+for more settings.
diff --git a/nixos/modules/services/hardware/edgepad.nix b/nixos/modules/services/hardware/edgepad.nix
new file mode 100644
index 000000000000..bcb33132b8a9
--- /dev/null
+++ b/nixos/modules/services/hardware/edgepad.nix
@@ -0,0 +1,105 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.edgepad;
+  format = pkgs.formats.toml { };
+  configFile = user: "edgepad/${user}.toml";
+  userConfig = "/etc/${configFile "%u"}";
+  hasBindings = bindings: builtins.isList bindings && bindings != [ ];
+in
+{
+  meta = {
+    maintainers = [ lib.maintainers.assembledev ];
+    doc = ./edgepad.md;
+  };
+
+  options.services.edgepad = {
+    enable = lib.mkEnableOption "Edgepad touchpad edge gestures";
+    package = lib.mkPackageOption pkgs "edgepad" { };
+
+    users = lib.mkOption {
+      type = lib.types.attrsOf (
+        lib.types.submodule {
+          options.settings = lib.mkOption {
+            type = format.type;
+            default = { };
+            example = {
+              device = "auto";
+              gestures = [
+                {
+                  zone = "left";
+                  direction = "tap";
+                  action = [
+                    "notify-send"
+                    "Edgepad"
+                  ];
+                }
+              ];
+            };
+            description = ''
+              Edgepad TOML settings for this user. The generated file is in the
+              Nix store and can be read by other users.
+            '';
+          };
+        }
+      );
+      default = { };
+      description = "Normal local users for whom Edgepad starts in the graphical session.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.users != { };
+        message = "services.edgepad.users must configure at least one user.";
+      }
+      {
+        assertion = lib.all (user: config.users.users.${user}.isNormalUser or false) (
+          lib.attrNames cfg.users
+        );
+        message = "services.edgepad.users must refer to normal users defined in users.users.";
+      }
+    ]
+    ++ lib.mapAttrsToList (user: userCfg: {
+      assertion =
+        hasBindings (userCfg.settings.gestures or [ ]) || hasBindings (userCfg.settings.sliders or [ ]);
+      message = "services.edgepad.users.${user}.settings must define at least one gesture or slider.";
+    }) cfg.users;
+
+    boot.kernelModules = [ "uinput" ];
+    services.udev.packages = [ cfg.package ];
+    environment.systemPackages = [ cfg.package ];
+
+    environment.etc = lib.mapAttrs' (
+      user: userCfg:
+      lib.nameValuePair (configFile user) {
+        source = format.generate "edgepad-${user}.toml" userCfg.settings;
+      }
+    ) cfg.users;
+
+    systemd.user.services.edgepad = {
+      description = "Edgepad touchpad edge gesture daemon";
+      wantedBy = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
+      unitConfig.ConditionPathExists = userConfig;
+      restartTriggers = lib.mapAttrsToList (
+        user: _: config.environment.etc.${configFile user}.source
+      ) cfg.users;
+
+      serviceConfig = {
+        Type = "notify";
+        NotifyAccess = "main";
+        ExecStart = "${lib.getExe cfg.package} daemon --config ${userConfig}";
+        TimeoutStartSec = "45s";
+        Restart = "on-failure";
+        RestartSec = "1s";
+      };
+    };
+  };
+}
diff --git a/pkgs/by-name/ed/edgepad/package.nix b/pkgs/by-name/ed/edgepad/package.nix
index a3a086a9ba3c..21ee5983e21c 100644
--- a/pkgs/by-name/ed/edgepad/package.nix
+++ b/pkgs/by-name/ed/edgepad/package.nix
@@ -20,11 +20,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-Osu8yIzTa63xZsTU9E5ASnEpSJcCSra4Q59Pe9EpU3c=";
 
+  postInstall = ''
+    install -Dm644 packaging/70-edgepad.rules "$out/lib/udev/rules.d/70-edgepad.rules"
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
-    description = "Touchpad edge gestures and sliders for Linux";
+    description = "Run commands with touchpad edge gestures";
     homepage = "https://github.com/assembledev/edgepad";
     changelog = "https://github.com/assembledev/edgepad/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
