From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/linux-arctis-manager: init
Date: Sat, 13 Jun 2026 13:01:39 +0000
Message-ID: <531359.patch.8b680f417b48@nixpkgs.nixlore.dev>
In-Reply-To: <531359@nixpkgs.nixlore.dev>
References: <531359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531359/commits/8b680f417b48d69c7485660e855e4a7557eb7f33
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../modules/programs/linux-arctis-manager.nix | 47 +++++++++++++++++++
 3 files changed, 50 insertions(+)
 create mode 100644 nixos/modules/programs/linux-arctis-manager.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 939b86f7d236..94228005f082 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -14,6 +14,8 @@
 
 - [scx_loader](https://github.com/sched-ext/scx-loader), a system daemon and DBus-based loader for sched_ext schedulers. `scxctl` is the command-line client for interacting with the loader, allowing users to switch schedulers, modes, and arguments dynamically. Available as [services.scx-loader](#opt-services.scx-loader.enable)
 
+- [Linux Arctis Manager](https://github.com/elegos/Linux-Arctis-Manager) is an open-source replacement for SteelSeries GG, to manage your Arctis headset on Linux. Available as [programs.linux-arctis-manager](#opt-programs.linux-arctis-manager.enable).
+
 - [FlapAlerted](https://github.com/Kioubit/FlapAlerted), detects BGP flapping events and provides statistics based on BGP update messages. Available as [services.flap-alerted](#opt-services.flap-alerted.enable).
 
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a96e30cac837..1720de83151c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -260,6 +260,7 @@
   ./programs/less.nix
   ./programs/liboping.nix
   ./programs/librepods.nix
+  ./programs/linux-arctis-manager.nix
   ./programs/lix.nix
   ./programs/localsend.nix
   ./programs/mdevctl.nix
diff --git a/nixos/modules/programs/linux-arctis-manager.nix b/nixos/modules/programs/linux-arctis-manager.nix
new file mode 100644
index 000000000000..94f11725c96f
--- /dev/null
+++ b/nixos/modules/programs/linux-arctis-manager.nix
@@ -0,0 +1,47 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.linux-arctis-manager;
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    maintainers
+    mkPackageOption
+    ;
+in
+{
+  options.programs.linux-arctis-manager = {
+    enable = mkEnableOption "Linux Arctis Manager the opensource UI for Stealseries HeadSets";
+    package = mkPackageOption pkgs "linux-arctis-manager" { };
+  };
+
+  config = mkIf cfg.enable {
+    services.udev.packages = [ cfg.package ];
+
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.user.services.arctis-manager = {
+      description = "Arctis Manager";
+      unitConfig = {
+        StartLimitInterval = "1min";
+        StartLimitBurst = 5;
+      };
+      wantedBy = [ "graphical-session.target" ];
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${lib.getExe' cfg.package "lam-daemon"}";
+        Restart = "on-failure";
+        RestartSec = "5";
+      };
+    };
+
+    meta = {
+      maintainers = [ maintainers.Svenum ];
+    };
+  };
+}
