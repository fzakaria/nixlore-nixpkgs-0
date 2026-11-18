From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/amazon-image: add amazonImage.registerImage
Date: Wed, 18 Nov 2026 02:37:00 +0000
Message-ID: <589731.patch.ac67afc759d9@nixpkgs.nixlore.dev>
In-Reply-To: <589731@nixpkgs.nixlore.dev>
References: <589731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589731/commits/ac67afc759d9aa572f85077deb421717ebfca6e5
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It mirrors RegisterImage, so uploaders can pass register-image.json
through after adding the name, snapshot and tags.

Assisted-by: Claude:claude-opus-5-5
---
 .../manual/release-notes/rl-2611.section.md   |   2 +-
 .../maintainers/scripts/ec2/amazon-image.nix  | 118 +++++++++++++++++-
 nixos/tests/ec2-image.nix                     |  36 ++++++
 3 files changed, 154 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 1b7f1704454f..3d69283f874f 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -597,7 +597,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- systemd-repart now builds the Amazon EC2 image, and the kernels live on a 1 GiB EFI system partition mounted at `/boot`. On x86_64 the image boots with both UEFI and legacy BIOS through Limine and uses the `uefi-preferred` boot mode. The new [`ec2.bootMode`](#opt-ec2.bootMode) option selects the boot mode. With `"uefi"`, the default on aarch64, the image uses systemd-boot instead. Existing instances keep their boot loader and boot mode.
+- systemd-repart now builds the Amazon EC2 image, and the kernels live on a 1 GiB EFI system partition mounted at `/boot`. On x86_64 the image boots with both UEFI and legacy BIOS through Limine and uses the `uefi-preferred` boot mode. The new [`ec2.bootMode`](#opt-ec2.bootMode) option selects the boot mode. With `"uefi"`, the default on aarch64, the image uses systemd-boot instead. Existing instances keep their boot loader and boot mode. The new `amazonImage.registerImage` option holds the RegisterImage arguments that AMI uploaders such as [NixOS/amis](https://github.com/NixOS/amis) use, for example the root volume size or NitroTPM support.
 
 - [services.immich-public-proxy](#opt-services.immich-public-proxy.enable) can now run the optional upload service, which lets visitors of a shared link send photos and videos into it, with [services.immich-public-proxy.upload.enable](#opt-services.immich-public-proxy.upload.enable).
 
diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 69a488d78d2f..4c8280a8b807 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -17,6 +17,7 @@ let
     ;
   inherit (lib.options) literalExpression;
   cfg = config.amazonImage;
+  jsonFormat = pkgs.formats.json { };
   inherit (config.ec2) bootMode;
   inherit (config.boot.loader) efi limine;
   systemdBoot = config.boot.loader.systemd-boot.enable;
@@ -149,10 +150,12 @@ let
       }
       echo "file ${cfg.format} $image" >> "$out/nix-support/hydra-build-products"
 
+      logicalBytes=$(qemu-img info --output json "$image" | jq '."virtual-size"')
+      # logical_bytes stays a string in image-info.json for compatibility.
       jq -n \
         --arg system_version ${lib.escapeShellArg config.system.nixos.version} \
         --arg system ${lib.escapeShellArg pkgs.stdenv.hostPlatform.system} \
-        --arg logical_bytes "$(qemu-img info --output json "$image" | jq '."virtual-size"')" \
+        --arg logical_bytes "$logicalBytes" \
         --arg boot_mode "${bootMode}" \
         --arg file "$image" \
         '{}
@@ -165,6 +168,17 @@ let
          | .disks.root.file = $file
          ' > "$out/nix-support/image-info.json"
 
+      # RegisterImage rejects a root volume smaller than the snapshot.
+      jq --argjson logical_bytes "$logicalBytes" '
+        ($logical_bytes / (1024 * 1024 * 1024) | ceil) as $image_gib
+        | .RootDeviceName as $root
+        | .BlockDeviceMappings |= map(
+            if .DeviceName == $root then .Ebs.VolumeSize |= ([., $image_gib] | max) else . end
+          )
+        | del(.. | nulls)
+        ' ${jsonFormat.generate "register-image.json" cfg.registerImage} \
+        > "$out/nix-support/register-image.json"
+
       runHook postInstall
     '';
   });
@@ -234,6 +248,89 @@ in
       default = "vpc";
       description = "The image format to output";
     };
