From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] nixos/amazon-image: boot hybrid read-only images from a UKI under UEFI
Date: Thu, 19 Nov 2026 21:21:54 +0000
Message-ID: <590611.patch.1d1a853d8753@nixpkgs.nixlore.dev>
In-Reply-To: <590611@nixpkgs.nixlore.dev>
References: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611/commits/1d1a853d8753cc75f8855a741d9321ac5be54dfc
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Limine reads the disk in 32 KiB chunks when the firmware reports no
OptimalTransferLengthGranularity. EC2 loads snapshot blocks lazily, so
on first boot Limine took 9.4 to 9.8 s on g6e and inf2 instances, and
systemd-boot 2.6 s.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/maintainers/scripts/ec2/README.md       |  3 ++
 .../maintainers/scripts/ec2/amazon-image.nix  | 49 ++++++++++++++++---
 nixos/tests/ec2-image.nix                     | 41 +++++++++++++---
 3 files changed, 78 insertions(+), 15 deletions(-)

diff --git a/nixos/maintainers/scripts/ec2/README.md b/nixos/maintainers/scripts/ec2/README.md
index 250d91618c46..ad0a5629d1d6 100644
--- a/nixos/maintainers/scripts/ec2/README.md
+++ b/nixos/maintainers/scripts/ec2/README.md
@@ -34,6 +34,9 @@ nix run github:NixOS/amis#upload-ami -- --image-info ./result/nix-support/image-
 the image `file` and its `format` (`RAW`, `VHD` or `QCOW2`), it records:
 
 * `store`: the `amazonImage.store` setting.
+* `boot_loaders`: what the image boots with under `uefi` and `legacy-bios`, for
+  the boot modes it supports. `uki` means the firmware loads a unified kernel
+  image directly, without `systemd-boot` or `limine`.
 * `partitions`: the ESP (`esp`), the root file system (`root`) and, with an erofs
   store, the Nix store (`store`), each with its GPT `label`, partition `number`
   and `size` in bytes.
diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index f3b8bdea8ab5..117257b51f87 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -89,9 +89,34 @@ let
   erofsLz4 = kernelOption "EROFS_FS_ZIP" != "n";
   readOnlyStore = cfg.store == "erofs";
   # A read-only store has one generation, so the firmware boots its UKI directly.
-  ukiBoot = readOnlyStore && bootMode == "uefi";
-  # The UKI's command line, as system.build.uki builds it.
+  ukiBoot = readOnlyStore && bootMode != "legacy-bios";
+  # Legacy BIOS can't load a UKI, so Limine boots the UKI's kernel and initrd.
+  ukiLimineBios = ukiBoot && bootMode == "uefi-preferred";
+  biosBootPartition = limineBios || ukiLimineBios;
+  # The UKI's command line, as system.build.uki builds it. Limine's BIOS entry uses it too.
   ukiCmdline = config.boot.uki.settings.UKI.Cmdline;
+  limineBiosConfig = pkgs.writeText "limine.conf" ''
+    serial: yes
+    timeout: 0
+
+    /${config.system.nixos.distroName}
+        protocol: linux
+        kernel_path: boot():/limine/kernel
+        module_path: boot():/limine/initrd
+        cmdline: ${ukiCmdline}
+  '';
+  # Recorded in image-info.json.
+  bootLoaders =
+    lib.optionalAttrs (bootMode != "legacy-bios") {
+      uefi =
+        if ukiBoot then
+          "uki"
+        else if systemdBoot then
+          "systemd-boot"
+        else
+          "limine";
+    }
+    // lib.optionalAttrs biosBootPartition { legacy-bios = "limine"; };
   # systemd-repart doesn't label erofs file systems.
   storeDevice = "/dev/disk/by-partlabel/nix-store";
   storeFileSystems =
@@ -202,6 +227,12 @@ let
         # systemd-boot-random-seed.service writes a seed for each instance on first boot.
         rm -f esp/loader/random-seed
       ''}
+    ''
+    + optionalString ukiLimineBios ''
+      install -D -m 644 -t esp/limine ${limine.package}/share/limine/limine-bios.sys
+      install -m 644 ${config.boot.uki.settings.UKI.Linux} esp/limine/kernel
+      install -m 644 ${config.boot.uki.settings.UKI.Initrd} esp/limine/initrd
+      install -m 644 ${limineBiosConfig} esp/limine/limine.conf
     '';
     preBuild =
       optionalString cfg.verity ''
