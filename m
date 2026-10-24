From: "William Phetsinorath" <william.phetsinorath@shikanime.studio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/amd-npu: init
Date: Sat, 24 Oct 2026 20:31:53 +0000
Message-ID: <578489.patch.d8e4aaaddbc2@nixpkgs.nixlore.dev>
In-Reply-To: <578489@nixpkgs.nixlore.dev>
References: <578489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578489/commits/d8e4aaaddbc2bc6fe4f5fb59fe08b61d81998cf9
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a minimal hardware module for the AMD Ryzen AI NPU (XDNA): load the
in-kernel amdxdna driver, install the combined XRT + XDNA plugin userspace,
a udev rule granting the video group access to /dev/accel*, and unlimited
memlock for NPU buffer allocation.

Waits on the xrt package (#513841).
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/hardware/amd-npu.nix            | 39 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 3 files changed, 42 insertions(+)
 create mode 100644 nixos/modules/hardware/amd-npu.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 034b4a9dfd62..98880ece3479 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -22,6 +22,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [AMD Ryzen AI NPU](https://github.com/amd/xdna-driver), the XDNA neural processing unit on Ryzen AI processors. Loads the in-kernel `amdxdna` driver and installs the XRT userspace. Available as [hardware.amd-npu](#opt-hardware.amd-npu.enable).
+
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
 - [Moonlight Qt](https://moonlight-stream.org/), a client for playing your PC games on almost any device. Available as [programs.moonlight-qt](#opt-programs.moonlight-qt.enable).
diff --git a/nixos/modules/hardware/amd-npu.nix b/nixos/modules/hardware/amd-npu.nix
new file mode 100644
index 000000000000..edfd5a70afbb
--- /dev/null
+++ b/nixos/modules/hardware/amd-npu.nix
@@ -0,0 +1,39 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    ;
+
+  cfg = config.hardware.amd-npu;
+in
+{
+  options.hardware.amd-npu = {
+    enable = mkEnableOption "AMD Ryzen AI NPU (XDNA), the in-kernel amdxdna driver and XRT userspace";
+  };
+
+  config = mkIf cfg.enable {
+    boot.kernelModules = [ "amdxdna" ];
+
+    environment.systemPackages = [ pkgs.xrt.xdna ];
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
index d02c711b11bd..7093798affb7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -52,6 +52,7 @@
   ./hardware/acpilight.nix
   ./hardware/all-firmware.nix
   ./hardware/all-hardware.nix
+  ./hardware/amd-npu.nix
   ./hardware/apple-touchbar.nix
   ./hardware/bladeRF.nix
   ./hardware/brillo.nix
