From: "Niko Klanecek" <niko@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-image: add amazonImage.registerImage options
Date: Fri, 17 Apr 2026 13:45:00 +0000
Message-ID: <510909.patch.f3dc7f771b46@nixpkgs.nixlore.dev>
In-Reply-To: <510909@nixpkgs.nixlore.dev>
References: <510909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510909/commits/f3dc7f771b46a298e7a6c1cb066ce654f4357abf
X-GitHub-Login: nkk0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a declarative registerImage option surface to the EC2 AMI builder so
the full RegisterImage API body is emitted in image-info.json. This
moves registration policy out of the upload tooling and into the NixOS
module where the image is defined.

Previous defaults are preserved for newly built images. The companion
upload-ami change requires this key, so this must land first.

- Architecture and BootMode derived from build platform with assertions
- VirtualizationType fixed to HVM (readOnly)
- TpmSupport requires BootMode == "uefi" (assertion)
- Ebs submodule exposes VolumeType (str, default gp3)
- Both ext and ZFS postVM emitters updated
- JSON passed to jq via lib.escapeShellArg
---
 .../maintainers/scripts/ec2/amazon-image.nix  | 122 ++++++++++++++++++
 1 file changed, 122 insertions(+)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index e117b1d28d52..83c719852ca1 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -15,6 +15,14 @@ let
   inherit (lib.options) literalExpression;
   cfg = config.amazonImage;
   amiBootMode = if config.ec2.efi then "uefi" else "legacy-bios";
+  amiArch =
+    {
+      "aarch64-linux" = "arm64";
+      "x86_64-linux" = "x86_64";
+    }
+    .${pkgs.stdenv.hostPlatform.system}
+      or (throw "Unsupported system for AMI architecture: ${pkgs.stdenv.hostPlatform.system}");
+  registerImageJSON = builtins.toJSON cfg.registerImage;
 in
 {
   imports = [
@@ -69,6 +77,92 @@ in
       default = "vpc";
       description = "The image format to output";
     };
+
+    registerImage = {
+      Architecture = mkOption {
+        type = types.enum [
+          "x86_64"
+          "arm64"
+        ];
+        default = amiArch;
+        description = "The architecture of the AMI.";
+      };
+
+      BootMode = mkOption {
+        type = types.enum [
+          "legacy-bios"
+          "uefi"
+        ];
+        default = amiBootMode;
+        description = "The boot mode for the AMI. Must match the builder's boot mode derived from `ec2.efi`.";
+      };
+
+      RootDeviceName = mkOption {
+        type = types.str;
+        default = "/dev/xvda";
+        description = "The root device name.";
+      };
+
+      VirtualizationType = mkOption {
+        type = types.enum [ "hvm" ];
+        default = "hvm";
+        readOnly = true;
+        description = "The virtualization type. Fixed to HVM; non-HVM support has been dropped.";
+      };
+
+      EnaSupport = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Whether to enable Enhanced Networking (ENA).";
+      };
+
+      ImdsSupport = mkOption {
+        type = types.enum [ "v2.0" ];
+        default = "v2.0";
+        description = "The IMDS version to require.";
+      };
+
+      SriovNetSupport = mkOption {
+        type = types.enum [ "simple" ];
+        default = "simple";
+        description = "The SR-IOV network support setting.";
+      };
+
+      TpmSupport = mkOption {
+        type = types.nullOr (types.enum [ "v2.0" ]);
+        default = null;
+        description = "TPM support version, or `null` to omit.";
+      };
+
+      BlockDeviceMappings = mkOption {
+        type = types.listOf (
+          types.submodule {
+            options = {
+              DeviceName = mkOption {
+                type = types.str;
+                default = "/dev/xvda";
+                description = "The device name for the block device mapping.";
+              };
+              Ebs = mkOption {
+                type = types.submodule {
+                  options = {
+                    VolumeType = mkOption {
+                      type = types.str;
+                      default = "gp3";
+                      description = "The EBS volume type (e.g. `gp3`, `gp2`, `io1`, `io2`, `standard`).";
+                    };
+                  };
+                };
+                default = { };
+                description = "The EBS block device parameters.";
+              };
+            };
+          }
+        );
+        default = [ { } ];
+        description = "Block device mappings for the AMI.";
+      };
+    };
   };
 
   # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
@@ -80,6 +174,30 @@ in
   config.system.build.image = config.system.build.amazonImage;
   config.image.extension = if cfg.format == "vpc" then "vhd" else cfg.format;
 
+  config.assertions = [
+    {
+      assertion =
+        let
+          mappings = cfg.registerImage.BlockDeviceMappings;
+        in
+        builtins.length mappings == 1
+        && (builtins.head mappings).DeviceName == cfg.registerImage.RootDeviceName;
+      message = "amazonImage.registerImage must contain exactly one BlockDeviceMapping and its DeviceName must match RootDeviceName.";
+    }
+    {
+      assertion = cfg.registerImage.TpmSupport == null || cfg.registerImage.BootMode == "uefi";
+      message = "amazonImage.registerImage.TpmSupport requires BootMode to be \"uefi\".";
+    }
+    {
+      assertion = cfg.registerImage.BootMode == amiBootMode;
+      message = "amazonImage.registerImage.BootMode (${cfg.registerImage.BootMode}) does not match the builder's boot mode (${amiBootMode}). Set ec2.efi to change it.";
+    }
+    {
+      assertion = cfg.registerImage.Architecture == amiArch;
+      message = "amazonImage.registerImage.Architecture (${cfg.registerImage.Architecture}) does not match the builder's architecture (${amiArch}).";
+    }
+  ];
+
   config.system.build.amazonImage =
     let
       configFile = pkgs.writeText "configuration.nix" ''
@@ -137,6 +255,7 @@ in
             --arg boot_mode "${amiBootMode}" \
             --arg root "$rootDisk" \
             --arg boot "$bootDisk" \
+            --argjson register_image ${lib.escapeShellArg registerImageJSON} \
            '{}
              | .label = $system_version
              | .boot_mode = $boot_mode
@@ -145,6 +264,7 @@ in
              | .disks.boot.file = $boot
              | .disks.root.logical_bytes = $root_logical_bytes
              | .disks.root.file = $root
+             | .registerImage = $register_image
              ' > $out/nix-support/image-info.json
         '';
       };
@@ -176,6 +296,7 @@ in
             --arg logical_bytes "$(${pkgs.qemu_kvm}/bin/qemu-img info --output json "$diskImage" | ${pkgs.jq}/bin/jq '."virtual-size"')" \
             --arg boot_mode "${amiBootMode}" \
             --arg file "$diskImage" \
+            --argjson register_image ${lib.escapeShellArg registerImageJSON} \
              '{}
              | .label = $system_version
              | .boot_mode = $boot_mode
@@ -184,6 +305,7 @@ in
              | .file = $file
              | .disks.root.logical_bytes = $logical_bytes
              | .disks.root.file = $file
+             | .registerImage = $register_image
              ' > $out/nix-support/image-info.json
         '';
       };
