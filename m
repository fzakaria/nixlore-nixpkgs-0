From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixos/amazon-image: remove the ZFS image
Date: Mon, 02 Nov 2026 17:25:29 +0000
Message-ID: <582325.patch.90aad526cd78@nixpkgs.nixlore.dev>
In-Reply-To: <582325@nixpkgs.nixlore.dev>
References: <582325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582325/commits/90aad526cd78637f226a5e0afbd78237925cd377
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS/amis never uploaded it.

Assisted-by: Claude:claude-opus-5-5
---
 .../manual/release-notes/rl-2611.section.md   |   4 +-
 nixos/lib/make-multi-disk-zfs-image.nix       | 362 ------------------
 nixos/maintainers/scripts/ec2/README.md       |   1 -
 .../scripts/ec2/amazon-image-zfs.nix          |  12 -
 .../maintainers/scripts/ec2/amazon-image.nix  | 192 +++-------
 nixos/modules/virtualisation/amazon-image.nix |  20 +-
 .../modules/virtualisation/amazon-options.nix |  68 +---
 nixos/release.nix                             |  18 -
 8 files changed, 86 insertions(+), 591 deletions(-)
 delete mode 100644 nixos/lib/make-multi-disk-zfs-image.nix
 delete mode 100644 nixos/maintainers/scripts/ec2/amazon-image-zfs.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3ee77a50e052..fe255e0f9a63 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -281,6 +281,8 @@
   Users not using declarative plugins are not affected since Grafana installs those into
   the default plugin-path that is used unless declarative plugins are used.
 
+- The ZFS variant of the Amazon EC2 image and the `ec2.zfs` options have been removed. Instances built from that image need the settings that the error for `ec2.zfs.enable` lists.
+
 - `boot.vesa` has been removed. It was deprecated in 2020 because Xorg now works better with kernel modesetting. If you still need the legacy VESA 800x600 fallback, set `boot.kernelParams = [ "vga=0x317" "nomodeset" ];` directly.
 
 - `services.gitea-actions-runner` is no longer compatible with the `pkgs.forgejo-runner` executable, migrate to `services.forgejo-runner`.
