From: "OliMoli" <olimoli@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/bezel: init
Date: Wed, 24 Jun 2026 05:38:34 +0000
Message-ID: <534821.patch.b7c283c3ef09@nixpkgs.nixlore.dev>
In-Reply-To: <534821@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821/commits/b7c283c3ef0938241cfca982583755d39c267d0a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyu@yiyuzhou.io>
---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/hardware/bezel.nix     | 87 +++++++++++++++++++
 3 files changed, 90 insertions(+)
 create mode 100644 nixos/modules/services/hardware/bezel.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 9c2436bae5df..882e35eadc65 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -12,6 +12,8 @@
 
 - [playit.gg](https://playit.gg), a tunnel service that exposes local game servers on the internet without port forwarding. Available as [services.playit](#opt-services.playit.enable).
 
+- [Bezel](https://github.com/Indra55/bezel), a per-edge-zone trackpad gesture daemon.  Available as [services.bezel](#opt-services.bezel.enable).
+
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f5f8ca0b7dd7..834d61e4dccc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -704,6 +704,7 @@
   ./services/hardware/asusd.nix
   ./services/hardware/auto-cpufreq.nix
   ./services/hardware/auto-epp.nix
+  ./services/hardware/bezel.nix
   ./services/hardware/bitbox-bridge.nix
   ./services/hardware/bluetooth.nix
   ./services/hardware/bolt.nix
diff --git a/nixos/modules/services/hardware/bezel.nix b/nixos/modules/services/hardware/bezel.nix
new file mode 100644
index 000000000000..945f119e6a58
--- /dev/null
+++ b/nixos/modules/services/hardware/bezel.nix
@@ -0,0 +1,87 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.bezel;
+in
+{
+  options.services.bezel = {
+    enable = lib.mkEnableOption "Bezel trackpad gesture daemon" // {
+      description = ''
+        Whether to enable the Bezel trackpad gesture daemon as a systemd user service.
+        It starts only for users in the `input` and `uinput` groups, which can be
+        granted through {option}`users.users.<name>.extraGroups`.
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "bezel" { };
+
+    extraPackages = lib.mkOption {
+      type = with lib.types; listOf package;
+      default = with pkgs; [
+        wireplumber
+        brightnessctl
+        playerctl
+      ];
+      defaultText = lib.literalExpression ''
+        with pkgs; [
+          wireplumber
+          brightnessctl
+          playerctl
+        ]
+      '';
+      example = lib.literalExpression ''
+        with pkgs; [
+          pulseaudio
+          light
+          mpc
+        ]
+      '';
+      description = ''
+        Extra packages to add to the systemd unit's PATH, in front of the system
+        and per-user profiles.  By default, it includes the packages required by the
+        [default configuration](https://github.com/Indra55/bezel/blob/main/config.toml.example)
+        except Hyprland, which is expected to come from the system profile.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.user.services.bezel = {
+      description = "Bezel Trackpad Gestures";
+      after = [ "graphical-session.target" ];
+      wantedBy = [ "default.target" ];
+      # Skip users who cannot read the trackpad instead of restarting forever
+      unitConfig.ConditionGroup = [
+        "input"
+        "uinput"
+      ];
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        Restart = "always";
+        RestartSec = 3;
+      };
+      # Unit PATH replaces the user manager's, so keep profile commands such as hyprctl reachable
+      path = cfg.extraPackages ++ [
+        "/run/wrappers"
+        "%h/.nix-profile"
+        "%h/.local/state/nix/profile"
+        "/etc/profiles/per-user/%u"
+        "/nix/var/nix/profiles/default"
+        "/run/current-system/sw"
+      ];
+    };
+
+    hardware.uinput.enable = true;
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    olimoli
+    yiyu
+  ];
+}
