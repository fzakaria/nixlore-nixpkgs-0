From: "Lowis" <l12raptor@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/slimbook-drivers: init
Date: Wed, 02 Sep 2026 23:56:29 +0000
Message-ID: <559326.patch.adb3fd166cd9@nixpkgs.nixlore.dev>
In-Reply-To: <559326@nixpkgs.nixlore.dev>
References: <559326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559326/commits/adb3fd166cd96ed4f94291c6f813f8f9a76e411c
X-GitHub-Login: L12Raptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/slimbook-drivers.nix | 24 +++++++++++++++++++++
 nixos/modules/module-list.nix               |  1 +
 2 files changed, 25 insertions(+)
 create mode 100644 nixos/modules/hardware/slimbook-drivers.nix

diff --git a/nixos/modules/hardware/slimbook-drivers.nix b/nixos/modules/hardware/slimbook-drivers.nix
new file mode 100644
index 000000000000..96a4404193b0
--- /dev/null
+++ b/nixos/modules/hardware/slimbook-drivers.nix
@@ -0,0 +1,24 @@
+{
+  config,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.hardware.slimbook-drivers;
+  slimbook_qc71_laptop = config.boot.kernelPackages.slimbook_qc71_laptop;
+in
+{
+  options.hardware.slimbook-drivers = {
+    enable = lib.mkEnableOption "Linux kernel platform driver for QC71 based Slimbook laptops";
+    enableBatteryChargeLimit = lib.mkEnableOption "battery charge limit for QC71 based Slimbook laptops";
+  };
+
+  config = lib.mkIf cfg.enable {
+    boot.extraModulePackages = [ slimbook_qc71_laptop ];
+    boot.kernelModules = [ "qc71_laptop" ];
+    boot.extraModprobeConfig = lib.mkIf cfg.enableBatteryChargeLimit ''
+      options qc71_laptop show_charge_limit=true
+    '';
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6ac0a1b5d255..06c244249ad9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -111,6 +111,7 @@
   ./hardware/sensor/hddtemp.nix
   ./hardware/sensor/iio.nix
   ./hardware/sheep-net.nix
+  ./hardware/slimbook-drivers.nix
   ./hardware/steam-hardware.nix
   ./hardware/system-76.nix
   ./hardware/tenstorrent.nix