@@ -527,7 +529,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- systemd-repart now builds the Amazon EC2 image, and the kernels live on a 1 GiB EFI system partition mounted at `/boot`. On x86_64 the image boots with both UEFI and legacy BIOS through Limine and uses the `uefi-preferred` boot mode. The new [`ec2.bootMode`](#opt-ec2.bootMode) option selects the boot mode. With `"uefi"`, the default on aarch64, the image uses systemd-boot instead. Existing instances keep their boot loader and boot mode. The ZFS variant still uses the old builder.
+- systemd-repart now builds the Amazon EC2 image, and the kernels live on a 1 GiB EFI system partition mounted at `/boot`. On x86_64 the image boots with both UEFI and legacy BIOS through Limine and uses the `uefi-preferred` boot mode. The new [`ec2.bootMode`](#opt-ec2.bootMode) option selects the boot mode. With `"uefi"`, the default on aarch64, the image uses systemd-boot instead. Existing instances keep their boot loader and boot mode.
 
 - [services.immich-public-proxy](#opt-services.immich-public-proxy.enable) can now run the optional upload service, which lets visitors of a shared link send photos and videos into it, with [services.immich-public-proxy.upload.enable](#opt-services.immich-public-proxy.upload.enable).
 
diff --git a/nixos/lib/make-multi-disk-zfs-image.nix b/nixos/lib/make-multi-disk-zfs-image.nix
deleted file mode 100644
index 86256673f5f9..000000000000
--- a/nixos/lib/make-multi-disk-zfs-image.nix
+++ /dev/null
@@ -1,362 +0,0 @@
-# Note: This is a private API, internal to NixOS. Its interface is subject
-# to change without notice.
-#
-# The result of this builder is two disk images:
-#
-#  * `boot` - a small disk formatted with FAT to be used for /boot. FAT is
-#    chosen to support EFI.
-#  * `root` - a larger disk with a zpool taking the entire disk.
-#
-# This two-disk approach is taken to satisfy ZFS's requirements for
-# autoexpand.
-#
-# # Why doesn't autoexpand work with ZFS in a partition?
-#
-# When ZFS owns the whole disk doesn’t really use a partition: it has
-# a marker partition at the start and a marker partition at the end of
-# the disk.
-#
-# If ZFS is constrained to a partition, ZFS leaves expanding the partition
-# up to the user. Obviously, the user may not choose to do so.
-#
-# Once the user expands the partition, calling zpool online -e expands the
-# vdev to use the whole partition. It doesn’t happen automatically
-# presumably because zed doesn’t get an event saying it’s partition grew,
-# whereas it can and does get an event saying the whole disk it is on is
-# now larger.
-{
-  lib,
-  pkgs,
-  # The NixOS configuration to be installed onto the disk image.
-  config,
-
-  # size of the FAT boot disk in MiB (1024*1024 bytes)
-  bootSize ? 1024,
-
-  # The size of the root disk in MiB (1024*1024 bytes)
-  rootSize ? 2048,
-
-  # The name of the ZFS pool
-  rootPoolName ? "tank",
-
-  # zpool properties
-  rootPoolProperties ? {
-    autoexpand = "on";
-  },
-  # pool-wide filesystem properties
-  rootPoolFilesystemProperties ? {
-    acltype = "posixacl";
-    atime = "off";
-    compression = "on";
-    mountpoint = "legacy";
-    xattr = "sa";
-  },
-
-  # datasets, with per-attribute options:
-  # mount: (optional) mount point in the VM
-  # properties: (optional) ZFS properties on the dataset, like filesystemProperties
-  # Notes:
-  # 1. datasets will be created from shorter to longer names as a simple topo-sort
-  # 2. you should define a root's dataset's mount for `/`
-  datasets ? { },
-
-  # The files and directories to be placed in the target file system.
-  # This is a list of attribute sets {source, target} where `source'
-  # is the file system object (regular file or directory) to be
-  # grafted in the file system at path `target'.
-  contents ? [ ],
-
-  # The initial NixOS configuration file to be copied to
-  # /etc/nixos/configuration.nix. This configuration will be embedded
-  # inside a configuration which includes the described ZFS fileSystems.
-  configFile ? null,
-
-  # Shell code executed after the VM has finished.
-  postVM ? "",
-
-  # Guest memory size in MiB (1024*1024 bytes)
-  memSize ? 1024,
-
-  name ? "nixos-disk-image",
-
-  # Disk image format, one of qcow2, qcow2-compressed, vdi, vpc, raw.
-  format ? "raw",
-
-  # Include a copy of Nixpkgs in the disk image
-  includeChannel ? true,
-}:
-let
-  formatOpt = if format == "qcow2-compressed" then "qcow2" else format;
-
-  compress = lib.optionalString (format == "qcow2-compressed") "-c";
-
-  filenameSuffix =
-    "."
-    + {
-      qcow2 = "qcow2";
-      vdi = "vdi";
-      vpc = "vhd";
-      raw = "img";
-    }
-    .${formatOpt} or formatOpt;
-  bootFilename = "nixos.boot${filenameSuffix}";
-  rootFilename = "nixos.root${filenameSuffix}";
-
-  # FIXME: merge with channel.nix / make-channel.nix.
-  channelSources =
-    let
-      nixpkgs = lib.cleanSource pkgs.path;
-    in
-    pkgs.runCommand "nixos-${config.system.nixos.version}" { } ''
-      mkdir -p $out
-      cp -prd ${nixpkgs.outPath} $out/nixos
-      chmod -R u+w $out/nixos
-      if [ ! -e $out/nixos/nixpkgs ]; then
-        ln -s . $out/nixos/nixpkgs
-      fi
-      rm -rf $out/nixos/.git
-      echo -n ${config.system.nixos.versionSuffix} > $out/nixos/.version-suffix
-    '';
-
-  closureInfo = pkgs.closureInfo {
-    rootPaths = [ config.system.build.toplevel ] ++ (lib.optional includeChannel channelSources);
-  };
-
-  modulesTree = pkgs.aggregateModules (
-    with config.boot;
-    [
-      kernelPackages.kernel
-      (lib.getOutput "modules" kernelPackages.kernel)
-      kernelPackages.${pkgs.zfs.kernelModuleAttribute}
-    ]
-  );
-
-  tools = lib.makeBinPath (
-    with pkgs;
-    [
-      nixos-enter
-      config.system.build.nixos-install
-      dosfstools
-      e2fsprogs
-      gptfdisk
-      nix
-      parted
-      util-linux
-      zfs
-    ]
-  );
-
-  hasDefinedMount = disk: ((disk.mount or null) != null);
-
-  stringifyProperties =
-    prefix: properties:
-    lib.concatStringsSep " \\\n" (
-      lib.mapAttrsToList (
-        property: value: "${prefix} ${lib.escapeShellArg property}=${lib.escapeShellArg value}"
-      ) properties
-    );
-
-  createDatasets =
-    let
-      datasetlist = lib.mapAttrsToList lib.nameValuePair datasets;
-      sorted = lib.sort (
-        left: right: (lib.stringLength left.name) < (lib.stringLength right.name)
-      ) datasetlist;
-      cmd =
-        { name, value }:
-        let
-          properties = stringifyProperties "-o" (value.properties or { });
-        in
-        "zfs create -p ${properties} ${name}";
-    in
-    lib.concatMapStringsSep "\n" cmd sorted;
-
-  mountDatasets =
-    let
-      datasetlist = lib.mapAttrsToList lib.nameValuePair datasets;
-      mounts = lib.filter ({ value, ... }: hasDefinedMount value) datasetlist;
-      sorted = lib.sort (
-        left: right: (lib.stringLength left.value.mount) < (lib.stringLength right.value.mount)
-      ) mounts;
-      cmd =
-        { name, value }:
-        ''
-          mkdir -p /mnt${lib.escapeShellArg value.mount}
-          mount -t zfs ${name} /mnt${lib.escapeShellArg value.mount}
-        '';
-    in
-    lib.concatMapStringsSep "\n" cmd sorted;
-
-  unmountDatasets =
-    let
-      datasetlist = lib.mapAttrsToList lib.nameValuePair datasets;
-      mounts = lib.filter ({ value, ... }: hasDefinedMount value) datasetlist;
-      sorted = lib.sort (
-        left: right: (lib.stringLength left.value.mount) > (lib.stringLength right.value.mount)
-      ) mounts;
-      cmd =
-        { name, value }:
-        ''
-          umount /mnt${lib.escapeShellArg value.mount}
-        '';
-    in
-    lib.concatMapStringsSep "\n" cmd sorted;
-
-  fileSystemsCfgFile =
-    let
-      mountable = lib.filterAttrs (_: value: hasDefinedMount value) datasets;
-    in
-    pkgs.runCommand "filesystem-config.nix"
-      {
-        buildInputs = with pkgs; [
-          jq
-          nixpkgs-fmt
-        ];
-        filesystems = builtins.toJSON {
-          fileSystems = lib.mapAttrs' (dataset: attrs: {
-            name = attrs.mount;
-            value = {
-              fsType = "zfs";
-              device = "${dataset}";
-            };
-          }) mountable;
-        };
-        __structuredAttrs = true;
-      }
-      ''
-        (
-          echo "builtins.fromJSON '''"
-          printf "%s" "$filesystems" | jq .
-          echo "'''"
-        ) > $out
-
-        nixpkgs-fmt $out
-      '';
-
-  mergedConfig =
-    if configFile == null then
-      fileSystemsCfgFile
-    else
-      pkgs.runCommand "configuration.nix"
-        {
-          buildInputs = with pkgs; [ nixpkgs-fmt ];
-        }
-        ''
-          (
-            echo '{ imports = ['
-            printf "(%s)\n" "$(cat ${fileSystemsCfgFile})";
-            printf "(%s)\n" "$(cat ${configFile})";
-            echo ']; }'
-          ) > $out
-
-          nixpkgs-fmt $out
-        '';
-
-  image =
-    (pkgs.vmTools.override {
-      rootModules = [
-        "9p"
-        "9pnet_virtio"
-        "virtio_blk"
-        "virtio_pci"
-        "virtiofs"
-        "zfs"
-      ];
-      kernel = config.boot.kernelPackages.kernel;
-      kernelModules = modulesTree;
-    }).runInLinuxVM
-      (
-        pkgs.runCommand name
-          {
-            QEMU_OPTS =
-              "-drive file=$bootDiskImage,if=virtio,cache=unsafe,werror=report"
-              + " -drive file=$rootDiskImage,if=virtio,cache=unsafe,werror=report";
-            inherit memSize;
-            preVM = ''
-              PATH=$PATH:${pkgs.qemu_kvm}/bin
-              mkdir $out
-              bootDiskImage=boot.raw
-              qemu-img create -f raw $bootDiskImage ${toString bootSize}M
-
-              rootDiskImage=root.raw
-              qemu-img create -f raw $rootDiskImage ${toString rootSize}M
-            '';
-
-            postVM = ''
-              ${
-                if formatOpt == "raw" then
-                  ''
-                    mv $bootDiskImage $out/${bootFilename}
-                    mv $rootDiskImage $out/${rootFilename}
-                  ''
-                else
-                  ''
-                    ${pkgs.qemu_kvm}/bin/qemu-img convert -f raw -O ${formatOpt} ${compress} $bootDiskImage $out/${bootFilename}
-                    ${pkgs.qemu_kvm}/bin/qemu-img convert -f raw -O ${formatOpt} ${compress} $rootDiskImage $out/${rootFilename}
-                  ''
-              }
-              bootDiskImage=$out/${bootFilename}
-              rootDiskImage=$out/${rootFilename}
-              set -x
-              ${postVM}
-            '';
-          }
-          ''
-            export PATH=${tools}:$PATH
-            set -x
-
-            cp -sv /dev/vda /dev/sda
-            cp -sv /dev/vda /dev/xvda
-
-            parted --script /dev/vda -- \
-              mklabel gpt \
-              mkpart no-fs 1MiB 2MiB \
-              set 1 bios_grub on \
-              align-check optimal 1 \
-              mkpart ESP fat32 2MiB -1MiB \
-              align-check optimal 2 \
-              print
-
-            sfdisk --dump /dev/vda
-
-
-            zpool create \
-              ${stringifyProperties "  -o" rootPoolProperties} \
-              ${stringifyProperties "  -O" rootPoolFilesystemProperties} \
-              ${rootPoolName} /dev/vdb
-            parted --script /dev/vdb -- print
-
-            ${createDatasets}
-            ${mountDatasets}
-
-            mkdir -p /mnt/boot
-            mkfs.vfat -n ESP /dev/vda2
-            mount /dev/vda2 /mnt/boot
-
-            mount
-
-            # Install a configuration.nix
-            mkdir -p /mnt/etc/nixos
-            # `cat` so it is mutable on the fs
-            cat ${mergedConfig} > /mnt/etc/nixos/configuration.nix
-
-            export NIX_STATE_DIR=$TMPDIR/state
-            nix-store --load-db < ${closureInfo}/registration
-
-            nixos-install \
-              --root /mnt \
-              --no-root-passwd \
-              --system ${config.system.build.toplevel} \
-              --substituters "" \
-              ${lib.optionalString includeChannel "--channel ${channelSources}"}
-
-            df -h
-
-            umount /mnt/boot
-            ${unmountDatasets}
-
-            zpool export ${rootPoolName}
-          ''
-      );
-in
-image
diff --git a/nixos/maintainers/scripts/ec2/README.md b/nixos/maintainers/scripts/ec2/README.md
index 64831f102ae1..a1767b96eb6b 100644
--- a/nixos/maintainers/scripts/ec2/README.md
+++ b/nixos/maintainers/scripts/ec2/README.md
@@ -30,6 +30,5 @@ nix run github:NixOS/amis#upload-ami -- --image-info ./result/nix-support/image-
 
 ## Roadmap
 
-* @arianvp is planning to drop zfs support unless someone else picks it up
 * @arianvp is planning to perhaps rewrite `upload-ami` to use coldnsap
 * @arianvp is planning to move `upload-ami` tooling into nixpkgs once it has stabilized. And only keep the Github Action in separate repo
diff --git a/nixos/maintainers/scripts/ec2/amazon-image-zfs.nix b/nixos/maintainers/scripts/ec2/amazon-image-zfs.nix
deleted file mode 100644
index 32dd96a7cb7e..000000000000
--- a/nixos/maintainers/scripts/ec2/amazon-image-zfs.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  imports = [ ./amazon-image.nix ];
-  ec2.zfs = {
-    enable = true;
-    datasets = {
-      "tank/system/root".mount = "/";
-      "tank/system/var".mount = "/var";
-      "tank/local/nix".mount = "/nix";
-      "tank/user/home".mount = "/home";
-    };
-  };
-}
diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 7ac6d055ee07..623e118d7ab9 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -11,7 +11,6 @@ let
   inherit (lib)
     mkDefault
     mkIf
