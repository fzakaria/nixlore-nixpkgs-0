From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireless: add support for setting wireless regdom
Date: Sat, 06 Jun 2026 19:08:50 +0000
Message-ID: <528908.patch.be1075e266f8@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908/commits/be1075e266f8fa376c92e22c0b4c16deaeac31ee
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #25378
---
 nixos/modules/hardware/wireless.nix | 39 +++++++++++++++++++++++++++++
 nixos/modules/module-list.nix       |  1 +
 2 files changed, 40 insertions(+)
 create mode 100644 nixos/modules/hardware/wireless.nix

diff --git a/nixos/modules/hardware/wireless.nix b/nixos/modules/hardware/wireless.nix
new file mode 100644
index 000000000000..c2a4ef827789
--- /dev/null
+++ b/nixos/modules/hardware/wireless.nix
@@ -0,0 +1,39 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+with lib;
+let
+  cfg = config.hardware.wireless;
+
+  setWirelessRegdom = pkgs.writeScript "set-wireless-regdom" ''
+    #!/bin/sh
+    ${lib.getExe pkgs.iw} reg set ${cfg.regulatoryDomain}
+  '';
+
+  udevRule = pkgs.writeTextFile {
+    name = "regdom-udev-rule";
+    text = ''
+      # Set wireless regulatory domain at device creation
+
+      ACTION=="add", SUBSYSTEM=="module", DEVPATH=="/module/cfg80211", RUN+="${setWirelessRegdom}"
+    '';
+    destination = "/lib/udev/rules.d/85-regulatory.rules";
+  };
+in
+{
+  options.hardware.wireless = {
+    regulatoryDomain = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = "DE";
+      description = "Set the wireless regulatory domain";
+    };
+  };
+  config = mkIf (cfg.regulatoryDomain != null) {
+    services.udev.packages = [ udevRule ];
+    hardware.wirelessRegulatoryDatabase = true;
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e54775639040..5f9ce6b25b63 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -129,6 +129,7 @@
   ./hardware/video/virtualbox.nix
   ./hardware/video/webcam/facetimehd.nix
   ./hardware/video/webcam/ipu6.nix
+  ./hardware/wireless.nix
   ./hardware/wooting.nix
   ./hardware/xone.nix
   ./hardware/xpad-noone.nix
