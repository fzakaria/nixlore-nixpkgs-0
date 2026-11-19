From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] nixos/amazon-image: add amazonImage.espSize
Date: Thu, 19 Nov 2026 21:21:44 +0000
Message-ID: <590611.patch.c98733dce925@nixpkgs.nixlore.dev>
In-Reply-To: <590611@nixpkgs.nixlore.dev>
References: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611/commits/c98733dce925e6e4b2447694a69c9f13986c8bcd
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EBS direct uploads without zero-block skipping write every block of the
image, including the whole ESP.

Assisted-by: Claude:claude-opus-5-5
---
 .../maintainers/scripts/ec2/amazon-image.nix  | 27 +++++++++++++++--
 nixos/tests/all-tests.nix                     | 23 ++++++++++++++
 nixos/tests/ec2-image.nix                     | 30 ++++++++++++++-----
 3 files changed, 69 insertions(+), 11 deletions(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 13e7d0393ce3..e196dfdadad9 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -168,6 +168,15 @@ let
         # systemd-boot-random-seed.service writes a seed for each instance on first boot.
         rm -f esp/loader/random-seed
       ''}
+      # Leave room for the FAT and, with a writable store, a second generation.
+      espBytes=$(numfmt --from=iec ${cfg.espSize})
+      bootBytes=$(du -sb esp | cut -f1)
+      if (( bootBytes * ${if readOnlyStore then "1" else "2"} + espBytes / 20 > espBytes )); then
+        echo "amazonImage.espSize = ${cfg.espSize} is too small for $bootBytes bytes of boot files${
+          optionalString (!readOnlyStore) ", plus as much again for a second generation"
+        }." >&2
+        exit 1
+      fi
       echo "CopyFiles=$PWD/esp:/" >> repart.d/esp.conf
     '';
     postBuild = optionalString limineBios ''
@@ -205,7 +214,7 @@ let
          | .logical_bytes = $logical_bytes
          | .format = $format
          | .store = $store
-         | { "nixos": "root", "nix-store": "store" } as $keys
+         | { "ESP": "esp", "nixos": "root", "nix-store": "store" } as $keys
          | .partitions = ([ $repart[0][]
              | { key: $keys[.label], value: { label, number: (.partno + 1), size: .raw_size } }
              | select(.key) ] | from_entries)
@@ -317,6 +326,18 @@ in
       '';
     };
 
+    espSize = mkOption {
+      type = types.str;
+      default = "1G";
+      example = "256M";
+      description = ''
+        Size of the EFI system partition, which holds the boot loader and the
+        kernel and initrd of each generation. The image build fails if they
+        don't fit. Unless the store is read-only, it also needs room for a
+        second generation.
+      '';
+    };
+
     storeCompression = mkOption {
       type = types.enum [
         "zstd"
@@ -530,8 +551,8 @@ in
           Type = "esp";
           Format = "vfat";
           Label = "ESP";
-          SizeMinBytes = "1G";
-          SizeMaxBytes = "1G";
+          SizeMinBytes = cfg.espSize;
+          SizeMaxBytes = cfg.espSize;
         };
         # It comes before root, so root stays last and can grow.
         nix-store = mkIf erofsStore {
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f091d33078ae..f808bea16fdf 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -607,6 +607,21 @@ in
     imports = [ ./ec2-image.nix ];
     _module.args.store = "erofs";
   };
+  ec2-image-erofs-esp-256m = runTest {
+    imports = [ ./ec2-image.nix ];
+    _module.args = {
+      store = "erofs";
+      espSize = "256M";
+    };
+  };
+  ec2-image-erofs-esp-256m-bios = runTest {
+    imports = [ ./ec2-image.nix ];
+    _module.args = {
+      store = "erofs";
+      espSize = "256M";
+      firmware = "bios";
+    };
+  };
   ec2-image-erofs-nonix = runTest {
     imports = [ ./ec2-image.nix ];
     _module.args = {
@@ -622,6 +637,14 @@ in
     imports = [ ./ec2-image.nix ];
     _module.args.bootMode = "uefi";
   };
+  ec2-image-systemd-boot-erofs-esp-256m = runTest {
+    imports = [ ./ec2-image.nix ];
+    _module.args = {
+      bootMode = "uefi";
+      store = "erofs";
+      espSize = "256M";
+    };
+  };
   ec2-nixops = (handleTestOn [ "x86_64-linux" ] ./ec2.nix { }).boot-ec2-nixops or { };
   echoip = runTest ./echoip.nix;
   ejabberd = runTest ./xmpp/ejabberd.nix;
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index 876dd2e8532d..afedaae89e73 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -9,6 +9,8 @@
   bootMode,
   store,
   withNix,
+  espSize,
+  firmware,
   ...
 }:
 
@@ -43,6 +45,7 @@ let
           };
           amazonImage.store = store;
           nix.enable = withNix;
