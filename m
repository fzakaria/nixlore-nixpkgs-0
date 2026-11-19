From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] nixos/amazon-image: boot read-only UEFI images from a UKI
Date: Thu, 19 Nov 2026 21:21:52 +0000
Message-ID: <590611.patch.7db31f1b1b66@nixpkgs.nixlore.dev>
In-Reply-To: <590611@nixpkgs.nixlore.dev>
References: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611/commits/7db31f1b1b6644fd45bb21f3b11200e5754c222c
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 .../manual/release-notes/rl-2611.section.md   |  2 +-
 .../maintainers/scripts/ec2/amazon-image.nix  | 45 +++++++++++++------
 nixos/tests/all-tests.nix                     |  2 +-
 nixos/tests/ec2-image.nix                     | 14 +++++-
 4 files changed, 46 insertions(+), 17 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index aa1d9f2893ba..40abe7793b3c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -627,7 +627,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- systemd-repart now builds the Amazon EC2 image, and the kernels live on a 1 GiB EFI system partition mounted at `/boot`. On x86_64 the image boots with both UEFI and legacy BIOS through Limine and uses the `uefi-preferred` boot mode. The new [`ec2.bootMode`](#opt-ec2.bootMode) option selects the boot mode. With `"uefi"`, the default on aarch64, the image uses systemd-boot instead. Existing instances keep their boot loader and boot mode. The new `amazonImage.registerImage` option holds the RegisterImage arguments that AMI uploaders such as [NixOS/amis](https://github.com/NixOS/amis) use, for example the root volume size or NitroTPM support. The image is now sized to its contents instead of a fixed 4 GiB. The root volume in `amazonImage.registerImage` stays 4 GiB by default. The new `amazonImage.store` option can put the Nix store on a compressed erofs partition, read-only or with a writable overlay, which makes the image less than half as large.
+- systemd-repart now builds the Amazon EC2 image, and the kernels live on a 1 GiB EFI system partition mounted at `/boot`. On x86_64 the image boots with both UEFI and legacy BIOS through Limine and uses the `uefi-preferred` boot mode. The new [`ec2.bootMode`](#opt-ec2.bootMode) option selects the boot mode. With `"uefi"`, the default on aarch64, the image uses systemd-boot instead. Existing instances keep their boot loader and boot mode. The new `amazonImage.registerImage` option holds the RegisterImage arguments that AMI uploaders such as [NixOS/amis](https://github.com/NixOS/amis) use, for example the root volume size or NitroTPM support. The image is now sized to its contents instead of a fixed 4 GiB. The root volume in `amazonImage.registerImage` stays 4 GiB by default. The new `amazonImage.store` option can put the Nix store on a compressed erofs partition, read-only or with a writable overlay, which makes the image less than half as large. With a read-only store and `ec2.bootMode = "uefi"`, the firmware boots a unified kernel image without a boot loader.
 
 - [services.immich-public-proxy](#opt-services.immich-public-proxy.enable) can now run the optional upload service, which lets visitors of a shared link send photos and videos into it, with [services.immich-public-proxy.upload.enable](#opt-services.immich-public-proxy.upload.enable).
 
diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 432f444cfc00..12df5d98b83f 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -88,6 +88,8 @@ let
   # EROFS_FS_ZIP, which includes LZ4, is on unless something turns it off.
   erofsLz4 = kernelOption "EROFS_FS_ZIP" != "n";
   readOnlyStore = cfg.store == "erofs";
+  # A read-only store has one generation, so the firmware boots its UKI directly.
+  ukiBoot = readOnlyStore && bootMode == "uefi";
   # systemd-repart doesn't label erofs file systems.
   storeDevice = "/dev/disk/by-partlabel/nix-store";
   storeFileSystems =
@@ -155,9 +157,13 @@ let
       ''}
       echo "CopyFiles=$PWD/nix-state:/nix/var/nix" >> repart.d/root.conf
 
+      mkdir -p esp
+      echo "CopyFiles=$PWD/esp:/" >> repart.d/esp.conf
+    ''
+    + optionalString (!ukiBoot) ''
       # Install the boot loader into the build directory, so the store holds no
       # extra copies of the kernel and initrd.
-      mkdir -p esp root/tmp
+      mkdir -p root/tmp
       bwrapArgs=()
       ${optionalString systemdBoot ''
         # bootctl reads os-release.
@@ -191,17 +197,25 @@ let
         # systemd-boot-random-seed.service writes a seed for each instance on first boot.
         rm -f esp/loader/random-seed
       ''}
-      # Leave room for the FAT and, with a writable store, a second generation.
-      espBytes=$(numfmt --from=iec ${cfg.espSize})
-      bootBytes=$(du -sb esp | cut -f1)
-      if (( bootBytes * ${if readOnlyStore then "1" else "2"} + espBytes / 20 > espBytes )); then
-        echo "amazonImage.espSize = ${cfg.espSize} is too small for $bootBytes bytes of boot files${
-          optionalString (!readOnlyStore) ", plus as much again for a second generation"
-        }." >&2
-        exit 1
-      fi
-      echo "CopyFiles=$PWD/esp:/" >> repart.d/esp.conf
     '';
+    preBuild =
+      optionalString ukiBoot ''
+        # With no boot loader, the firmware loads the UKI from the removable-media path.
+        mkdir -p esp/EFI/BOOT
+        install -m 644 ${config.system.build.uki}/${config.system.boot.loader.ukiFile} \
+          esp/EFI/BOOT/BOOT${lib.toUpper pkgs.stdenv.hostPlatform.efiArch}.EFI
+      ''
+      + ''
+        # Leave room for the FAT and, with a writable store, a second generation.
+        espBytes=$(numfmt --from=iec ${cfg.espSize})
+        bootBytes=$(du -sb esp | cut -f1)
+        if (( bootBytes * ${if readOnlyStore then "1" else "2"} + espBytes / 20 > espBytes )); then
+          echo "amazonImage.espSize = ${cfg.espSize} is too small for $bootBytes bytes of boot files${
+            optionalString (!readOnlyStore) ", plus as much again for a second generation"
+          }." >&2
+          exit 1
+        fi
+      '';
     postBuild = optionalString limineBios ''
       ${lib.getExe' limine.package "limine"} bios-install ${config.image.baseName}.raw
     '';
@@ -341,7 +355,8 @@ in
         - `"erofs"` puts it on its own compressed, read-only partition.
           Instances can use and verify the store but can't add to it, so
           `nixos-rebuild`, channels and garbage collection don't work on them.
-          The image has no channel.
+          The image has no channel. With `ec2.bootMode = "uefi"`, the firmware
+          boots a unified kernel image directly, without a boot loader.
         - `"erofs-overlay"` adds a writable overlay on the root file system,
           so Nix, `nixos-rebuild` and the channel work as with `"root"`.
           Garbage collection hides paths from the image but can't free their
@@ -538,7 +553,7 @@ in
         message = "amazonImage.contents does not support glob patterns in `source`.";
       }
       {
-        assertion = systemdBoot || limine.enable;
+        assertion = systemdBoot || limine.enable || ukiBoot;
         message = "The Amazon image boots with systemd-boot or Limine.";
       }
       {
@@ -568,9 +583,11 @@ in
 
     ec2.bootMode = mkDefault (if config.ec2.efi then "uefi" else "uefi-preferred");
     # systemd-boot can't boot legacy BIOS.
-    boot.loader.systemd-boot.enable = mkDefault (bootMode == "uefi");
+    boot.loader.systemd-boot.enable = mkDefault (bootMode == "uefi" && !ukiBoot);
     boot.loader.limine.enable = mkDefault (bootMode != "uefi");
 
+    boot.loader.grub.enable = mkIf ukiBoot (mkDefault false);
+
     fileSystems = storeFileSystems;
     # Instances can't update channels on a read-only store.
     nix.channel.enable = mkIf readOnlyStore (mkDefault false);
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 959b706b6f24..00d453bea621 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -645,7 +645,7 @@ in
     imports = [ ./ec2-image.nix ];
     _module.args.bootMode = "uefi";
   };
