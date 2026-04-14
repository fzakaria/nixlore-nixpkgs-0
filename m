From: "Niko Klanecek" <niko@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/ec2: switch to UEFI + systemd-boot, drop BIOS support
Date: Tue, 14 Apr 2026 16:56:24 +0000
Message-ID: <510022.patch.f86394bc9d61@nixpkgs.nixlore.dev>
In-Reply-To: <510022@nixpkgs.nixlore.dev>
References: <510022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510022/commits/f86394bc9d6131812cc30a8c0ee84b45581cbe64
X-GitHub-Login: nkk0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EC2 images now always use UEFI with systemd-boot. Legacy BIOS boot
with GRUB is removed.

- amazon-options: remove ec2.efi option (mkRemovedOptionModule)
- amazon-image: replace GRUB config with systemd-boot
- ec2/amazon-image: hardcode amiBootMode and partitionTableType
- release notes: document the breaking change
---
 .../manual/release-notes/rl-2605.section.md   |  2 ++
 .../maintainers/scripts/ec2/amazon-image.nix  |  7 ++-----
 nixos/modules/virtualisation/amazon-image.nix | 21 +++++--------------
 .../modules/virtualisation/amazon-options.nix | 19 ++++++++---------
 4 files changed, 18 insertions(+), 31 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 576f3c6db4c4..6414977e5f5c 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -141,6 +141,8 @@
 
 - `linux-rt` kernel has been removed due to a lack of maintenance.
 
+- EC2 images now use UEFI with systemd-boot. Legacy BIOS boot with GRUB is no longer supported and the `ec2.efi` option has been removed. Existing instances booted from BIOS-based AMIs cannot be switched in-place and must be re-deployed from a new UEFI AMI. Existing UEFI instances upgrading from GRUB need to run `nixos-rebuild switch --install-bootloader` once to install systemd-boot. When registering new AMIs, pass `--boot-mode uefi` to `aws ec2 register-image`. A small number of older instance types (e.g. `t1.micro`, `m1.*`) do not support UEFI and are no longer compatible with NixOS AMIs. If you need legacy BIOS boot, set `boot.loader.grub.device` and `boot.loader.grub.efiInstallAsRemovable` yourself.
+
 - `rustic` was upgraded to `0.11.x`, which contains breaking [changes to command-line parameters and configuration file](https://rustic.cli.rs/docs/breaking_changes.html#0110).
 
 - The packages `iw` and `wirelesstools` (`iwconfig`, `iwlist`, etc.) are no longer installed implicitly if wireless networking has been enabled.
diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index e117b1d28d52..81ae1ea8959d 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -14,7 +14,7 @@ let
     ;
   inherit (lib.options) literalExpression;
   cfg = config.amazonImage;
-  amiBootMode = if config.ec2.efi then "uefi" else "legacy-bios";
+  amiBootMode = "uefi";
 in
 {
   imports = [
@@ -85,9 +85,6 @@ in
       configFile = pkgs.writeText "configuration.nix" ''
         { modulesPath, ... }: {
           imports = [ "''${modulesPath}/virtualisation/amazon-image.nix" ];
-          ${optionalString config.ec2.efi ''
-            ec2.efi = true;
-          ''}
           ${optionalString config.ec2.zfs.enable ''
             ec2.zfs.enable = true;
             networking.hostId = "${config.networking.hostId}";
@@ -162,7 +159,7 @@ in
         name = config.image.baseName;
 
         fsType = "ext4";
-        partitionTableType = if config.ec2.efi then "efi" else "legacy+gpt";
+        partitionTableType = "efi";
 
         inherit (config.virtualisation) diskSize;
 
diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index a66687e3b36e..7de907a13075 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -41,14 +41,10 @@ in
       }
     );
 
-    fileSystems."/boot" = mkIf (cfg.efi || cfg.zfs.enable) (
-      lib.mkDefault {
-        # The ZFS image uses a partition labeled ESP whether or not we're
-        # booting with EFI.
-        device = "/dev/disk/by-label/ESP";
-        fsType = "vfat";
-      }
-    );
+    fileSystems."/boot" = lib.mkDefault {
+      device = "/dev/disk/by-label/ESP";
+      fsType = "vfat";
+    };
 
     services.zfs.expandOnBoot = mkIf cfg.zfs.enable "all";
 
@@ -81,15 +77,8 @@ in
       "xen_fbfront"
     ];
 
-    boot.loader.grub.device = if cfg.efi then "nodev" else "/dev/xvda";
-    boot.loader.grub.efiSupport = cfg.efi;
-    boot.loader.grub.efiInstallAsRemovable = cfg.efi;
+    boot.loader.systemd-boot.enable = true;
     boot.loader.timeout = 1;
-    boot.loader.grub.extraConfig = ''
-      serial --unit=0 --speed=115200 --word=8 --parity=no --stop=1
-      terminal_output console serial
-      terminal_input console serial
-    '';
 
     systemd.services.fetch-ec2-metadata = {
       wantedBy = [ "multi-user.target" ];
diff --git a/nixos/modules/virtualisation/amazon-options.nix b/nixos/modules/virtualisation/amazon-options.nix
index 1e41c1324ceb..81e5c3c94003 100644
--- a/nixos/modules/virtualisation/amazon-options.nix
+++ b/nixos/modules/virtualisation/amazon-options.nix
@@ -1,13 +1,20 @@
 {
   config,
   lib,
-  pkgs,
   ...
 }:
 let
-  inherit (lib) literalExpression types;
+  inherit (lib) types;
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "ec2" "efi" ] ''
+      EC2 images now always use UEFI with systemd-boot.
+      If you need legacy BIOS boot, set boot.loader.grub.device and
+      boot.loader.grub.efiInstallAsRemovable yourself.
+    '')
+  ];
+
   options = {
     ec2 = {
       zfs = {
@@ -49,14 +56,6 @@ in
           );
         };
       };
-      efi = lib.mkOption {
-        default = pkgs.stdenv.hostPlatform.isAarch64;
-        defaultText = literalExpression "pkgs.stdenv.hostPlatform.isAarch64";
-        internal = true;
-        description = ''
-          Whether the EC2 instance is using EFI.
-        '';
-      };
       hvm = lib.mkOption {
         description = "Unused legacy option. While support for non-hvm has been dropped, we keep this option around so that NixOps remains compatible with a somewhat recent `nixpkgs` and machines with an old `stateVersion`.";
         internal = true;
