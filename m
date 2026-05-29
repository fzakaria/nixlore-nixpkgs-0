From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/fido2-hid-bridge: init
Date: Fri, 29 May 2026 01:09:23 +0000
Message-ID: <525407.patch.3d6cf6ba3202@nixpkgs.nixlore.dev>
In-Reply-To: <525407@nixpkgs.nixlore.dev>
References: <525407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525407/commits/3d6cf6ba3202f176dec305cba1eb660d584d5e6f
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/hardware/fido2-hid-bridge.nix    | 74 +++++++++++++++++++
 3 files changed, 77 insertions(+)
 create mode 100644 nixos/modules/services/hardware/fido2-hid-bridge.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 1c4ac475952d..1adfdc4ae1aa 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -72,6 +72,8 @@
 
 - [SSTorytime](https://github.com/markburgess/SSTorytime), graph knowledge base on PostgreSQL with an N4L CLI and a small HTTP UI. Available as [services.sstorytime](#opt-services.sstorytime.enable).
 
+- [fido2-hid-bridge], a driver that allows for PC/SC cards to be used as passkeys. Available as [services.fido2-hid-bridge](#opt-services.fido2-hid-bridge.enable).
+
 - [Freescout](https://freescout.net/), a free, open source Helpdesk and shared mailbox. Available as [services.freescout](#opt-services.freescout.enable).
 
 - [CLIProxyAPI](https://github.com/router-for-me/CLIProxyAPI), a proxy that provides OpenAI/Gemini/Claude/Codex/Grok compatible API interfaces from OAuth-based AI CLI subscriptions. Available as [services.cliproxyapi](#opt-services.cliproxyapi.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 481c33cbb2b9..701c90194cd5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -696,6 +696,7 @@
   ./services/hardware/dell-bios-fan-control.nix
   ./services/hardware/display.nix
   ./services/hardware/fancontrol.nix
+  ./services/hardware/fido2-hid-bridge.nix
   ./services/hardware/framework-control.nix
   ./services/hardware/freefall.nix
   ./services/hardware/fwupd.nix
diff --git a/nixos/modules/services/hardware/fido2-hid-bridge.nix b/nixos/modules/services/hardware/fido2-hid-bridge.nix
new file mode 100644
index 000000000000..22940842754b
--- /dev/null
+++ b/nixos/modules/services/hardware/fido2-hid-bridge.nix
@@ -0,0 +1,74 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.fido2-hid-bridge;
+  desc = "PC/SC to FIDO2 over USB HID bridge";
+in
+{
+  options.services.fido2-hid-bridge = {
+    enable = lib.mkEnableOption desc;
+
+    package = lib.mkPackageOption pkgs "fido2-hid-bridge" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    boot.kernelModules = [ "uhid" ];
+
+    services.pcscd.enable = lib.mkDefault true;
+
+    systemd.services.fido2-hid-bridge = {
+      enable = lib.mkDefault true;
+
+      description = desc;
+
+      after = [ "pcscd.socket" ];
+      requires = [ "pcscd.socket" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        Restart = "on-failure";
+        RestartSec = "5s";
+
+        # DynamicUser = true not possible since access control needs to be set up ahead of time
+        User = "fido2-hid-bridge";
+        Group = "fido2-hid-bridge";
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        NoNewPrivileges = true;
+
+        DevicePolicy = "closed";
+        DeviceAllow = [ "/dev/uhid rw" ];
+
+        BindPaths = [ "/run/pcscd/pcscd.comm" ];
+      };
+      unitConfig.ConditionPathExists = "/dev/uhid";
+    };
+
+    services.udev.extraRules = ''
+      KERNEL=="uhid", RUN+="${lib.getExe' pkgs.acl "setfacl"} -m g:fido2-hid-bridge:rw /dev/uhid"
+    '';
+
+    security.polkit.extraConfig = ''
+      polkit.addRule(function(action, subject) {
+        if ((action.id == "org.debian.pcsc-lite.access_pcsc" || action.id == "org.debian.pcsc-lite.access_card") && subject.isInGroup("fido2-hid-bridge")) {
+          return polkit.Result.YES;
+        }
+      });
+    '';
+
+    users.users.fido2-hid-bridge = {
+      description = "fido2-hid-bridge system service user";
+      isSystemUser = true;
+      group = "fido2-hid-bridge";
+    };
+    users.groups.fido2-hid-bridge = { };
+  };
+
+  meta.maintainers = with lib.maintainers; [ pandapip1 ];
+}
