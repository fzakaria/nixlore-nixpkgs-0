From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] nixos/amazon-image: add amazonImage.verity
Date: Thu, 19 Nov 2026 21:21:53 +0000
Message-ID: <590611.patch.e9740a4b3f44@nixpkgs.nixlore.dev>
In-Reply-To: <590611@nixpkgs.nixlore.dev>
References: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611/commits/e9740a4b3f44bb9958a91762c8fcf291d156a795
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 .../manual/release-notes/rl-2611.section.md   |  2 +-
 .../maintainers/scripts/ec2/amazon-image.nix  | 64 +++++++++++++++++--
 nixos/tests/all-tests.nix                     |  8 +++
 nixos/tests/ec2-image.nix                     | 18 +++++-
 4 files changed, 82 insertions(+), 10 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 40abe7793b3c..25763572e57f 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -627,7 +627,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- systemd-repart now builds the Amazon EC2 image, and the kernels live on a 1 GiB EFI system partition mounted at `/boot`. On x86_64 the image boots with both UEFI and legacy BIOS through Limine and uses the `uefi-preferred` boot mode. The new [`ec2.bootMode`](#opt-ec2.bootMode) option selects the boot mode. With `"uefi"`, the default on aarch64, the image uses systemd-boot instead. Existing instances keep their boot loader and boot mode. The new `amazonImage.registerImage` option holds the RegisterImage arguments that AMI uploaders such as [NixOS/amis](https://github.com/NixOS/amis) use, for example the root volume size or NitroTPM support. The image is now sized to its contents instead of a fixed 4 GiB. The root volume in `amazonImage.registerImage` stays 4 GiB by default. The new `amazonImage.store` option can put the Nix store on a compressed erofs partition, read-only or with a writable overlay, which makes the image less than half as large. With a read-only store and `ec2.bootMode = "uefi"`, the firmware boots a unified kernel image without a boot loader.
+- systemd-repart now builds the Amazon EC2 image, and the kernels live on a 1 GiB EFI system partition mounted at `/boot`. On x86_64 the image boots with both UEFI and legacy BIOS through Limine and uses the `uefi-preferred` boot mode. The new [`ec2.bootMode`](#opt-ec2.bootMode) option selects the boot mode. With `"uefi"`, the default on aarch64, the image uses systemd-boot instead. Existing instances keep their boot loader and boot mode. The new `amazonImage.registerImage` option holds the RegisterImage arguments that AMI uploaders such as [NixOS/amis](https://github.com/NixOS/amis) use, for example the root volume size or NitroTPM support. The image is now sized to its contents instead of a fixed 4 GiB. The root volume in `amazonImage.registerImage` stays 4 GiB by default. The new `amazonImage.store` option can put the Nix store on a compressed erofs partition, read-only or with a writable overlay, which makes the image less than half as large. With a read-only store and `ec2.bootMode = "uefi"`, the firmware boots a unified kernel image without a boot loader. `amazonImage.verity` also protects the store with dm-verity.
 
 - [services.immich-public-proxy](#opt-services.immich-public-proxy.enable) can now run the optional upload service, which lets visitors of a shared link send photos and videos into it, with [services.immich-public-proxy.upload.enable](#opt-services.immich-public-proxy.upload.enable).
 
diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 12df5d98b83f..f3b8bdea8ab5 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -90,13 +90,15 @@ let
   readOnlyStore = cfg.store == "erofs";
   # A read-only store has one generation, so the firmware boots its UKI directly.
   ukiBoot = readOnlyStore && bootMode == "uefi";
+  # The UKI's command line, as system.build.uki builds it.
+  ukiCmdline = config.boot.uki.settings.UKI.Cmdline;
   # systemd-repart doesn't label erofs file systems.
   storeDevice = "/dev/disk/by-partlabel/nix-store";
   storeFileSystems =
     {
       root = { };
       erofs."/nix/store" = {
-        device = storeDevice;
+        device = if cfg.verity then "/dev/mapper/nix-store" else storeDevice;
         fsType = "erofs";
       };
       erofs-overlay = {
@@ -123,7 +125,10 @@ let
     }
     .${cfg.format};
 
-  amazonImage = config.image.repart.image.overrideAttrs (previousAttrs: {
+  # With verity, the first systemd-repart run in preBuild creates the image.
+  repartImage = config.image.repart.image.override { createEmpty = !cfg.verity; };
+
+  amazonImage = repartImage.overrideAttrs (previousAttrs: {
     nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [
       pkgs.buildPackages.bubblewrap
       pkgs.buildPackages.jq
@@ -199,12 +204,29 @@ let
       ''}
     '';
     preBuild =
-      optionalString ukiBoot ''
+      optionalString cfg.verity ''
+        # The UKI's command line needs the store's root hash, so the ESP comes in a second run.
+        unshare --map-root-user fakeroot systemd-repart ''${systemdRepartFlags[@]} \
+          --empty=create --defer-partitions=esp ${config.image.baseName}.raw > repart-store.json
+        storehash=$(jq -r '.[] | select(.label == "nix-store") | .roothash' repart-store.json)
+      ''
+      + optionalString ukiBoot ''
         # With no boot loader, the firmware loads the UKI from the removable-media path.
         mkdir -p esp/EFI/BOOT
-        install -m 644 ${config.system.build.uki}/${config.system.boot.loader.ukiFile} \
-          esp/EFI/BOOT/BOOT${lib.toUpper pkgs.stdenv.hostPlatform.efiArch}.EFI
+        uki=esp/EFI/BOOT/BOOT${lib.toUpper pkgs.stdenv.hostPlatform.efiArch}.EFI
       ''
+      + (
+        if cfg.verity then
+          ''
+            # system.build.uki lacks the root hash, and patching it would break .pcrsig and Secure Boot signatures.
+            ${lib.getExe' pkgs.buildPackages.systemdUkify "ukify"} build --config=${config.boot.uki.configFile} \
+              --cmdline="${ukiCmdline} storehash=$storehash" --output="$uki"
+          ''
+        else
+          optionalString ukiBoot ''
+            install -m 644 ${config.system.build.uki}/${config.system.boot.loader.ukiFile} "$uki"
+          ''
+      )
       + ''
         # Leave room for the FAT and, with a writable store, a second generation.
         espBytes=$(numfmt --from=iec ${cfg.espSize})
@@ -241,7 +263,7 @@ let
         --arg logical_bytes "$logicalBytes" \
         --arg boot_mode "${bootMode}" \
         --arg format ${diskFormat} \
-        --arg store ${cfg.store} \
+        --arg store ${cfg.store} ${optionalString cfg.verity ''--arg roothash "$storehash"''} \
         --slurpfile repart repart-output.json \
         --arg file "$image" \
         '{}
@@ -251,10 +273,11 @@ let
          | .logical_bytes = $logical_bytes
          | .format = $format
          | .store = $store
-         | { "ESP": "esp", "nixos": "root", "nix-store": "store" } as $keys
+         | { "ESP": "esp", "nixos": "root", "nix-store": "store", "nix-store-verity": "store-verity" } as $keys
          | .partitions = ([ $repart[0][]
              | { key: $keys[.label], value: { label, number: (.partno + 1), size: .raw_size } }
              | select(.key) ] | from_entries)
+         ${optionalString cfg.verity "| .partitions.store.roothash = $roothash"}
          | .file = $file
          | .disks.root.logical_bytes = $logical_bytes
          | .disks.root.file = $file
@@ -376,6 +399,16 @@ in
       '';
     };
 
+    verity = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to protect the read-only Nix store with dm-verity. The store's
+        root hash goes on the unified kernel image's command line. Requires
+        `store = "erofs"` and `ec2.bootMode = "uefi"`.
+      '';
+    };
+
     storeCompression = mkOption {
       type = types.enum [
         "zstd"
@@ -556,6 +589,10 @@ in
         assertion = systemdBoot || limine.enable || ukiBoot;
         message = "The Amazon image boots with systemd-boot or Limine.";
       }
+      {
+        assertion = cfg.verity -> ukiBoot;
+        message = "amazonImage.verity requires amazonImage.store = \"erofs\" and ec2.bootMode = \"uefi\".";
+      }
       {
         assertion = cfg.registerImage.TpmSupport != null -> cfg.registerImage.BootMode != "legacy-bios";
         message = "amazonImage.registerImage.TpmSupport requires amazonImage.registerImage.BootMode = \"uefi\" or \"uefi-preferred\".";
@@ -587,6 +624,8 @@ in
     boot.loader.limine.enable = mkDefault (bootMode != "uefi");
 
     boot.loader.grub.enable = mkIf ukiBoot (mkDefault false);
+    boot.initrd.systemd.dmVerity.enable = mkIf cfg.verity true;
+    boot.initrd.nix-store-veritysetup.enable = mkIf cfg.verity true;
 
     fileSystems = storeFileSystems;
     # Instances can't update channels on a read-only store.
@@ -634,6 +673,17 @@ in
             CompressionLevel = mkIf (cfg.storeCompression == "zstd") 9;
             # Nix creates it on start, which fails on a read-only store.
             MakeDirectories = "/.links";
+            Verity = mkIf cfg.verity "data";
+            VerityMatchKey = mkIf cfg.verity "nix-store";
+          };
+        };
+        nix-store-verity = mkIf cfg.verity {
+          repartConfig = {
+            Type = "linux-generic";
+            Label = "nix-store-verity";
+            Verity = "hash";
+            VerityMatchKey = "nix-store";
+            Minimize = "best";
           };
         };
         root = {
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 00d453bea621..232ed9e0315b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -640,6 +640,14 @@ in
       perlless = true;
     };
   };
+  ec2-image-erofs-verity = runTest {
+    imports = [ ./ec2-image.nix ];
+    _module.args = {
+      bootMode = "uefi";
+      store = "erofs";
+      verity = true;
+    };
+  };
   ec2-image-store-compression = pkgs.callPackage ./ec2-image-store-compression.nix { };
   ec2-image-systemd-boot = runTest {
     imports = [ ./ec2-image.nix ];
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index 7ee608a4d82d..b0322b4a6eb3 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -12,6 +12,7 @@
   espSize,
   firmware,
   perlless,
+  verity,
   ...
 }:
 
@@ -47,6 +48,7 @@ let
           amazonImage.store = store;
           nix.enable = withNix;
           amazonImage.espSize = lib.mkIf (espSize != null) espSize;
+          amazonImage.verity = verity;
           # The default variant already covers the channel.
           nix.channel.enable = lib.mkIf (bootMode == "uefi") false;
           amazonImage.format = "qcow2";
@@ -124,16 +126,18 @@ in
   _module.args.espSize = lib.mkDefault null;
   _module.args.firmware = lib.mkDefault "uefi";
   _module.args.perlless = lib.mkDefault false;
+  _module.args.verity = lib.mkDefault false;
 
   name =
     "ec2-image"
     + lib.optionalString imageCfg.boot.loader.systemd-boot.enable "-systemd-boot"
-    + lib.optionalString ukiBoot "-uki"
+    + lib.optionalString (ukiBoot && !verity) "-uki"
     + lib.optionalString (store != "root") "-${store}"
     + lib.optionalString (!withNix) "-nonix"
     + lib.optionalString (espSize != null) "-esp-${lib.toLower espSize}"
     + lib.optionalString (firmware == "bios") "-bios"
-    + lib.optionalString perlless "-perlless";
+    + lib.optionalString perlless "-perlless"
+    + lib.optionalString verity "-verity";
   meta = {
     maintainers = with lib.maintainers; [
       roberth
@@ -279,6 +283,7 @@ in
 
       store = "${store}"
       nix_enabled = ${if imageCfg.nix.enable then "True" else "False"}
+      verity = ${if verity then "True" else "False"}
       uki_boot = ${if ukiBoot then "True" else "False"}
 
       def test_userdata_decompression(machine, user_data_path, compressed_data, format_name):
@@ -391,6 +396,8 @@ in
               labels = {"esp": "ESP", "root": "nixos"}
               if store != "root":
                   labels["store"] = "nix-store"
+              if verity:
+                  labels["store-verity"] = "nix-store-verity"
               assert {key: p["label"] for key, p in image_info["partitions"].items()} == labels, image_info
               for key, label in labels.items():
                   partition = image_info["partitions"][key]
@@ -424,6 +431,13 @@ in
                   machine.succeed("findmnt -n -o FSTYPE /nix/.ro-store | grep -qx erofs")
                   machine.succeed("test -x /run/current-system/bin/switch-to-configuration")
 
+          if verity:
+              with subtest("dm-verity"):
+                  roothash = image_info["partitions"]["store"]["roothash"]
+                  status = machine.succeed("veritysetup status nix-store")
+                  assert re.search(rf"^\s*root hash:\s+{roothash}$", status, re.M), (status, image_info)
+                  machine.succeed("findmnt -n -o SOURCE /nix/store | tail -n1 | grep -qx /dev/mapper/nix-store")
+
           if uki_boot:
               with subtest("UKI boot"):
                   esp = "${imageCfg.boot.loader.efi.efiSysMountPoint}"