+
+    registerImage = mkOption {
+      type = types.submodule (
+        { config, ... }:
+        {
+          freeformType = jsonFormat.type;
+          options = {
+            RootDeviceName = mkOption {
+              type = types.str;
+              default = "/dev/xvda";
+              description = "Device name of the root volume.";
+            };
+
+            BlockDeviceMappings = mkOption {
+              type = types.listOf jsonFormat.type;
+              default = [
+                {
+                  DeviceName = config.RootDeviceName;
+                  Ebs = {
+                    VolumeType = "gp3";
+                    VolumeSize = 4;
+                  };
+                }
+              ];
+              defaultText = literalExpression ''
+                [
+                  {
+                    DeviceName = config.amazonImage.registerImage.RootDeviceName;
+                    Ebs = {
+                      VolumeType = "gp3";
+                      VolumeSize = 4;
+                    };
+                  }
+                ]
+              '';
+              description = ''
+                Volumes of instances launched from the AMI. The uploader attaches the
+                image's snapshot to the mapping for `RootDeviceName`, whose
+                `Ebs.VolumeSize` in GiB is raised to fit the image.
+              '';
+            };
+
+            ImdsSupport = mkOption {
+              type = types.nullOr (types.enum [ "v2.0" ]);
+              default = "v2.0";
+              description = "Set to `null` to let instances also use IMDSv1.";
+            };
+
+            TpmSupport = mkOption {
+              type = types.nullOr (types.enum [ "v2.0" ]);
+              default = null;
+              description = ''
+                Set to `"v2.0"` to give instances a NitroTPM. Requires
+                `ec2.bootMode = "uefi"` or `"uefi-preferred"`.
+              '';
+            };
+          };
+        }
+      );
+      default = { };
+      description = ''
+        Arguments to [RegisterImage](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_RegisterImage.html)
+        for AMI uploaders such as [NixOS/amis](https://github.com/NixOS/amis),
+        written to {file}`nix-support/register-image.json`. The uploader adds
+        `Name`, the image's snapshot and tags. The module sets `Architecture`,
+        `BootMode`, `VirtualizationType`, `EnaSupport` and `SriovNetSupport` to
+        match the image. `null` leaves an argument out.
+      '';
+      example = literalExpression ''
+        {
+          TpmSupport = "v2.0";
+          BlockDeviceMappings = [
+            {
+              DeviceName = "/dev/xvda";
+              Ebs = {
+                VolumeType = "gp3";
+                VolumeSize = 8;
+              };
+            }
+          ];
+        }
+      '';
+    };
   };
 
   config = {
@@ -255,8 +352,27 @@ in
         assertion = systemdBoot || limine.enable;
         message = "The Amazon image boots with systemd-boot or Limine.";
       }
+      {
+        assertion = cfg.registerImage.TpmSupport != null -> bootMode != "legacy-bios";
+        message = "amazonImage.registerImage.TpmSupport requires ec2.bootMode = \"uefi\" or \"uefi-preferred\".";
+      }
+      {
+        assertion =
+          lib.count (
+            mapping: (mapping.DeviceName or null) == cfg.registerImage.RootDeviceName
+          ) cfg.registerImage.BlockDeviceMappings == 1;
+        message = "amazonImage.registerImage.BlockDeviceMappings needs exactly one mapping for RootDeviceName.";
+      }
     ];
 
+    amazonImage.registerImage = {
+      Architecture = pkgs.stdenv.hostPlatform.linuxArch;
+      BootMode = bootMode;
+      VirtualizationType = "hvm";
+      EnaSupport = true;
+      SriovNetSupport = "simple";
+    };
+
     ec2.bootMode = mkDefault (if config.ec2.efi then "uefi" else "uefi-preferred");
     # systemd-boot can't boot legacy BIOS.
     boot.loader.systemd-boot.enable = mkDefault (bootMode == "uefi");
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index 286b8b517aba..15e85eb98c6a 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -26,6 +26,19 @@ let
         ../modules/profiles/qemu-guest.nix
         {
           ec2.bootMode = lib.mkIf (bootMode != null) bootMode;
+          amazonImage.registerImage = lib.mkIf (bootMode == "uefi") {
+            TpmSupport = "v2.0";
+            # Smaller than the image, so register-image.json has to raise it.
+            BlockDeviceMappings = [
+              {
+                DeviceName = "/dev/xvda";
+                Ebs = {
+                  VolumeType = "gp3";
+                  VolumeSize = 1;
+                };
+              }
+            ];
+          };
           # The default variant already covers the channel.
           nix.channel.enable = bootMode != "uefi";
           amazonImage.format = "qcow2";
@@ -67,6 +80,11 @@ let
   # Hashing the store takes a while, so one variant covers it.
   verifyFlags = lib.optionalString (bootMode == "uefi") " --check-contents";
 
+  registerImage = imageCfg.amazonImage.registerImage;
+  expectedRegisterImage = lib.filterAttrs (
+    name: value: value != null && name != "BlockDeviceMappings"
+  ) registerImage;
+
 in
 {
   _module.args.bootMode = lib.mkDefault null;
@@ -100,6 +118,7 @@ in
   testScript =
     { nodes, ... }:
     ''
+      import json
       import os
       import re
       import subprocess
@@ -312,6 +331,23 @@ in
               machine.succeed("test $(stat -c %a ${imageCfg.boot.loader.efi.efiSysMountPoint}) = 700")
               machine.succeed("findmnt / -o SIZE -n | grep -E '[0-9]+G'")
 
+          with subtest("Image metadata"):
+              nix_support = "${imageCfg.system.build.amazonImage}/nix-support"
+              with open(f"{nix_support}/image-info.json") as f:
+                  image_info = json.load(f)
+              assert isinstance(image_info["logical_bytes"], str), image_info
+              assert image_info["disks"]["root"]["logical_bytes"] == image_info["logical_bytes"], image_info
+              with open(f"{nix_support}/register-image.json") as f:
+                  args = json.load(f)
+              expected = json.loads('${builtins.toJSON expectedRegisterImage}')
+              assert expected.items() <= args.items(), args
+              assert None not in args.values(), args
+              [root] = [m for m in args["BlockDeviceMappings"] if m["DeviceName"] == args["RootDeviceName"]]
+              size_gib = root["Ebs"]["VolumeSize"]
+              # RegisterImage rejects a root volume smaller than the snapshot.
+              assert size_gib * 1024**3 >= int(image_info["logical_bytes"]), args
+              assert size_gib >= ${toString (lib.head registerImage.BlockDeviceMappings).Ebs.VolumeSize}, args
+
           with subtest("Store paths and profiles"):
               machine.succeed("nix-store --check-validity ${imageCfg.system.build.toplevel}")
               machine.succeed("nix-store --verify${verifyFlags}")
