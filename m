From: "William Phetsinorath" <william.phetsinorath@shikanime.studio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/amd-npu: follow module API conventions
Date: Sat, 24 Oct 2026 20:31:54 +0000
Message-ID: <578489.patch.c50dfa505a04@nixpkgs.nixlore.dev>
In-Reply-To: <578489@nixpkgs.nixlore.dev>
References: <578489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578489/commits/c50dfa505a04c6452c64b86c3f9a82bd3be70e19
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a package option (defaultText via literalExpression, saleae-logic
shape) and a kernel version assertion using the versionAtLeast idiom
(bcachefs precedent) — the in-tree amdxdna driver needs 6.14+.
---
 nixos/modules/hardware/amd-npu.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/amd-npu.nix b/nixos/modules/hardware/amd-npu.nix
index edfd5a70afbb..125328cc9ee9 100644
--- a/nixos/modules/hardware/amd-npu.nix
+++ b/nixos/modules/hardware/amd-npu.nix
@@ -9,6 +9,7 @@ let
   inherit (lib)
     mkEnableOption
     mkIf
+    mkOption
     ;
 
   cfg = config.hardware.amd-npu;
@@ -16,12 +17,28 @@ in
 {
   options.hardware.amd-npu = {
     enable = mkEnableOption "AMD Ryzen AI NPU (XDNA), the in-kernel amdxdna driver and XRT userspace";
+
+    package = mkOption {
+      type = lib.types.package;
+      default = pkgs.xrt.xdna;
+      defaultText = lib.literalExpression "pkgs.xrt.xdna";
+      description = ''
+        XRT package with the AMD XDNA plugin to use.
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.14";
+        message = "hardware.amd-npu requires kernel 6.14 or later for the in-tree amdxdna driver.";
+      }
+    ];
+
     boot.kernelModules = [ "amdxdna" ];
 
-    environment.systemPackages = [ pkgs.xrt.xdna ];
+    environment.systemPackages = [ cfg.package ];
 
     services.udev.extraRules = ''
       KERNEL=="accel*", SUBSYSTEM=="misc", ATTRS{driver}=="amdxdna", GROUP="video", MODE="0660"
