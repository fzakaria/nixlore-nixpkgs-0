From: "aoli-al" <aoli.al@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/hardware.ipu7: init
Date: Wed, 15 Jul 2026 05:37:23 +0000
Message-ID: <542085.patch.90f018f31dd6@nixpkgs.nixlore.dev>
In-Reply-To: <542085@nixpkgs.nixlore.dev>
References: <542085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542085/commits/90f018f31dd63d192e1e30015a73f5f056839c7c
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Ao Li <aoli.al@hotmail.com>
Co-Authored-By: Atlas Yu <pseudoc@163.com>
---
 nixos/modules/hardware/video/webcam/ipu7.nix | 83 ++++++++++++++++++++
 nixos/modules/module-list.nix                |  1 +
 2 files changed, 84 insertions(+)
 create mode 100644 nixos/modules/hardware/video/webcam/ipu7.nix

diff --git a/nixos/modules/hardware/video/webcam/ipu7.nix b/nixos/modules/hardware/video/webcam/ipu7.nix
new file mode 100644
index 000000000000..f3d5136bb3b5
--- /dev/null
+++ b/nixos/modules/hardware/video/webcam/ipu7.nix
@@ -0,0 +1,83 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+
+  inherit (lib)
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkOption
+    optional
+    types
+    ;
+
+  cfg = config.hardware.ipu7;
+
+in
+{
+
+  options.hardware.ipu7 = {
+
+    enable = mkEnableOption "support for Intel IPU7/MIPI cameras";
+
+    platform = mkOption {
+      type = types.enum [
+        "ipu7x"
+        "ipu75xa"
+      ];
+      description = ''
+        Choose the version for your hardware platform. The IPU reports which one
+        it is through its PCI ID, visible as the Multimedia controller in lspci.
+
+        - ipu7x (Lunar Lake, PCI 8086:645d)
+          Sensor list: https://github.com/intel/ipu7-camera-hal/tree/main/config/linux/ipu7x/sensors
+        - ipu75xa (Panther Lake, PCI 8086:b05d)
+          Sensor list: https://github.com/intel/ipu7-camera-hal/tree/main/config/linux/ipu75xa/sensors
+      '';
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    # Kernels >= 6.17 ship an IPU7 core and ISys in drivers/staging/media/ipu7,
+    # but no PSys, so they cannot drive the hardware ISP that the camera HAL
+    # needs. ipu7-drivers supplies just the PSys module (intel-ipu7-psys), which
+    # has no in-tree counterpart, and links it against the in-tree core and ISys
+    # that already enumerate the sensor.
+    boot.extraModulePackages = with config.boot.kernelPackages; [
+      ipu7-drivers
+    ];
+
+    hardware.firmware = with pkgs; [
+      ipu7-camera-bins
+      ivsc-firmware
+    ];
+
+    services.udev.extraRules = ''
+      SUBSYSTEM=="intel-ipu7-psys", MODE="0660", GROUP="video"
+    '';
+
+    services.v4l2-relayd.instances.ipu7 = {
+      enable = mkDefault true;
+
+      cardLabel = mkDefault "Intel MIPI Camera";
+
+      extraPackages =
+        with pkgs.gst_all_1;
+        optional (cfg.platform == "ipu7x") icamerasrc-ipu7x
+        ++ optional (cfg.platform == "ipu75xa") icamerasrc-ipu75xa;
+
+      input = {
+        pipeline = "icamerasrc";
+        # REVIEW from https://edc.intel.com/content/www/us/en/secure/design/confidential/products/platforms/details/lunar-lake-mx/core-ultra-200v-series-processors-datasheet-volume-1-of-2/camera-integrated-isp/
+        # Output Formats - NV12, NV16, I420, M420, YUY2, YUYV, P010, P016
+        format = "NV12";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 79d0b3c8ffd1..f32749525200 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -130,6 +130,7 @@
   ./hardware/video/virtualbox.nix
   ./hardware/video/webcam/facetimehd.nix
   ./hardware/video/webcam/ipu6.nix
+  ./hardware/video/webcam/ipu7.nix
   ./hardware/wooting.nix
   ./hardware/xone.nix
   ./hardware/xpad-noone.nix