+          amazonImage.espSize = lib.mkIf (espSize != null) espSize;
           # The default variant already covers the channel.
           nix.channel.enable = lib.mkIf (bootMode == "uefi") false;
           amazonImage.format = "qcow2";
@@ -81,8 +84,16 @@ let
 
   image = "${imageCfg.system.build.amazonImage}/${imageCfg.image.fileName}";
 
-  # Hashing the store takes a while, so one variant covers it.
-  verifyFlags = lib.optionalString (bootMode == "uefi" || store != "root") " --check-contents";
+  # Hashing the store takes a while, so cover each store layout once.
+  verifyFlags = lib.optionalString (
+    espSize == null && (bootMode == "uefi" || store != "root")
+  ) " --check-contents";
+
+  # Without OVMF, QEMU boots with SeaBIOS.
+  firmwareArgs = lib.optionalString (firmware == "uefi") (
+    " -drive if=pflash,format=raw,unit=0,readonly=on,file=${hostPkgs.OVMF.firmware}"
+    + " -drive if=pflash,format=raw,unit=1,readonly=on,file=${hostPkgs.OVMF.variables}"
+  );
 
   storeFsType = (imageCfg.fileSystems."/nix/store" or imageCfg.fileSystems."/").fsType;
 
@@ -106,12 +117,16 @@ in
   _module.args.bootMode = lib.mkDefault null;
   _module.args.store = lib.mkDefault "root";
   _module.args.withNix = lib.mkDefault true;
+  _module.args.espSize = lib.mkDefault null;
+  _module.args.firmware = lib.mkDefault "uefi";
 
   name =
     "ec2-image"
     + lib.optionalString (bootMode == "uefi") "-systemd-boot"
     + lib.optionalString (store != "root") "-${store}"
-    + lib.optionalString (!withNix) "-nonix";
+    + lib.optionalString (!withNix) "-nonix"
+    + lib.optionalString (espSize != null) "-esp-${lib.toLower espSize}"
+    + lib.optionalString (firmware == "bios") "-bios";
   meta = {
     maintainers = with lib.maintainers; [
       roberth
@@ -244,11 +259,9 @@ in
               + f" -netdev 'user,id=ec2meta,net=169.0.0.0/8,guestfwd=tcp:169.254.169.254:80-cmd:${lib.getExe imdsServer} {metadata_dir}'"
           )
 
-          # nixosTests.ec2-nixops covers the BIOS boot of the same image.
           start_command = (
               f"{QEMU}/bin/qemu-kvm -m 1024"
-              + " -drive if=pflash,format=raw,unit=0,readonly=on,file=${hostPkgs.OVMF.firmware}"
-              + " -drive if=pflash,format=raw,unit=1,readonly=on,file=${hostPkgs.OVMF.variables}"
+              + "${firmwareArgs}"
               + f" -drive file={disk_image},if=virtio,werror=report"
               + vlan_net
               + metadata_net
@@ -351,7 +364,7 @@ in
               assert "Hello from test-instance" in ssh_result, f"Unexpected SSH result: {ssh_result}"
 
           with subtest("Basic EC2 functionality"):
-              machine.succeed("test -d /sys/firmware/efi")
+              machine.succeed("test ${if firmware == "uefi" then "-d" else "! -e"} /sys/firmware/efi")
               machine.succeed("findmnt ${imageCfg.boot.loader.efi.efiSysMountPoint}")
               machine.succeed("test $(stat -c %a ${imageCfg.boot.loader.efi.efiSysMountPoint}) = 700")
               # The test resizes the disk to 10G, so the root file system must grow past the image.
@@ -367,7 +380,7 @@ in
               assert image_info["format"] == "QCOW2", image_info
               assert image_info["store"] == store, image_info
               disk = {p["partlabel"]: p for p in json.loads(machine.succeed("lsblk -J -b -l -o PARTLABEL,PARTN,SIZE"))["blockdevices"]}
-              labels = {"root": "nixos"}
+              labels = {"esp": "ESP", "root": "nixos"}
               if store != "root":
                   labels["store"] = "nix-store"
               assert {key: p["label"] for key, p in image_info["partitions"].items()} == labels, image_info
@@ -377,6 +390,7 @@ in
                   # Root has grown since.
                   if key != "root":
                       assert partition["size"] == disk[label]["size"], (key, partition)
+              assert image_info["partitions"]["esp"]["size"] == int(machine.succeed("numfmt --from=iec ${imageCfg.amazonImage.espSize}")), image_info
               with open(f"{nix_support}/register-image.json") as f:
                   args = json.load(f)
               expected = json.loads('${builtins.toJSON expectedRegisterImage}')
