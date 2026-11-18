From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/amazon-image: size the image to its contents
Date: Wed, 18 Nov 2026 02:37:01 +0000
Message-ID: <589731.patch.f848f01ac241@nixpkgs.nixlore.dev>
In-Reply-To: <589731@nixpkgs.nixlore.dev>
References: <589731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589731/commits/f848f01ac24144ad11c076f37ed26f0f91bcc689
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 512 MiB padding would round the default root volume up to 5 GiB.
The root volume in amazonImage.registerImage gives instances room to
grow instead.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/doc/manual/release-notes/rl-2611.section.md |  2 +-
 nixos/maintainers/scripts/ec2/amazon-image.nix    | 10 +---------
 nixos/tests/ec2-image.nix                         |  4 +++-
 3 files changed, 5 insertions(+), 11 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3d69283f874f..e310e18610d0 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -597,7 +597,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- systemd-repart now builds the Amazon EC2 image, and the kernels live on a 1 GiB EFI system partition mounted at `/boot`. On x86_64 the image boots with both UEFI and legacy BIOS through Limine and uses the `uefi-preferred` boot mode. The new [`ec2.bootMode`](#opt-ec2.bootMode) option selects the boot mode. With `"uefi"`, the default on aarch64, the image uses systemd-boot instead. Existing instances keep their boot loader and boot mode. The new `amazonImage.registerImage` option holds the RegisterImage arguments that AMI uploaders such as [NixOS/amis](https://github.com/NixOS/amis) use, for example the root volume size or NitroTPM support.
+- systemd-repart now builds the Amazon EC2 image, and the kernels live on a 1 GiB EFI system partition mounted at `/boot`. On x86_64 the image boots with both UEFI and legacy BIOS through Limine and uses the `uefi-preferred` boot mode. The new [`ec2.bootMode`](#opt-ec2.bootMode) option selects the boot mode. With `"uefi"`, the default on aarch64, the image uses systemd-boot instead. Existing instances keep their boot loader and boot mode. The new `amazonImage.registerImage` option holds the RegisterImage arguments that AMI uploaders such as [NixOS/amis](https://github.com/NixOS/amis) use, for example the root volume size or NitroTPM support. The image is now sized to its contents instead of a fixed 4 GiB. The root volume in `amazonImage.registerImage` stays 4 GiB by default.
 
 - [services.immich-public-proxy](#opt-services.immich-public-proxy.enable) can now run the optional upload service, which lets visitors of a shared link send photos and videos into it, with [services.immich-public-proxy.upload.enable](#opt-services.immich-public-proxy.upload.enable).
 
diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 4c8280a8b807..e49191bbcb1b 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -334,10 +334,6 @@ in
   };
 
   config = {
-    # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
-    # to avoid breaking existing configs using that.
-    virtualisation.diskSize = lib.mkOverride 1490 (4 * 1024);
-
     system.nixos.tags = [ "amazon" ];
     system.build.image = config.system.build.amazonImage;
     image.extension = if cfg.format == "vpc" then "vhd" else cfg.format;
@@ -413,11 +409,7 @@ in
             Format = config.fileSystems."/".fsType;
             Label = "nixos";
           }
-          // lib.optionalAttrs autoSize {
-            Minimize = "guess";
-            # Free space for the root partition to grow into on first boot.
-            PaddingMinBytes = "512M";
-          };
+          // lib.optionalAttrs autoSize { Minimize = "guess"; };
         };
       };
     };
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index 15e85eb98c6a..f0906d1e70ed 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -329,7 +329,9 @@ in
               machine.succeed("test -d /sys/firmware/efi")
               machine.succeed("findmnt ${imageCfg.boot.loader.efi.efiSysMountPoint}")
               machine.succeed("test $(stat -c %a ${imageCfg.boot.loader.efi.efiSysMountPoint}) = 700")
-              machine.succeed("findmnt / -o SIZE -n | grep -E '[0-9]+G'")
+              # The test resizes the disk to 10G, so the root file system must grow past the image.
+              root_bytes = int(machine.succeed("findmnt / -n -b -o SIZE"))
+              assert root_bytes > 8 * 1024**3, f"root file system did not grow: {root_bytes} bytes"
 
           with subtest("Image metadata"):
               nix_support = "${imageCfg.system.build.amazonImage}/nix-support"