-    mkMerge
     mkOption
     optionalString
     types
@@ -38,10 +37,6 @@ let
       ${optionalString (efi.efiSysMountPoint != "/boot") ''
         boot.loader.efi.efiSysMountPoint = "${efi.efiSysMountPoint}";
       ''}
-      ${optionalString config.ec2.zfs.enable ''
-        ec2.zfs.enable = true;
-        networking.hostId = "${config.networking.hostId}";
-      ''}
     }
   '';
 
@@ -234,139 +229,78 @@ in
     };
   };
 
-  config = mkMerge [
-    {
-      # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
-      # to avoid breaking existing configs using that.
-      virtualisation.diskSize = lib.mkOverride 1490 (4 * 1024);
-      virtualisation.diskSizeAutoSupported = !config.ec2.zfs.enable;
+  config = {
+    # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
+    # to avoid breaking existing configs using that.
+    virtualisation.diskSize = lib.mkOverride 1490 (4 * 1024);
 
-      system.nixos.tags = [ "amazon" ];
-      system.build.image = config.system.build.amazonImage;
-      image.extension = if cfg.format == "vpc" then "vhd" else cfg.format;
-    }
+    system.nixos.tags = [ "amazon" ];
+    system.build.image = config.system.build.amazonImage;
+    image.extension = if cfg.format == "vpc" then "vhd" else cfg.format;
 
-    (mkIf (!config.ec2.zfs.enable) {
-      assertions = [
-        {
-          # systemd-repart skips sources it can't find, so a glob would copy nothing without an error.
-          assertion = lib.all (file: !lib.hasInfix "*" (toString file.source)) cfg.contents;
-          message = "amazonImage.contents does not support glob patterns in `source`.";
-        }
-        {
-          assertion = systemdBoot || limine.enable;
-          message = "The Amazon image boots with systemd-boot or Limine.";
-        }
-      ];
+    assertions = [
+      {
+        # systemd-repart skips sources it can't find, so a glob would copy nothing without an error.
+        assertion = lib.all (file: !lib.hasInfix "*" (toString file.source)) cfg.contents;
+        message = "amazonImage.contents does not support glob patterns in `source`.";
+      }
+      {
+        assertion = systemdBoot || limine.enable;
+        message = "The Amazon image boots with systemd-boot or Limine.";
+      }
+    ];
 
-      ec2.bootMode = mkDefault (if config.ec2.efi then "uefi" else "uefi-preferred");
-      # systemd-boot can't boot legacy BIOS.
-      boot.loader.systemd-boot.enable = mkDefault (bootMode == "uefi");
-      boot.loader.limine.enable = mkDefault (bootMode != "uefi");
+    ec2.bootMode = mkDefault (if config.ec2.efi then "uefi" else "uefi-preferred");
+    # systemd-boot can't boot legacy BIOS.
+    boot.loader.systemd-boot.enable = mkDefault (bootMode == "uefi");
+    boot.loader.limine.enable = mkDefault (bootMode != "uefi");
 
-      image.repart = {
-        enable = true;
-        # repart derives image.baseName from this; keep its usual default.
-        name = options.image.baseName.default;
-        imageSize = if autoSize then "auto" else "${toString config.virtualisation.diskSize}M";
-        partitions = {
-          # Limine finds its BIOS stage 2 here.
-          bios-boot = mkIf limineBios {
-            repartConfig = {
-              Type = "21686148-6449-6e6f-744e-656564454649";
-              SizeMinBytes = "1M";
-              SizeMaxBytes = "1M";
-            };
-          };
-          # Both boot loaders read the kernels from the ESP, also under legacy BIOS.
-          esp.repartConfig = {
-            Type = "esp";
-            Format = "vfat";
-            Label = "ESP";
-            SizeMinBytes = "1G";
-            SizeMaxBytes = "1G";
+    image.repart = {
+      enable = true;
+      # repart derives image.baseName from this; keep its usual default.
+      name = options.image.baseName.default;
+      imageSize = if autoSize then "auto" else "${toString config.virtualisation.diskSize}M";
+      partitions = {
+        # Limine finds its BIOS stage 2 here.
+        bios-boot = mkIf limineBios {
+          repartConfig = {
+            Type = "21686148-6449-6e6f-744e-656564454649";
+            SizeMinBytes = "1M";
+            SizeMaxBytes = "1M";
           };
-          root = {
-            inherit storePaths;
-            contents = {
-              "/etc/nixos/configuration.nix".source = configFile;
-            }
-            // lib.genAttrs' cfg.contents (
-              { source, target }: lib.nameValuePair "/${lib.removePrefix "/" target}" { inherit source; }
-            );
-            repartConfig = {
-              Type = "root";
-              Format = config.fileSystems."/".fsType;
-              Label = "nixos";
-            }
-            // lib.optionalAttrs autoSize {
-              Minimize = "guess";
-              # Free space for the root partition to grow into on first boot.
-              PaddingMinBytes = "512M";
-            };
+        };
+        # Both boot loaders read the kernels from the ESP, also under legacy BIOS.
+        esp.repartConfig = {
+          Type = "esp";
+          Format = "vfat";
+          Label = "ESP";
+          SizeMinBytes = "1G";
+          SizeMaxBytes = "1G";
+        };
+        root = {
+          inherit storePaths;
+          contents = {
+            "/etc/nixos/configuration.nix".source = configFile;
+          }
+          // lib.genAttrs' cfg.contents (
+            { source, target }: lib.nameValuePair "/${lib.removePrefix "/" target}" { inherit source; }
+          );
+          repartConfig = {
+            Type = "root";
+            Format = config.fileSystems."/".fsType;
+            Label = "nixos";
+          }
+          // lib.optionalAttrs autoSize {
+            Minimize = "guess";
+            # Free space for the root partition to grow into on first boot.
+            PaddingMinBytes = "512M";
           };
         };
       };
+    };
 
-      system.build.amazonImage = amazonImage;
-    })
-
-    (mkIf config.ec2.zfs.enable {
-      system.build.amazonImage = import ../../../lib/make-multi-disk-zfs-image.nix {
-        inherit
-          lib
-          config
-          configFile
-          pkgs
-          ;
-        inherit (cfg) contents format;
-        name = config.image.baseName;
-
-        includeChannel = true;
-
-        bootSize = 1000; # 1G is the minimum EBS volume
-
-        rootSize = config.virtualisation.diskSize;
-        rootPoolProperties = {
-          ashift = 12;
-          autoexpand = "on";
-        };
-
-        datasets = config.ec2.zfs.datasets;
-
-        postVM = ''
-           extension=''${rootDiskImage##*.}
-           friendlyName=$out/${config.image.baseName}
-           rootDisk="$friendlyName.root.$extension"
-           bootDisk="$friendlyName.boot.$extension"
-           mv "$rootDiskImage" "$rootDisk"
-           mv "$bootDiskImage" "$bootDisk"
-
-           mkdir -p $out/nix-support
-           echo "file ${cfg.format} $bootDisk" >> $out/nix-support/hydra-build-products
-           echo "file ${cfg.format} $rootDisk" >> $out/nix-support/hydra-build-products
-
-          ${pkgs.jq}/bin/jq -n \
-            --arg system_version ${lib.escapeShellArg config.system.nixos.version} \
-            --arg system ${lib.escapeShellArg pkgs.stdenv.hostPlatform.system} \
-            --arg root_logical_bytes "$(${pkgs.qemu_kvm}/bin/qemu-img info --output json "$rootDisk" | ${pkgs.jq}/bin/jq '."virtual-size"')" \
-            --arg boot_logical_bytes "$(${pkgs.qemu_kvm}/bin/qemu-img info --output json "$bootDisk" | ${pkgs.jq}/bin/jq '."virtual-size"')" \
-            --arg boot_mode "${bootMode}" \
-            --arg root "$rootDisk" \
-            --arg boot "$bootDisk" \
-           '{}
-             | .label = $system_version
-             | .boot_mode = $boot_mode
-             | .system = $system
-             | .disks.boot.logical_bytes = $boot_logical_bytes
-             | .disks.boot.file = $boot
-             | .disks.root.logical_bytes = $root_logical_bytes
-             | .disks.root.file = $root
-             ' > $out/nix-support/image-info.json
-        '';
-      };
-    })
-  ];
+    system.build.amazonImage = amazonImage;
+  };
 
   meta.maintainers = with lib.maintainers; [ arianvp ];
 }
diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index 03f0d232fc3b..e6a5d7de33d6 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -16,8 +16,8 @@ let
   cfg = config.ec2;
   efiBoot = cfg.bootMode != "legacy-bios";
   biosBoot = cfg.bootMode != "uefi";
-  # The ZFS and Limine images have an ESP even when they boot with legacy BIOS.
-  hasEsp = efiBoot || cfg.zfs.enable || config.boot.loader.limine.enable;
+  # The Limine image has an ESP even when it boots with legacy BIOS.
+  hasEsp = efiBoot || config.boot.loader.limine.enable;
 in
 
 {
@@ -42,13 +42,11 @@ in
 
     boot.growPartition = true;
 
-    fileSystems."/" = mkIf (!cfg.zfs.enable) (
-      lib.mkDefault {
-        device = "/dev/disk/by-label/nixos";
-        fsType = "ext4";
-        autoResize = true;
-      }
-    );
+    fileSystems."/" = lib.mkDefault {
+      device = "/dev/disk/by-label/nixos";
+      fsType = "ext4";
+      autoResize = true;
+    };
 
     fileSystems.${config.boot.loader.efi.efiSysMountPoint} = mkIf hasEsp (
       lib.mkDefault {
@@ -57,10 +55,6 @@ in
       }
     );
 
-    services.zfs.expandOnBoot = mkIf cfg.zfs.enable "all";
-
-    boot.zfs.devNodes = mkIf cfg.zfs.enable "/dev/";
-
     boot.extraModulePackages = [
       config.boot.kernelPackages.ena
     ];
diff --git a/nixos/modules/virtualisation/amazon-options.nix b/nixos/modules/virtualisation/amazon-options.nix
index a5b32c7d651f..fe900558fc22 100644
--- a/nixos/modules/virtualisation/amazon-options.nix
+++ b/nixos/modules/virtualisation/amazon-options.nix
@@ -6,49 +6,23 @@
 }:
 let
   inherit (lib) literalExpression types;
