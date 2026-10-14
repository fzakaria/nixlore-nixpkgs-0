From: "fexiven@picomail.one" <48439988+Fexiven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/x1ctl: init
Date: Wed, 14 Oct 2026 11:00:29 +0000
Message-ID: <573971.patch.48553c46395d@nixpkgs.nixlore.dev>
In-Reply-To: <573971@nixpkgs.nixlore.dev>
References: <573971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573971/commits/48553c46395d055d726a82db2d67178dad050995
X-GitHub-Login: Fexiven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/hardware/x1ctl.nix     | 29 +++++++++++++++++++
 3 files changed, 32 insertions(+)
 create mode 100644 nixos/modules/services/hardware/x1ctl.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 2f59613ac859..6c06260c809b 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -106,6 +106,8 @@
 
 - [FlapAlerted](https://github.com/Kioubit/FlapAlerted), detects BGP flapping events and provides statistics based on BGP update messages. Available as [services.flap-alerted](#opt-services.flap-alerted.enable).
 
+- [x1ctl](https://github.com/Fexiven/x1ctl), a control daemon, CLI and GUI for the Creative Sound Blaster X1 (Super X-Fi, EQ, volume). Available as [services.x1ctl](#opt-services.x1ctl.enable).
+
 - [gocron](https://github.com/flohoss/gocron), a task scheduler with web interface. Available as [services.gocron](#opt-services.gocron.enable).
 
 - [gophernicus](https://github.com/gophernicus/gophernicus), a modern gopher daemon. Available at [services.gophernicus](#opt-services.gophernicus.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 03cfc4033540..e15863752183 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -758,6 +758,7 @@
   ./services/hardware/usbrelayd.nix
   ./services/hardware/vdr.nix
   ./services/hardware/watt.nix
+  ./services/hardware/x1ctl.nix
   ./services/home-automation/deye-dummycloud.nix
   ./services/home-automation/ebusd.nix
   ./services/home-automation/esphome.nix
diff --git a/nixos/modules/services/hardware/x1ctl.nix b/nixos/modules/services/hardware/x1ctl.nix
new file mode 100644
index 000000000000..d044385ef694
--- /dev/null
+++ b/nixos/modules/services/hardware/x1ctl.nix
@@ -0,0 +1,29 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.x1ctl;
+in
+{
+  options.services.x1ctl = {
+    enable = lib.mkEnableOption "x1ctl, the control daemon for the Creative Sound Blaster X1";
+    package = lib.mkPackageOption pkgs "x1ctl" { };
+    tray = lib.mkEnableOption "the x1ctl tray icon in graphical sessions" // {
+      default = true;
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.udev.packages = [ cfg.package ];
+    services.dbus.packages = [ cfg.package ];
+    systemd.packages = [ cfg.package ];
+    systemd.user.services.x1d.wantedBy = [ "default.target" ];
+    systemd.user.services.x1-tray.wantedBy = lib.mkIf cfg.tray [ "graphical-session.target" ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ fexiven ];
+}
