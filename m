From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] nixos/amazon-image: add amazonImage.store
Date: Thu, 19 Nov 2026 21:21:42 +0000
Message-ID: <590611.patch.a5f9919afba4@nixpkgs.nixlore.dev>
In-Reply-To: <590611@nixpkgs.nixlore.dev>
References: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611/commits/a5f9919afba4b6e41e20ab580c4dad0f943e7352
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 .../manual/release-notes/rl-2611.section.md   |  2 +-
 .../maintainers/scripts/ec2/amazon-image.nix  | 95 ++++++++++++++++++-
 nixos/tests/all-tests.nix                     | 15 +++
 nixos/tests/ec2-image.nix                     | 79 +++++++++++++--
 4 files changed, 182 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 418855611cb9..aa1d9f2893ba 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -627,7 +627,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- systemd-repart now builds the Amazon EC2 image, and the kernels live on a 1 GiB EFI system partition mounted at `/boot`. On x86_64 the image boots with both UEFI and legacy BIOS through Limine and uses the `uefi-preferred` boot mode. The new [`ec2.bootMode`](#opt-ec2.bootMode) option selects the boot mode. With `"uefi"`, the default on aarch64, the image uses systemd-boot instead. Existing instances keep their boot loader and boot mode. The new `amazonImage.registerImage` option holds the RegisterImage arguments that AMI uploaders such as [NixOS/amis](https://github.com/NixOS/amis) use, for example the root volume size or NitroTPM support. The image is now sized to its contents instead of a fixed 4 GiB. The root volume in `amazonImage.registerImage` stays 4 GiB by default.
+- systemd-repart now builds the Amazon EC2 image, and the kernels live on a 1 GiB EFI system partition mounted at `/boot`. On x86_64 the image boots with both UEFI and legacy BIOS through Limine and uses the `uefi-preferred` boot mode. The new [`ec2.bootMode`](#opt-ec2.bootMode) option selects the boot mode. With `"uefi"`, the default on aarch64, the image uses systemd-boot instead. Existing instances keep their boot loader and boot mode. The new `amazonImage.registerImage` option holds the RegisterImage arguments that AMI uploaders such as [NixOS/amis](https://github.com/NixOS/amis) use, for example the root volume size or NitroTPM support. The image is now sized to its contents instead of a fixed 4 GiB. The root volume in `amazonImage.registerImage` stays 4 GiB by default. The new `amazonImage.store` option can put the Nix store on a compressed erofs partition, read-only or with a writable overlay, which makes the image less than half as large.
 
 - [services.immich-public-proxy](#opt-services.immich-public-proxy.enable) can now run the optional upload service, which lets visitors of a shared link send photos and videos into it, with [services.immich-public-proxy.upload.enable](#opt-services.immich-public-proxy.upload.enable).
 
diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 24fbdffc3897..a3e869f346a0 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -38,6 +38,9 @@ let
       ${optionalString (efi.efiSysMountPoint != "/boot") ''
         boot.loader.efi.efiSysMountPoint = "${efi.efiSysMountPoint}";
       ''}
+      ${optionalString erofsStore ''
+        fileSystems = ${lib.generators.toPretty { indent = "  "; } storeFileSystems};
+      ''}
     }
   '';
 
@@ -60,6 +63,31 @@ let
   ++ lib.optional (config.nix.enable && config.nix.channel.enable) channelSources;
 
   autoSize = config.virtualisation.diskSize == "auto";
+  erofsStore = cfg.store != "root";
+  readOnlyStore = cfg.store == "erofs";
+  # systemd-repart doesn't label erofs file systems.
+  storeDevice = "/dev/disk/by-partlabel/nix-store";
+  storeFileSystems =
+    {
+      root = { };
+      erofs."/nix/store" = {
+        device = storeDevice;
+        fsType = "erofs";
+      };
+      erofs-overlay = {
+        "/nix/.ro-store" = {
+          device = storeDevice;
+          fsType = "erofs";
+          neededForBoot = true;
+        };
+        "/nix/store".overlay = {
+          lowerdir = [ "/nix/.ro-store" ];
+          upperdir = "/nix/.rw-store/upper";
+          workdir = "/nix/.rw-store/work";
+        };
+      };
+    }
+    .${cfg.store};
 
   # The format name that AWS ImportSnapshot uses.
   diskFormat =
@@ -167,6 +195,8 @@ let
         --arg logical_bytes "$logicalBytes" \
         --arg boot_mode "${bootMode}" \
         --arg format ${diskFormat} \
+        --arg store ${cfg.store} \
+        --slurpfile repart repart-output.json \
         --arg file "$image" \
         '{}
          | .label = $system_version
@@ -174,6 +204,11 @@ let
          | .system = $system
          | .logical_bytes = $logical_bytes
          | .format = $format
+         | .store = $store
+         | { "nixos": "root", "nix-store": "store" } as $keys
+         | .partitions = ([ $repart[0][]
+             | { key: $keys[.label], value: { label, number: (.partno + 1), size: .raw_size } }
+             | select(.key) ] | from_entries)
          | .file = $file
          | .disks.root.logical_bytes = $logical_bytes
          | .disks.root.file = $file
@@ -260,6 +295,28 @@ in
       description = "The image format to output";
     };
 
+    store = mkOption {
+      type = types.enum [
+        "root"
+        "erofs"
+        "erofs-overlay"
+      ];
+      default = "root";
+      description = ''
+        Where the Nix store lives.
+
+        - `"root"` keeps it on the root file system.
+        - `"erofs"` puts it on its own compressed, read-only partition.
+          Instances can use and verify the store but can't add to it, so
+          `nixos-rebuild`, channels and garbage collection don't work on them.
+          The image has no channel.
+        - `"erofs-overlay"` adds a writable overlay on the root file system,
+          so Nix, `nixos-rebuild` and the channel work as with `"root"`.
+          Garbage collection hides paths from the image but can't free their
+          space.
+      '';
+    };
+
     registerImage = mkOption {
       type = types.submodule (
         { config, ... }:
@@ -393,6 +450,18 @@ in
     image.extension = if cfg.format == "vpc" then "vhd" else cfg.format;
 
     assertions = [
+      {
+        assertion = readOnlyStore -> !(config.nix.gc.automatic || config.nix.optimise.automatic);
+        message = "nix.gc.automatic and nix.optimise.automatic need a writable Nix store, but amazonImage.store = \"erofs\" makes it read-only.";
+      }
+      {
+        assertion = erofsStore -> config.boot.initrd.supportedFilesystems.erofs or false;
+        message = "amazonImage.store = \"${cfg.store}\" mounts the Nix store in the initrd, which needs boot.initrd.supportedFilesystems.erofs.";
+      }
+      {
+        assertion = erofsStore -> lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.10";
+        message = "amazonImage.store = \"${cfg.store}\" compresses the Nix store with zstd, which needs Linux 6.10 or later.";
+      }
       {
         # systemd-repart skips sources it can't find, so a glob would copy nothing without an error.
         assertion = lib.all (file: !lib.hasInfix "*" (toString file.source)) cfg.contents;
@@ -420,7 +489,15 @@ in
     boot.loader.systemd-boot.enable = mkDefault (bootMode == "uefi");
     boot.loader.limine.enable = mkDefault (bootMode != "uefi");
 
+    fileSystems = storeFileSystems;
+    # Instances can't update channels on a read-only store.
+    nix.channel.enable = mkIf readOnlyStore (mkDefault false);
+    # Nix chowns the store to its build group on start, which fails on a read-only store.
+    nix.settings.build-users-group = mkIf readOnlyStore (mkDefault "");
+
     image.repart = {
+      # Larger compression clusters make the image about 6% smaller.
+      mkfsOptions.erofs = mkIf erofsStore [ "-C65536" ];
       enable = true;
       # repart derives image.baseName from this; keep its usual default.
       name = options.image.baseName.default;
@@ -442,8 +519,24 @@ in
           SizeMinBytes = "1G";
           SizeMaxBytes = "1G";
         };
-        root = {
+        # It comes before root, so root stays last and can grow.
+        nix-store = mkIf erofsStore {
           inherit storePaths;
+          nixStorePrefix = "/";
+          repartConfig = {
+            Type = "linux-generic";
+            Format = "erofs";
+            Label = "nix-store";
+            Minimize = "best";
+            Compression = "zstd";
+            # Higher levels take several times as long and save a few percent.
+            CompressionLevel = 9;
+            # Nix creates it on start, which fails on a read-only store.
+            MakeDirectories = "/.links";
+          };
+        };
+        root = {
+          storePaths = lib.optionals (!erofsStore) storePaths;
           contents = {
             "/etc/nixos/configuration.nix".source = configFile;
           }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index efc2fc11548c..f091d33078ae 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -603,6 +603,21 @@ in
   easytier-modular = runTest ./easytier-modular.nix;
   ec2-config = (handleTestOn [ "x86_64-linux" ] ./ec2.nix { }).boot-ec2-config or { };
   ec2-image = runTest ./ec2-image.nix;
+  ec2-image-erofs = runTest {
+    imports = [ ./ec2-image.nix ];
+    _module.args.store = "erofs";
+  };
+  ec2-image-erofs-nonix = runTest {
+    imports = [ ./ec2-image.nix ];
+    _module.args = {
+      store = "erofs";
+      withNix = false;
+    };
+  };
+  ec2-image-erofs-overlay = runTest {
+    imports = [ ./ec2-image.nix ];
+    _module.args.store = "erofs-overlay";
+  };
   ec2-image-systemd-boot = runTest {
     imports = [ ./ec2-image.nix ];
     _module.args.bootMode = "uefi";
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index 870d1d785ab3..876dd2e8532d 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -7,6 +7,8 @@
   lib,
   hostPkgs,
   bootMode,
+  store,
+  withNix,
   ...
 }:
 
@@ -39,8 +41,10 @@ let
               }
             ];
           };
+          amazonImage.store = store;
+          nix.enable = withNix;
           # The default variant already covers the channel.
-          nix.channel.enable = bootMode != "uefi";
+          nix.channel.enable = lib.mkIf (bootMode == "uefi") false;
           amazonImage.format = "qcow2";
 
           # In a NixOS test the serial console is occupied by the "backdoor"
@@ -78,7 +82,19 @@ let
   image = "${imageCfg.system.build.amazonImage}/${imageCfg.image.fileName}";
 
   # Hashing the store takes a while, so one variant covers it.
-  verifyFlags = lib.optionalString (bootMode == "uefi") " --check-contents";
+  verifyFlags = lib.optionalString (bootMode == "uefi" || store != "root") " --check-contents";
+
+  storeFsType = (imageCfg.fileSystems."/nix/store" or imageCfg.fileSystems."/").fsType;
+
+  # Built in the VM to check that Nix can add to the store.
+  gcTest = ''
+    derivation {
+      name = "gc-test";
+      system = builtins.currentSystem;
+      builder = "''${builtins.storePath "${pkgs.runtimeShellPackage}"}/bin/sh";
+      args = [ "-c" "echo hello > $out" ];
+    }
+  '';
 
   registerImage = imageCfg.amazonImage.registerImage;
   expectedRegisterImage = lib.filterAttrs (
@@ -88,8 +104,14 @@ let
 in
 {
   _module.args.bootMode = lib.mkDefault null;
-
-  name = "ec2-image" + lib.optionalString (bootMode == "uefi") "-systemd-boot";
+  _module.args.store = lib.mkDefault "root";
+  _module.args.withNix = lib.mkDefault true;
+
+  name =
+    "ec2-image"
+    + lib.optionalString (bootMode == "uefi") "-systemd-boot"
+    + lib.optionalString (store != "root") "-${store}"
+    + lib.optionalString (!withNix) "-nonix";
   meta = {
     maintainers = with lib.maintainers; [
       roberth
@@ -235,6 +257,9 @@ in
 
           return create_machine(start_command), metadata_dir
 
+      store = "${store}"
+      nix_enabled = ${if imageCfg.nix.enable then "True" else "False"}
+
       def test_userdata_decompression(machine, user_data_path, compressed_data, format_name):
           """Test that compressed user-data is decompressed by fetch-ec2-metadata"""
           test_marker = f"{format_name}-decompression-test"
@@ -340,6 +365,18 @@ in
               assert isinstance(image_info["logical_bytes"], str), image_info
               assert image_info["disks"]["root"]["logical_bytes"] == image_info["logical_bytes"], image_info
               assert image_info["format"] == "QCOW2", image_info
+              assert image_info["store"] == store, image_info
+              disk = {p["partlabel"]: p for p in json.loads(machine.succeed("lsblk -J -b -l -o PARTLABEL,PARTN,SIZE"))["blockdevices"]}
+              labels = {"root": "nixos"}
+              if store != "root":
+                  labels["store"] = "nix-store"
+              assert {key: p["label"] for key, p in image_info["partitions"].items()} == labels, image_info
+              for key, label in labels.items():
+                  partition = image_info["partitions"][key]
+                  assert partition["number"] == disk[label]["partn"], (key, partition)
+                  # Root has grown since.
+                  if key != "root":
+                      assert partition["size"] == disk[label]["size"], (key, partition)
               with open(f"{nix_support}/register-image.json") as f:
                   args = json.load(f)
               expected = json.loads('${builtins.toJSON expectedRegisterImage}')
@@ -351,12 +388,40 @@ in
               assert size_gib * 1024**3 >= int(image_info["logical_bytes"]), args
               assert size_gib >= ${toString (lib.head registerImage.BlockDeviceMappings).Ebs.VolumeSize}, args
 
+          with subtest("Nix store file system"):
+              fstype, options = machine.succeed("findmnt -n -o FSTYPE,OPTIONS /nix/store | tail -n1").split()
+              assert fstype == "${storeFsType}", fstype
+              assert "ro" in options.split(","), options
+              if store == "erofs" and nix_enabled:
+                  machine.succeed("echo test > /tmp/store-test")
+                  error = machine.fail("nix-store --add /tmp/store-test 2>&1")
+                  assert "Read-only file system" in error, error
+              if store == "erofs-overlay":
+                  machine.succeed("findmnt -n -o FSTYPE /nix/.ro-store | grep -qx erofs")
+
+          with subtest("Clean boot"):
+              failed = machine.succeed("systemctl list-units --failed --no-legend --plain").strip()
+              assert failed == "", failed
+              if not nix_enabled:
+                  units = machine.succeed("systemctl list-units --all --no-legend --plain --type=service,socket,timer 'nix-*'").strip()
+                  assert units == "", units
+
+          if store == "erofs-overlay":
+              with subtest("Writable store overlay"):
+                  machine.succeed("""cat > /tmp/gc-test.nix <<'EOF'
+          ${gcTest}EOF""")
+                  path = machine.succeed("NIX_REMOTE=daemon nix-build --no-out-link /tmp/gc-test.nix").strip()
+                  machine.succeed(f"grep -qx hello {path}", f"test -e /nix/.rw-store/upper/{os.path.basename(path)}")
+                  machine.succeed("NIX_REMOTE=daemon nix-store --gc")
+                  machine.fail(f"test -e {path}")
+
           with subtest("Store paths and profiles"):
-              machine.succeed("nix-store --check-validity ${imageCfg.system.build.toplevel}")
-              machine.succeed("nix-store --verify${verifyFlags}")
+              if nix_enabled:
+                  machine.succeed("nix-store --check-validity ${imageCfg.system.build.toplevel}")
+                  machine.succeed("nix-store --verify${verifyFlags}")
               machine.succeed("test $(readlink -f /nix/var/nix/profiles/system) = ${imageCfg.system.build.toplevel}")
               machine.fail("test -e /nix/var/nix/profiles/system-2-link")
-              ${lib.optionalString imageCfg.nix.channel.enable ''
+              ${lib.optionalString (imageCfg.nix.enable && imageCfg.nix.channel.enable) ''
                 machine.succeed("test -e /root/.nix-defexpr/channels/nixos/default.nix", "test $(stat -c %a /root) = 700")
               ''}
 