+  zfsRemoved = ''
+    The ZFS Amazon image was removed. On an instance built from it, replace
+    `ec2.zfs.enable = true;` with:
+
+      fileSystems."/boot" = { device = "/dev/disk/by-label/ESP"; fsType = "vfat"; };
+      services.zfs.expandOnBoot = "all";
+      boot.zfs.devNodes = "/dev/";
+  '';
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "ec2" "zfs" "enable" ] zfsRemoved)
+    (lib.mkRemovedOptionModule [ "ec2" "zfs" "datasets" ] zfsRemoved)
+  ];
+
   options = {
     ec2 = {
-      zfs = {
-        enable = lib.mkOption {
-          default = false;
-          internal = true;
-          description = ''
-            Whether the EC2 instance uses a ZFS root.
-          '';
-        };
-
-        datasets = lib.mkOption {
-          description = ''
-            Datasets to create under the `tank` and `boot` zpools.
-
-            **NOTE:** This option is used only at image creation time, and
-            does not attempt to declaratively create or manage datasets
-            on an existing system.
-          '';
-
-          default = { };
-
-          type = types.attrsOf (
-            types.submodule {
-              options = {
-                mount = lib.mkOption {
-                  description = "Where to mount this dataset.";
-                  type = types.nullOr types.str;
-                  default = null;
-                };
-
-                properties = lib.mkOption {
-                  description = "Properties to set on this dataset.";
-                  type = types.attrsOf types.str;
-                  default = { };
-                };
-              };
-            }
-          );
-        };
-      };
       efi = lib.mkOption {
         default = pkgs.stdenv.hostPlatform.isAarch64;
         defaultText = literalExpression "pkgs.stdenv.hostPlatform.isAarch64";
@@ -79,20 +53,4 @@ in
       };
     };
   };
-
-  config = lib.mkIf config.ec2.zfs.enable {
-    networking.hostId = lib.mkDefault "00000000";
-
-    fileSystems =
-      let
-        mountable = lib.filterAttrs (_: value: ((value.mount or null) != null)) config.ec2.zfs.datasets;
-      in
-      lib.mapAttrs' (
-        dataset: opts:
-        lib.nameValuePair opts.mount {
-          device = dataset;
-          fsType = "zfs";
-        }
-      ) mountable;
-  };
 }
diff --git a/nixos/release.nix b/nixos/release.nix
index 58cf13a85da9..63d1577eadc4 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -352,24 +352,6 @@ rec {
     )
 
   );
-  amazonImageZfs = forMatchingSystems [ "x86_64-linux" "aarch64-linux" ] (
-    system:
-
-    with import ./.. { inherit system; };
-
-    hydraJob (
-      (import ./lib/eval-config.nix {
-        inherit system;
-        modules = [
-          configuration
-          versionModule
-          ./maintainers/scripts/ec2/amazon-image-zfs.nix
-        ];
-      }).config.system.build.amazonImage
-    )
-
-  );
-
   # An image that can be imported into incus and used for container creation
   incusContainerImage =
     forMatchingSystems
