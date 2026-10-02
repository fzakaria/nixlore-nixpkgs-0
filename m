From: "The one with the braid" <info@braid.business>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/token2-fido-bridge: init
Date: Fri, 02 Oct 2026 16:01:50 +0000
Message-ID: <569492.patch.4efbbd165cf6@nixpkgs.nixlore.dev>
In-Reply-To: <569492@nixpkgs.nixlore.dev>
References: <569492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569492/commits/4efbbd165cf61ae4152a574d0ad7f68c81c6ae1a
X-GitHub-Login: TheOneWithTheBraid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: The one with the braid <info@braid.business>
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/hardware/token2-fido-bridge.nix  | 60 +++++++++++++++++++
 3 files changed, 63 insertions(+)
 create mode 100644 nixos/modules/services/hardware/token2-fido-bridge.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 26a2ab83da50..fbd5719ec5f0 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -130,6 +130,8 @@
 
 - [Entropy](https://github.com/ergohaven/entropy), a configurator for programmable keyboards and input devices running Vial-QMK/RMK firmware. Available as [programs.entropy](#opt-programs.entropy.enable).
 
+- [token2-fido-bridge](https://github.com/token2/token2-fido-bridge), use smartcards as FIDO2/WebAuthn keys (PC/SC to USB-HID bridge). Available as [services.token2-fido-bridge](#opt-services.token2-fido-bridge.enable).
+
 - [Kvrocks](https://kvrocks.apache.org/), a distributed key value NoSQL database compatible with the Redis protocol. Available as [services.kvrocks](#opt-services.kvrocks.enable).
 
 - [kvrocks_exporter](https://github.com/RocksLabs/kvrocks_exporter), a Prometheus exporter for Kvrocks metrics. Available as [services.prometheus.exporters.kvrocks](#opt-services.prometheus.exporters.kvrocks.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 141722e2e2d7..cf795d7f85c9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -742,6 +742,7 @@
   ./services/hardware/thinkfan.nix
   ./services/hardware/throttled.nix
   ./services/hardware/tlp.nix
+  ./services/hardware/token2-fido-bridge.nix
   ./services/hardware/trezord.nix
   ./services/hardware/triggerhappy.nix
   ./services/hardware/tuned.nix
diff --git a/nixos/modules/services/hardware/token2-fido-bridge.nix b/nixos/modules/services/hardware/token2-fido-bridge.nix
new file mode 100644
index 000000000000..22bf613f6c85
--- /dev/null
+++ b/nixos/modules/services/hardware/token2-fido-bridge.nix
@@ -0,0 +1,60 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.token2-fido-bridge;
+in
+{
+  options.services.token2-fido-bridge = {
+    enable = lib.mkEnableOption "FIDO2 PC/SC to USB-HID bridge (WebAuthn for smartcards)";
+
+    package = (lib.mkPackageOption pkgs "token2-fido-bridge" { }) // {
+      default = pkgs.token2-fido-bridge;
+      defaultText = lib.literalExpression "pkgs.token2-fido-bridge";
+    };
+
+    settings = {
+      vendorId = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "0x349E";
+        description = "USB vendor ID";
+      };
+
+      productId = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "0x0001";
+        description = "USB product ID";
+      };
+
+      deviceName = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "My Virtual Key";
+        description = "Device name";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    systemd.packages = [ cfg.package ];
+
+    services.udev.packages = [ cfg.package ];
+
+    systemd.services.token2-fido-bridge = {
+      environment = {
+        FIDO2_BRIDGE_VID = cfg.settings.vendorId;
+        FIDO2_BRIDGE_PID = cfg.settings.productId;
+        FIDO2_BRIDGE_NAME = cfg.settings.deviceName;
+      };
+      # have to define again because [Install] in included file not honored
+      # https://github.com/NixOS/nixpkgs/issues/81138
+      wantedBy = [ "multi-user.target" ];
+    };
+  };
+}
