From: "William Phetsinorath" <william.phetsinorath@shikanime.studio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/amd-npu: align with the hardware.cpu option design
Date: Sat, 24 Oct 2026 20:31:55 +0000
Message-ID: <578489.patch.39162350325d@nixpkgs.nixlore.dev>
In-Reply-To: <578489@nixpkgs.nixlore.dev>
References: <578489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578489/commits/39162350325db55041ea2905ab0298ecb86df96a
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mirror hardware.cpu.intel.npu (intel-npu.nix): nest under
hardware.cpu.amd.npu, colocate the module in hardware/cpu/, use
mkPackageOption with the attrpath form, and drop the defaultText that
mkPackageOption generates.
---
 .../manual/release-notes/rl-2611.section.md   |  2 +-
 nixos/modules/hardware/amd-npu.nix            | 56 -------------------
 nixos/modules/hardware/cpu/amd-npu.nix        | 45 +++++++++++++++
 nixos/modules/module-list.nix                 |  2 +-
 4 files changed, 47 insertions(+), 58 deletions(-)
 delete mode 100644 nixos/modules/hardware/amd-npu.nix
 create mode 100644 nixos/modules/hardware/cpu/amd-npu.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 98880ece3479..98223cb03bc5 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -22,7 +22,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- [AMD Ryzen AI NPU](https://github.com/amd/xdna-driver), the XDNA neural processing unit on Ryzen AI processors. Loads the in-kernel `amdxdna` driver and installs the XRT userspace. Available as [hardware.amd-npu](#opt-hardware.amd-npu.enable).
+- [AMD Ryzen AI NPU](https://github.com/amd/xdna-driver), the XDNA neural processing unit on Ryzen AI processors. Loads the in-kernel `amdxdna` driver and installs the XRT userspace. Available as [hardware.cpu.amd.npu](#opt-hardware.cpu.amd.npu.enable).
 
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
diff --git a/nixos/modules/hardware/amd-npu.nix b/nixos/modules/hardware/amd-npu.nix
deleted file mode 100644
index 125328cc9ee9..000000000000
--- a/nixos/modules/hardware/amd-npu.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  inherit (lib)
-    mkEnableOption
-    mkIf
-    mkOption
-    ;
-
-  cfg = config.hardware.amd-npu;
-in
-{
-  options.hardware.amd-npu = {
-    enable = mkEnableOption "AMD Ryzen AI NPU (XDNA), the in-kernel amdxdna driver and XRT userspace";
-
-    package = mkOption {
-      type = lib.types.package;
-      default = pkgs.xrt.xdna;
-      defaultText = lib.literalExpression "pkgs.xrt.xdna";
-      description = ''
-        XRT package with the AMD XDNA plugin to use.
-      '';
-    };
-  };
-
-  config = mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.14";
-        message = "hardware.amd-npu requires kernel 6.14 or later for the in-tree amdxdna driver.";
-      }
-    ];
-
-    boot.kernelModules = [ "amdxdna" ];
-
-    environment.systemPackages = [ cfg.package ];
-
-    services.udev.extraRules = ''
-      KERNEL=="accel*", SUBSYSTEM=="misc", ATTRS{driver}=="amdxdna", GROUP="video", MODE="0660"
-    '';
-
-    security.pam.loginLimits = [
-      {
-        domain = "@video";
-        type = "-";
-        item = "memlock";
-        value = "unlimited";
-      }
-    ];
-  };
-}
diff --git a/nixos/modules/hardware/cpu/amd-npu.nix b/nixos/modules/hardware/cpu/amd-npu.nix
new file mode 100644
index 000000000000..b45b087f7b46
--- /dev/null
+++ b/nixos/modules/hardware/cpu/amd-npu.nix
@@ -0,0 +1,45 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.hardware.cpu.amd.npu;
+in
+{
+  options = {
+    hardware.cpu.amd.npu = {
+      enable = lib.mkEnableOption "AMD NPU support";
+
+      package = lib.mkPackageOption pkgs [ "xrt" "xdna" ] { };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.14";
+        message = "hardware.cpu.amd.npu requires kernel 6.14 or later for the in-tree amdxdna driver.";
+      }
+    ];
+
+    boot.kernelModules = [ "amdxdna" ];
+
+    environment.systemPackages = [ cfg.package ];
+
+    services.udev.extraRules = ''
+      KERNEL=="accel*", SUBSYSTEM=="misc", ATTRS{driver}=="amdxdna", GROUP="video", MODE="0660"
+    '';
+
+    security.pam.loginLimits = [
+      {
+        domain = "@video";
+        type = "-";
+        item = "memlock";
+        value = "unlimited";
+      }
+    ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7093798affb7..307979e48a08 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -52,7 +52,6 @@
   ./hardware/acpilight.nix
   ./hardware/all-firmware.nix
   ./hardware/all-hardware.nix
-  ./hardware/amd-npu.nix
   ./hardware/apple-touchbar.nix
   ./hardware/bladeRF.nix
   ./hardware/brillo.nix
@@ -60,6 +59,7 @@
   ./hardware/coral.nix
   ./hardware/corectrl.nix
   ./hardware/cpu/amd-microcode.nix
+  ./hardware/cpu/amd-npu.nix
   ./hardware/cpu/amd-ryzen-smu.nix
   ./hardware/cpu/amd-sev.nix
   ./hardware/cpu/intel-microcode.nix