-  ec2-image-systemd-boot-erofs-esp-256m = runTest {
+  ec2-image-uki-erofs-esp-256m = runTest {
     imports = [ ./ec2-image.nix ];
     _module.args = {
       bootMode = "uefi";
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index b67e0714f71f..7ee608a4d82d 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -97,6 +97,8 @@ let
     + " -drive if=pflash,format=raw,unit=1,readonly=on,file=${hostPkgs.OVMF.variables}"
   );
 
+  ukiBoot = bootMode == "uefi" && store == "erofs";
+
   storeFsType = (imageCfg.fileSystems."/nix/store" or imageCfg.fileSystems."/").fsType;
 
   # Built in the VM to check that Nix can add to the store.
@@ -125,7 +127,8 @@ in
 
   name =
     "ec2-image"
-    + lib.optionalString (bootMode == "uefi") "-systemd-boot"
+    + lib.optionalString imageCfg.boot.loader.systemd-boot.enable "-systemd-boot"
+    + lib.optionalString ukiBoot "-uki"
     + lib.optionalString (store != "root") "-${store}"
     + lib.optionalString (!withNix) "-nonix"
     + lib.optionalString (espSize != null) "-esp-${lib.toLower espSize}"
@@ -276,6 +279,7 @@ in
 
       store = "${store}"
       nix_enabled = ${if imageCfg.nix.enable then "True" else "False"}
+      uki_boot = ${if ukiBoot then "True" else "False"}
 
       def test_userdata_decompression(machine, user_data_path, compressed_data, format_name):
           """Test that compressed user-data is decompressed by fetch-ec2-metadata"""
@@ -420,6 +424,14 @@ in
                   machine.succeed("findmnt -n -o FSTYPE /nix/.ro-store | grep -qx erofs")
                   machine.succeed("test -x /run/current-system/bin/switch-to-configuration")
 
+          if uki_boot:
+              with subtest("UKI boot"):
+                  esp = "${imageCfg.boot.loader.efi.efiSysMountPoint}"
+                  machine.succeed(f"test -f {esp}/EFI/BOOT/BOOT${lib.toUpper pkgs.stdenv.hostPlatform.efiArch}.EFI")
+                  machine.fail(f"test -e {esp}/loader/entries")
+                  # systemd-stub, the UKI's EFI stub, sets this.
+                  machine.succeed("test -e /sys/firmware/efi/efivars/StubInfo-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f")
+
           with subtest("Clean boot"):
               failed = machine.succeed("systemctl list-units --failed --no-legend --plain").strip()
               assert failed == "", failed
