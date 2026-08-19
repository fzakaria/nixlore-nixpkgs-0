From: "Oleg Malafei" <oleg.malafei@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/amazon-image: expose bootSize option
Date: Wed, 19 Aug 2026 18:29:07 +0000
Message-ID: <554398.patch.d0a41d4c90ba@nixpkgs.nixlore.dev>
In-Reply-To: <554398@nixpkgs.nixlore.dev>
References: <554398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554398/commits/d0a41d4c90bacc34b8177978c1902a15eccf0888
X-GitHub-Login: olegsnc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The non-ZFS amazon image hardcoded make-disk-image's 256M default for
the boot partition. On EFI images the ESP holds kernels and initrds, so
a few generations with distinct kernels overflow 256M and bootloader
installation fails on long-lived instances.

Add amazonImage.bootSize (int, MB), defaulting to 256 to keep the
current layout. The ZFS variant keeps its 1000 MB floor, as before.

The ec2-image test now builds with a non-default bootSize and asserts
the resulting ESP size (EFI images only. The legacy+gpt layout has no
boot partition).
---
 nixos/maintainers/scripts/ec2/amazon-image.nix | 14 +++++++++++++-
 nixos/tests/ec2-image.nix                      |  9 +++++++++
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index e117b1d28d52..544eab55fd05 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -8,6 +8,7 @@
 
 let
   inherit (lib)
+    max
     mkOption
     optionalString
     types
@@ -46,6 +47,16 @@ in
   ];
 
   options.amazonImage = {
+    bootSize = mkOption {
+      type = types.int;
+      default = 256;
+      example = 1024;
+      description = ''
+        Size of the boot partition in MB. With `ec2.zfs.enable` the boot
+        min value is 1000 MB.
+      '';
+    };
+
     contents = mkOption {
       example = literalExpression ''
         [ { source = pkgs.memtest86 + "/memtest.bin";
@@ -107,7 +118,7 @@ in
 
         includeChannel = true;
 
-        bootSize = 1000; # 1G is the minimum EBS volume
+        bootSize = max 1000 cfg.bootSize; # 1G is the minimum EBS volume
 
         rootSize = config.virtualisation.diskSize;
         rootPoolProperties = {
@@ -163,6 +174,7 @@ in
 
         fsType = "ext4";
         partitionTableType = if config.ec2.efi then "efi" else "legacy+gpt";
+        bootSize = "${toString cfg.bootSize}M";
 
         inherit (config.virtualisation) diskSize;
 
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index b711ceadc2d5..e1c5e67f54c4 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -25,6 +25,7 @@ let
         ../modules/profiles/qemu-guest.nix
         {
           amazonImage.format = "qcow2";
+          amazonImage.bootSize = 512;
 
           # In a NixOS test the serial console is occupied by the "backdoor"
           # (see testing/test-instrumentation.nix) and is incompatible with
@@ -297,6 +298,14 @@ in
           with subtest("Basic EC2 functionality"):
               machine.succeed("findmnt / -o SIZE -n | grep -E '[0-9]+G'")
 
+          with subtest("Boot partition honors amazonImage.bootSize"):
+              if ${if imageCfg.ec2.efi then "True" else "False"}:
+                  esp_bytes = int(machine.succeed("blockdev --getsize64 /dev/vda1").strip())
+                  mib = 1024 * 1024
+                  # parted may round the end upto the next alignment boundary,
+                  # so allow a small margin of error.
+                  assert (512 - 8) * mib <= esp_bytes <= 513 * mib, f"unexpected ESP size: {esp_bytes}"
+
           with subtest("Decompression of gzip-compressed user-data"):
               import gzip as gzip_mod
               test_data = b"#!/bin/bash\necho gzip-decompression-test\n"