@@ -238,7 +269,7 @@ let
           exit 1
         fi
       '';
-    postBuild = optionalString limineBios ''
+    postBuild = optionalString biosBootPartition ''
       ${lib.getExe' limine.package "limine"} bios-install ${config.image.baseName}.raw
     '';
     # Convert the image to amazonImage.format and write the metadata Hydra and NixOS/amis read.
@@ -262,6 +293,7 @@ let
         --arg system ${lib.escapeShellArg pkgs.stdenv.hostPlatform.system} \
         --arg logical_bytes "$logicalBytes" \
         --arg boot_mode "${bootMode}" \
+        --argjson boot_loaders ${lib.escapeShellArg (builtins.toJSON bootLoaders)} \
         --arg format ${diskFormat} \
         --arg store ${cfg.store} ${optionalString cfg.verity ''--arg roothash "$storehash"''} \
         --slurpfile repart repart-output.json \
@@ -269,6 +301,7 @@ let
         '{}
          | .label = $system_version
          | .boot_mode = $boot_mode
+         | .boot_loaders = $boot_loaders
          | .system = $system
          | .logical_bytes = $logical_bytes
          | .format = $format
@@ -378,8 +411,8 @@ in
         - `"erofs"` puts it on its own compressed, read-only partition.
           Instances can use and verify the store but can't add to it, so
           `nixos-rebuild`, channels and garbage collection don't work on them.
-          The image has no channel. With `ec2.bootMode = "uefi"`, the firmware
-          boots a unified kernel image directly, without a boot loader.
+          The image has no channel. UEFI firmware boots a unified kernel image
+          directly, without a boot loader. Legacy BIOS still boots with Limine.
         - `"erofs-overlay"` adds a writable overlay on the root file system,
           so Nix, `nixos-rebuild` and the channel work as with `"root"`.
           Garbage collection hides paths from the image but can't free their
@@ -590,7 +623,7 @@ in
         message = "The Amazon image boots with systemd-boot or Limine.";
       }
       {
-        assertion = cfg.verity -> ukiBoot;
+        assertion = cfg.verity -> ukiBoot && bootMode == "uefi";
         message = "amazonImage.verity requires amazonImage.store = \"erofs\" and ec2.bootMode = \"uefi\".";
       }
       {
@@ -621,7 +654,7 @@ in
     ec2.bootMode = mkDefault (if config.ec2.efi then "uefi" else "uefi-preferred");
     # systemd-boot can't boot legacy BIOS.
     boot.loader.systemd-boot.enable = mkDefault (bootMode == "uefi" && !ukiBoot);
-    boot.loader.limine.enable = mkDefault (bootMode != "uefi");
+    boot.loader.limine.enable = mkDefault (bootMode != "uefi" && !ukiBoot);
 
     boot.loader.grub.enable = mkIf ukiBoot (mkDefault false);
     boot.initrd.systemd.dmVerity.enable = mkIf cfg.verity true;
@@ -644,7 +677,7 @@ in
       imageSize = if autoSize then "auto" else "${toString config.virtualisation.diskSize}M";
       partitions = {
         # Limine finds its BIOS stage 2 here.
-        bios-boot = mkIf limineBios {
+        bios-boot = mkIf biosBootPartition {
           repartConfig = {
             Type = "21686148-6449-6e6f-744e-656564454649";
             SizeMinBytes = "1M";
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index b0322b4a6eb3..41aec2e39ddb 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -99,7 +99,20 @@ let
     + " -drive if=pflash,format=raw,unit=1,readonly=on,file=${hostPkgs.OVMF.variables}"
   );
 
-  ukiBoot = bootMode == "uefi" && store == "erofs";
+  # Read-only UEFI and hybrid images boot a UKI under UEFI.
+  ukiImage = store == "erofs" && imageCfg.ec2.bootMode != "legacy-bios";
+  hybrid = imageCfg.ec2.bootMode == "uefi-preferred";
+  expectedBootLoaders =
+    lib.optionalAttrs (imageCfg.ec2.bootMode != "legacy-bios") {
+      uefi =
+        if ukiImage then
+          "uki"
+        else if imageCfg.boot.loader.systemd-boot.enable then
+          "systemd-boot"
+        else
+          "limine";
+    }
+    // lib.optionalAttrs (imageCfg.ec2.bootMode != "uefi") { legacy-bios = "limine"; };
 
   storeFsType = (imageCfg.fileSystems."/nix/store" or imageCfg.fileSystems."/").fsType;
 
@@ -131,7 +144,7 @@ in
   name =
     "ec2-image"
     + lib.optionalString imageCfg.boot.loader.systemd-boot.enable "-systemd-boot"
-    + lib.optionalString (ukiBoot && !verity) "-uki"
+    + lib.optionalString (bootMode == "uefi" && store == "erofs" && !verity) "-uki"
     + lib.optionalString (store != "root") "-${store}"
     + lib.optionalString (!withNix) "-nonix"
     + lib.optionalString (espSize != null) "-esp-${lib.toLower espSize}"
@@ -284,7 +297,9 @@ in
       store = "${store}"
       nix_enabled = ${if imageCfg.nix.enable then "True" else "False"}
       verity = ${if verity then "True" else "False"}
-      uki_boot = ${if ukiBoot then "True" else "False"}
+      uki_image = ${if ukiImage then "True" else "False"}
+      hybrid = ${if hybrid then "True" else "False"}
+      firmware = "${firmware}"
 
       def test_userdata_decompression(machine, user_data_path, compressed_data, format_name):
           """Test that compressed user-data is decompressed by fetch-ec2-metadata"""
@@ -392,6 +407,7 @@ in
               assert image_info["disks"]["root"]["logical_bytes"] == image_info["logical_bytes"], image_info
               assert image_info["format"] == "QCOW2", image_info
               assert image_info["store"] == store, image_info
+              assert image_info["boot_loaders"] == json.loads('${builtins.toJSON expectedBootLoaders}'), image_info
               disk = {p["partlabel"]: p for p in json.loads(machine.succeed("lsblk -J -b -l -o PARTLABEL,PARTN,SIZE"))["blockdevices"]}
               labels = {"esp": "ESP", "root": "nixos"}
               if store != "root":
@@ -438,13 +454,24 @@ in
                   assert re.search(rf"^\s*root hash:\s+{roothash}$", status, re.M), (status, image_info)
                   machine.succeed("findmnt -n -o SOURCE /nix/store | tail -n1 | grep -qx /dev/mapper/nix-store")
 
-          if uki_boot:
+          if uki_image:
               with subtest("UKI boot"):
                   esp = "${imageCfg.boot.loader.efi.efiSysMountPoint}"
-                  machine.succeed(f"test -f {esp}/EFI/BOOT/BOOT${lib.toUpper pkgs.stdenv.hostPlatform.efiArch}.EFI")
+                  efi_binaries = machine.succeed(f"find {esp} -iname '*.efi'").split()
+                  assert efi_binaries == [f"{esp}/EFI/BOOT/BOOT${lib.toUpper pkgs.stdenv.hostPlatform.efiArch}.EFI"], efi_binaries
                   machine.fail(f"test -e {esp}/loader/entries")
-                  # systemd-stub, the UKI's EFI stub, sets this.
-                  machine.succeed("test -e /sys/firmware/efi/efivars/StubInfo-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f")
+                  # Under BIOS, Limine reads the same command line from its own config.
+                  expected = "${imageCfg.boot.uki.settings.UKI.Cmdline}"
+                  if verity:
+                      expected += f" storehash={image_info['partitions']['store']['roothash']}"
+                  cmdline = machine.succeed("cat /proc/cmdline").strip()
+                  assert cmdline == expected, cmdline
+                  if firmware == "uefi":
+                      # systemd-stub, the UKI's EFI stub, sets StubInfo. Limine and systemd-boot set LoaderInfo.
+                      machine.succeed("test -e /sys/firmware/efi/efivars/StubInfo-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f")
+                      machine.fail("test -e /sys/firmware/efi/efivars/LoaderInfo-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f")
+                  if hybrid:
+                      machine.succeed(f"test -f {esp}/limine/limine-bios.sys")
 
           with subtest("Clean boot"):
               failed = machine.succeed("systemctl list-units --failed --no-legend --plain").strip()
