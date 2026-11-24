From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/amazon-image: revert the systemd-repart image
Date: Tue, 24 Nov 2026 16:20:47 +0000
Message-ID: <592637.patch.a4d2fdd83603@nixpkgs.nixlore.dev>
In-Reply-To: <592637@nixpkgs.nixlore.dev>
References: <592637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592637/commits/a4d2fdd836034a6ecea7944f40e5b083dbb98139
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commits b602d85c554a (#589731), d2f0bd9b9120 (#589684) and
a24fd57c0e17 (#582325).

Configurations that import nixos/maintainers/scripts/ec2/amazon-image.nix
switched instances launched from the older legacy-BIOS images to Limine.
Those images have no ESP and keep /boot on the ext4 root, which Limine
cannot read. Limine replaced GRUB in the BIOS boot partition anyway, and
the next boot failed with "PANIC: Failed to load stage 3."

Fixing that needs changes to the Limine installer too, so revert for
NixOS 26.11 and land it again afterwards.
---
 .../manual/release-notes/rl-2611.section.md   |   4 -
 nixos/lib/make-multi-disk-zfs-image.nix       | 362 +++++++++++++
 nixos/maintainers/scripts/ec2/README.md       |   2 +
 .../scripts/ec2/amazon-image-zfs.nix          |  12 +
 .../maintainers/scripts/ec2/amazon-image.nix  | 503 ++++--------------
 .../modules/image/amend-repart-definitions.py |  14 -
 nixos/modules/image/repart.nix                |   6 +-
 nixos/modules/virtualisation/amazon-image.nix |  54 +-
 .../modules/virtualisation/amazon-options.nix |  82 ++-
 nixos/release.nix                             |  18 +
 nixos/tests/all-tests.nix                     |   4 -
 nixos/tests/ec2-image.nix                     |  67 +--
 nixos/tests/ec2.nix                           |  12 +-
 13 files changed, 599 insertions(+), 541 deletions(-)
 create mode 100644 nixos/lib/make-multi-disk-zfs-image.nix
 create mode 100644 nixos/maintainers/scripts/ec2/amazon-image-zfs.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index a8ce367f3dd5..d0e80efebc8d 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -350,8 +350,6 @@
   Users not using declarative plugins are not affected since Grafana installs those into
   the default plugin-path that is used unless declarative plugins are used.
 
-- The ZFS variant of the Amazon EC2 image and the `ec2.zfs` options have been removed. Instances built from that image need the settings that the error for `ec2.zfs.enable` lists.
-
 - `boot.vesa` has been removed. It was deprecated in 2020 because Xorg now works better with kernel modesetting. If you still need the legacy VESA 800x600 fallback, set `boot.kernelParams = [ "vga=0x317" "nomodeset" ];` directly.
 
 - `services.gitea-actions-runner` is no longer compatible with the `pkgs.forgejo-runner` executable, migrate to `services.forgejo-runner`.
@@ -631,8 +629,6 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- systemd-repart now builds the Amazon EC2 image, and the kernels live on a 1 GiB EFI system partition mounted at `/boot`. On x86_64 the image boots with both UEFI and legacy BIOS through Limine and uses the `uefi-preferred` boot mode. The new [`ec2.bootMode`](#opt-ec2.bootMode) option selects the boot mode. With `"uefi"`, the default on aarch64, the image uses systemd-boot instead. Existing instances keep their boot loader and boot mode. The new `amazonImage.registerImage` option holds the RegisterImage arguments that AMI uploaders such as [NixOS/amis](https://github.com/NixOS/amis) use, for example the root volume size or NitroTPM support. The image is now sized to its contents instead of a fixed 4 GiB. The root volume in `amazonImage.registerImage` stays 4 GiB by default.
-
 - [services.immich-public-proxy](#opt-services.immich-public-proxy.enable) can now run the optional upload service, which lets visitors of a shared link send photos and videos into it, with [services.immich-public-proxy.upload.enable](#opt-services.immich-public-proxy.upload.enable).
 
 - `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
diff --git a/nixos/lib/make-multi-disk-zfs-image.nix b/nixos/lib/make-multi-disk-zfs-image.nix
new file mode 100644
index 000000000000..86256673f5f9
--- /dev/null
+++ b/nixos/lib/make-multi-disk-zfs-image.nix
@@ -0,0 +1,362 @@
+# Note: This is a private API, internal to NixOS. Its interface is subject
+# to change without notice.
+#
+# The result of this builder is two disk images:
+#
+#  * `boot` - a small disk formatted with FAT to be used for /boot. FAT is
+#    chosen to support EFI.
+#  * `root` - a larger disk with a zpool taking the entire disk.
+#
+# This two-disk approach is taken to satisfy ZFS's requirements for
+# autoexpand.
+#
+# # Why doesn't autoexpand work with ZFS in a partition?
+#
+# When ZFS owns the whole disk doesn’t really use a partition: it has
+# a marker partition at the start and a marker partition at the end of
+# the disk.
+#
+# If ZFS is constrained to a partition, ZFS leaves expanding the partition
+# up to the user. Obviously, the user may not choose to do so.
+#
+# Once the user expands the partition, calling zpool online -e expands the
+# vdev to use the whole partition. It doesn’t happen automatically
+# presumably because zed doesn’t get an event saying it’s partition grew,
+# whereas it can and does get an event saying the whole disk it is on is
+# now larger.
+{
+  lib,
+  pkgs,
+  # The NixOS configuration to be installed onto the disk image.
+  config,
+
+  # size of the FAT boot disk in MiB (1024*1024 bytes)
+  bootSize ? 1024,
+
+  # The size of the root disk in MiB (1024*1024 bytes)
+  rootSize ? 2048,
+
+  # The name of the ZFS pool
+  rootPoolName ? "tank",
+
+  # zpool properties
+  rootPoolProperties ? {
+    autoexpand = "on";
+  },
+  # pool-wide filesystem properties
+  rootPoolFilesystemProperties ? {
+    acltype = "posixacl";
+    atime = "off";
+    compression = "on";
+    mountpoint = "legacy";
+    xattr = "sa";
+  },
+
+  # datasets, with per-attribute options:
+  # mount: (optional) mount point in the VM
+  # properties: (optional) ZFS properties on the dataset, like filesystemProperties
+  # Notes:
+  # 1. datasets will be created from shorter to longer names as a simple topo-sort
+  # 2. you should define a root's dataset's mount for `/`
+  datasets ? { },
+
+  # The files and directories to be placed in the target file system.
+  # This is a list of attribute sets {source, target} where `source'
+  # is the file system object (regular file or directory) to be
+  # grafted in the file system at path `target'.
+  contents ? [ ],
+
+  # The initial NixOS configuration file to be copied to
+  # /etc/nixos/configuration.nix. This configuration will be embedded
+  # inside a configuration which includes the described ZFS fileSystems.
+  configFile ? null,
+
+  # Shell code executed after the VM has finished.
+  postVM ? "",
+
+  # Guest memory size in MiB (1024*1024 bytes)
+  memSize ? 1024,
+
+  name ? "nixos-disk-image",
+
+  # Disk image format, one of qcow2, qcow2-compressed, vdi, vpc, raw.
+  format ? "raw",
+
+  # Include a copy of Nixpkgs in the disk image
+  includeChannel ? true,
+}:
+let
+  formatOpt = if format == "qcow2-compressed" then "qcow2" else format;
+
+  compress = lib.optionalString (format == "qcow2-compressed") "-c";
+
+  filenameSuffix =
+    "."
+    + {
+      qcow2 = "qcow2";
+      vdi = "vdi";
+      vpc = "vhd";
+      raw = "img";
+    }
+    .${formatOpt} or formatOpt;
+  bootFilename = "nixos.boot${filenameSuffix}";
+  rootFilename = "nixos.root${filenameSuffix}";
+
+  # FIXME: merge with channel.nix / make-channel.nix.
+  channelSources =
+    let
+      nixpkgs = lib.cleanSource pkgs.path;
+    in
+    pkgs.runCommand "nixos-${config.system.nixos.version}" { } ''
+      mkdir -p $out
+      cp -prd ${nixpkgs.outPath} $out/nixos
+      chmod -R u+w $out/nixos
+      if [ ! -e $out/nixos/nixpkgs ]; then
+        ln -s . $out/nixos/nixpkgs
+      fi
+      rm -rf $out/nixos/.git
+      echo -n ${config.system.nixos.versionSuffix} > $out/nixos/.version-suffix
+    '';
+
+  closureInfo = pkgs.closureInfo {
+    rootPaths = [ config.system.build.toplevel ] ++ (lib.optional includeChannel channelSources);
+  };
+
+  modulesTree = pkgs.aggregateModules (
+    with config.boot;
+    [
+      kernelPackages.kernel
+      (lib.getOutput "modules" kernelPackages.kernel)
+      kernelPackages.${pkgs.zfs.kernelModuleAttribute}
+    ]
+  );
+
+  tools = lib.makeBinPath (
+    with pkgs;
+    [
+      nixos-enter
+      config.system.build.nixos-install
+      dosfstools
+      e2fsprogs
+      gptfdisk
+      nix
+      parted
+      util-linux
+      zfs
+    ]
+  );
+
+  hasDefinedMount = disk: ((disk.mount or null) != null);
+
+  stringifyProperties =
+    prefix: properties:
+    lib.concatStringsSep " \\\n" (
+      lib.mapAttrsToList (
+        property: value: "${prefix} ${lib.escapeShellArg property}=${lib.escapeShellArg value}"
+      ) properties
+    );
+
+  createDatasets =
+    let
+      datasetlist = lib.mapAttrsToList lib.nameValuePair datasets;
+      sorted = lib.sort (
+        left: right: (lib.stringLength left.name) < (lib.stringLength right.name)
+      ) datasetlist;
+      cmd =
+        { name, value }:
+        let
+          properties = stringifyProperties "-o" (value.properties or { });
+        in
+        "zfs create -p ${properties} ${name}";
+    in
+    lib.concatMapStringsSep "\n" cmd sorted;
+
+  mountDatasets =
+    let
+      datasetlist = lib.mapAttrsToList lib.nameValuePair datasets;
+      mounts = lib.filter ({ value, ... }: hasDefinedMount value) datasetlist;
+      sorted = lib.sort (
+        left: right: (lib.stringLength left.value.mount) < (lib.stringLength right.value.mount)
+      ) mounts;
+      cmd =
+        { name, value }:
+        ''
+          mkdir -p /mnt${lib.escapeShellArg value.mount}
+          mount -t zfs ${name} /mnt${lib.escapeShellArg value.mount}
+        '';
+    in
+    lib.concatMapStringsSep "\n" cmd sorted;
+
+  unmountDatasets =
+    let
+      datasetlist = lib.mapAttrsToList lib.nameValuePair datasets;
+      mounts = lib.filter ({ value, ... }: hasDefinedMount value) datasetlist;
+      sorted = lib.sort (
+        left: right: (lib.stringLength left.value.mount) > (lib.stringLength right.value.mount)
+      ) mounts;
+      cmd =
+        { name, value }:
+        ''
+          umount /mnt${lib.escapeShellArg value.mount}
+        '';
+    in
+    lib.concatMapStringsSep "\n" cmd sorted;
+
+  fileSystemsCfgFile =
+    let
+      mountable = lib.filterAttrs (_: value: hasDefinedMount value) datasets;
+    in
+    pkgs.runCommand "filesystem-config.nix"
+      {
+        buildInputs = with pkgs; [
+          jq
+          nixpkgs-fmt
+        ];
+        filesystems = builtins.toJSON {
+          fileSystems = lib.mapAttrs' (dataset: attrs: {
+            name = attrs.mount;
+            value = {
+              fsType = "zfs";
+              device = "${dataset}";
+            };
+          }) mountable;
+        };
+        __structuredAttrs = true;
+      }
+      ''
+        (
+          echo "builtins.fromJSON '''"
+          printf "%s" "$filesystems" | jq .
+          echo "'''"
+        ) > $out
+
+        nixpkgs-fmt $out
+      '';
+
+  mergedConfig =
+    if configFile == null then
+      fileSystemsCfgFile
+    else
+      pkgs.runCommand "configuration.nix"
+        {
+          buildInputs = with pkgs; [ nixpkgs-fmt ];
+        }
+        ''
+          (
+            echo '{ imports = ['
+            printf "(%s)\n" "$(cat ${fileSystemsCfgFile})";
+            printf "(%s)\n" "$(cat ${configFile})";
+            echo ']; }'
+          ) > $out
+
+          nixpkgs-fmt $out
+        '';
+
+  image =
+    (pkgs.vmTools.override {
+      rootModules = [
+        "9p"
+        "9pnet_virtio"
+        "virtio_blk"
+        "virtio_pci"
+        "virtiofs"
+        "zfs"
+      ];
+      kernel = config.boot.kernelPackages.kernel;
+      kernelModules = modulesTree;
+    }).runInLinuxVM
+      (
+        pkgs.runCommand name
+          {
+            QEMU_OPTS =
+              "-drive file=$bootDiskImage,if=virtio,cache=unsafe,werror=report"
+              + " -drive file=$rootDiskImage,if=virtio,cache=unsafe,werror=report";
+            inherit memSize;
+            preVM = ''
+              PATH=$PATH:${pkgs.qemu_kvm}/bin
+              mkdir $out
+              bootDiskImage=boot.raw
+              qemu-img create -f raw $bootDiskImage ${toString bootSize}M
+
+              rootDiskImage=root.raw
+              qemu-img create -f raw $rootDiskImage ${toString rootSize}M
+            '';
+
+            postVM = ''
+              ${
+                if formatOpt == "raw" then
+                  ''
+                    mv $bootDiskImage $out/${bootFilename}
+                    mv $rootDiskImage $out/${rootFilename}
+                  ''
+                else
+                  ''
+                    ${pkgs.qemu_kvm}/bin/qemu-img convert -f raw -O ${formatOpt} ${compress} $bootDiskImage $out/${bootFilename}
+                    ${pkgs.qemu_kvm}/bin/qemu-img convert -f raw -O ${formatOpt} ${compress} $rootDiskImage $out/${rootFilename}
+                  ''
+              }
+              bootDiskImage=$out/${bootFilename}
+              rootDiskImage=$out/${rootFilename}
+              set -x
+              ${postVM}
+            '';
+          }
+          ''
+            export PATH=${tools}:$PATH
+            set -x
+
+            cp -sv /dev/vda /dev/sda
+            cp -sv /dev/vda /dev/xvda
+
+            parted --script /dev/vda -- \
+              mklabel gpt \
+              mkpart no-fs 1MiB 2MiB \
+              set 1 bios_grub on \
+              align-check optimal 1 \
+              mkpart ESP fat32 2MiB -1MiB \
+              align-check optimal 2 \
+              print
+
+            sfdisk --dump /dev/vda
+
+
+            zpool create \
+              ${stringifyProperties "  -o" rootPoolProperties} \
+              ${stringifyProperties "  -O" rootPoolFilesystemProperties} \
+              ${rootPoolName} /dev/vdb
+            parted --script /dev/vdb -- print
+
+            ${createDatasets}
+            ${mountDatasets}
+
+            mkdir -p /mnt/boot
+            mkfs.vfat -n ESP /dev/vda2
+            mount /dev/vda2 /mnt/boot
+
+            mount
+
+            # Install a configuration.nix
+            mkdir -p /mnt/etc/nixos
+            # `cat` so it is mutable on the fs
+            cat ${mergedConfig} > /mnt/etc/nixos/configuration.nix
+
+            export NIX_STATE_DIR=$TMPDIR/state
+            nix-store --load-db < ${closureInfo}/registration
+
+            nixos-install \
+              --root /mnt \
+              --no-root-passwd \
+              --system ${config.system.build.toplevel} \
+              --substituters "" \
+              ${lib.optionalString includeChannel "--channel ${channelSources}"}
+
+            df -h
+
+            umount /mnt/boot
+            ${unmountDatasets}
+
+            zpool export ${rootPoolName}
+          ''
+      );
+in
+image
diff --git a/nixos/maintainers/scripts/ec2/README.md b/nixos/maintainers/scripts/ec2/README.md
index a1767b96eb6b..575b13e88a1c 100644
--- a/nixos/maintainers/scripts/ec2/README.md
+++ b/nixos/maintainers/scripts/ec2/README.md
@@ -30,5 +30,7 @@ nix run github:NixOS/amis#upload-ami -- --image-info ./result/nix-support/image-
 
 ## Roadmap
 
+* @arianvp is planning to drop zfs support unless someone else picks it up
+* @arianvp is planning to rewrite the image builder to use the repart-based image builder.
 * @arianvp is planning to perhaps rewrite `upload-ami` to use coldnsap
 * @arianvp is planning to move `upload-ami` tooling into nixpkgs once it has stabilized. And only keep the Github Action in separate repo
diff --git a/nixos/maintainers/scripts/ec2/amazon-image-zfs.nix b/nixos/maintainers/scripts/ec2/amazon-image-zfs.nix
new file mode 100644
index 000000000000..32dd96a7cb7e
--- /dev/null
+++ b/nixos/maintainers/scripts/ec2/amazon-image-zfs.nix
@@ -0,0 +1,12 @@
+{
+  imports = [ ./amazon-image.nix ];
+  ec2.zfs = {
+    enable = true;
+    datasets = {
+      "tank/system/root".mount = "/";
+      "tank/system/var".mount = "/var";
+      "tank/local/nix".mount = "/nix";
+      "tank/user/home".mount = "/home";
+    };
+  };
+}
diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 24fbdffc3897..e117b1d28d52 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -1,7 +1,6 @@
 # Tests in: nixos/tests/ec2-image.nix
 {
   config,
-  options,
   lib,
   pkgs,
   ...
@@ -9,197 +8,19 @@
 
 let
   inherit (lib)
-    mkDefault
-    mkIf
     mkOption
     optionalString
     types
     ;
   inherit (lib.options) literalExpression;
   cfg = config.amazonImage;
-  jsonFormat = pkgs.formats.json { };
-  inherit (config.ec2) bootMode;
-  inherit (config.boot.loader) efi limine;
-  systemdBoot = config.boot.loader.systemd-boot.enable;
-  # The Limine installer writes the BIOS stages to biosDevice.
-  limineBios = limine.enable && limine.biosSupport && limine.biosDevice != "nodev";
-  inherit (config.system.build) toplevel;
-
-  configFile = pkgs.writeText "configuration.nix" ''
-    { modulesPath, ... }: {
-      imports = [ "''${modulesPath}/virtualisation/amazon-image.nix" ];
-      ec2.bootMode = "${bootMode}";
-      ${optionalString systemdBoot ''
-        boot.loader.systemd-boot.enable = true;
-      ''}
-      ${optionalString limine.enable ''
-        boot.loader.limine.enable = true;
-      ''}
-      ${optionalString (efi.efiSysMountPoint != "/boot") ''
-        boot.loader.efi.efiSysMountPoint = "${efi.efiSysMountPoint}";
-      ''}
-    }
-  '';
-
-  # Initial contents of root's nixos channel.
-  # FIXME: merge with channel.nix / make-channel.nix.
-  channelSources = pkgs.runCommand "nixos-${config.system.nixos.version}" { } ''
-    mkdir -p "$out"
-    cp -prd ${lib.cleanSource pkgs.path} "$out/nixos"
-    chmod -R u+w "$out/nixos"
-    if [ ! -e "$out/nixos/nixpkgs" ]; then
-      ln -s . "$out/nixos/nixpkgs"
-    fi
-    rm -rf "$out/nixos/.git"
-    echo -n ${config.system.nixos.versionSuffix} > "$out/nixos/.version-suffix"
-  '';
-
-  storePaths = [
-    toplevel
-  ]
-  ++ lib.optional (config.nix.enable && config.nix.channel.enable) channelSources;
-
-  autoSize = config.virtualisation.diskSize == "auto";
-
-  # The format name that AWS ImportSnapshot uses.
-  diskFormat =
-    {
-      raw = "RAW";
-      vpc = "VHD";
-      qcow2 = "QCOW2";
-    }
-    .${cfg.format};
-
-  amazonImage = config.image.repart.image.overrideAttrs (previousAttrs: {
-    nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [
-      pkgs.buildPackages.bubblewrap
-      pkgs.buildPackages.jq
-      pkgs.buildPackages.qemu-utils
-    ];
-    postPatch = ''
-      # Set up /nix/var/nix and root's channel the way nixos-install does.
-      mkdir -p nix-state/profiles
-      ln -s ${toplevel} nix-state/profiles/system-1-link
-      ${optionalString limine.enable ''
-        # Limine shows its mtime as the build date.
-        touch -h -d "@$SOURCE_DATE_EPOCH" nix-state/profiles/system-1-link
-      ''}
-      ln -s system-1-link nix-state/profiles/system
-      ${optionalString config.nix.enable ''
-        NIX_STATE_DIR=$PWD/nix-state ${lib.getExe' config.nix.package.out "nix-store"} --load-db \
-          < ${pkgs.closureInfo { rootPaths = storePaths; }}/registration
-        # Keep the image reproducible.
-        ${lib.getExe' pkgs.buildPackages.sqlite "sqlite3"} nix-state/db/db.sqlite \
-          "UPDATE ValidPaths SET registrationTime = $SOURCE_DATE_EPOCH"
-        # Nix recreates its reserved space when it opens the store.
-        rm nix-state/db/reserved
-      ''}
-      ${optionalString (config.nix.enable && config.nix.channel.enable) ''
-        mkdir -p nix-state/profiles/per-user/root root-home/.nix-defexpr
-        ln -s ${channelSources} nix-state/profiles/per-user/root/channels-1-link
-        ln -s channels-1-link nix-state/profiles/per-user/root/channels
-        ln -s /nix/var/nix/profiles/per-user/root/channels root-home/.nix-defexpr/channels
-        chmod 0700 root-home root-home/.nix-defexpr
-        echo "CopyFiles=$PWD/root-home:/root" >> repart.d/root.conf
-      ''}
-      echo "CopyFiles=$PWD/nix-state:/nix/var/nix" >> repart.d/root.conf
-
-      # Install the boot loader into the build directory, so the store holds no
-      # extra copies of the kernel and initrd.
-      mkdir -p esp root/tmp
-      bwrapArgs=()
-      ${optionalString systemdBoot ''
-        # bootctl reads os-release.
-        mkdir -p root/etc
-        ln -s ${config.environment.etc."os-release".source} root/etc/os-release
-        ${optionalString (config.environment.etc ? machine-id) ''
-          ln -s ${config.environment.etc.machine-id.source} root/etc/machine-id
-        ''}
-        bwrapArgs+=(--setenv NIXOS_INSTALL_BOOTLOADER 1 --setenv SYSTEMD_RELAX_ESP_CHECKS 1)
-      ''}
-      ${optionalString limineBios ''
-        # postBuild installs the BIOS stages into the image, so give the
-        # installer a scratch disk.
-        truncate -s 2M bios-scratch.raw
-        echo "type=21686148-6449-6E6F-744E-656564454649" | sfdisk -q -X gpt bios-scratch.raw
-        bwrapArgs+=(--bind "$PWD/bios-scratch.raw" ${limine.biosDevice})
-      ''}
-      bwrap \
-        --bind "$PWD/root" / \
-        --bind "$PWD/esp" ${efi.efiSysMountPoint} \
-        --ro-bind ${builtins.storeDir} ${builtins.storeDir} \
-        --bind "$PWD/nix-state" /nix/var/nix \
-        --proc /proc \
-        --dev /dev \
-        "''${bwrapArgs[@]}" \
-        --setenv NIX_REMOTE "dummy://" \
-        --setenv TMPDIR /tmp \
-        -- ${config.system.build.installBootLoader} ${toplevel}
-
-      ${optionalString systemdBoot ''
-        # systemd-boot-random-seed.service writes a seed for each instance on first boot.
-        rm -f esp/loader/random-seed
-      ''}
-      echo "CopyFiles=$PWD/esp:/" >> repart.d/esp.conf
-    '';
-    postBuild = optionalString limineBios ''
-      ${lib.getExe' limine.package "limine"} bios-install ${config.image.baseName}.raw
-    '';
-    # Convert the image to amazonImage.format and write the metadata Hydra and NixOS/amis read.
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p "$out/nix-support"
-      image="$out/${config.image.fileName}"
-      ${
-        if cfg.format == "raw" then
-          ''mv ${config.image.baseName}.raw "$image"''
-        else
-          ''qemu-img convert -f raw -O ${cfg.format} ${config.image.baseName}.raw "$image"''
-      }
-      echo "file ${cfg.format} $image" >> "$out/nix-support/hydra-build-products"
-
-      logicalBytes=$(qemu-img info --output json "$image" | jq '."virtual-size"')
-      # logical_bytes stays a string in image-info.json for compatibility.
-      jq -n \
-        --arg system_version ${lib.escapeShellArg config.system.nixos.version} \
-        --arg system ${lib.escapeShellArg pkgs.stdenv.hostPlatform.system} \
-        --arg logical_bytes "$logicalBytes" \
-        --arg boot_mode "${bootMode}" \
-        --arg format ${diskFormat} \
-        --arg file "$image" \
-        '{}
-         | .label = $system_version
-         | .boot_mode = $boot_mode
-         | .system = $system
-         | .logical_bytes = $logical_bytes
-         | .format = $format
-         | .file = $file
-         | .disks.root.logical_bytes = $logical_bytes
-         | .disks.root.file = $file
-         ' > "$out/nix-support/image-info.json"
-
-      # RegisterImage rejects a root volume smaller than the snapshot.
-      jq --argjson logical_bytes "$logicalBytes" '
-        ($logical_bytes / (1024 * 1024 * 1024) | ceil) as $image_gib
-        | .RootDeviceName as $root
-        | .BlockDeviceMappings |= map(
-            if .DeviceName == $root then .Ebs.VolumeSize |= ([., $image_gib] | max) else . end
-          )
-        | del(.. | nulls)
-        ' ${jsonFormat.generate "register-image.json" cfg.registerImage} \
-        > "$out/nix-support/register-image.json"
-
-      runHook postInstall
-    '';
-  });
+  amiBootMode = if config.ec2.efi then "uefi" else "legacy-bios";
 in
 {
   imports = [
     ../../../modules/virtualisation/amazon-image.nix
     ../../../modules/virtualisation/disk-size-option.nix
     ../../../modules/image/file-options.nix
-    ../../../modules/image/repart.nix
     (lib.mkRenamedOptionModuleWith {
       sinceRelease = 2411;
       from = [
@@ -226,20 +47,6 @@ in
 
   options.amazonImage = {
     contents = mkOption {
-      type = types.listOf (
-        types.submodule {
-          options = {
-            source = mkOption {
-              type = types.path;
-              description = "File or directory to copy.";
-            };
-            target = mkOption {
-              type = types.str;
-              description = "Where to copy it, relative to the root of the image.";
-            };
-          };
-        }
-      );
       example = literalExpression ''
         [ { source = pkgs.memtest86 + "/memtest.bin";
             target = "boot/memtest.bin";
@@ -247,7 +54,10 @@ in
         ]
       '';
       default = [ ];
-      description = "Files to copy to fixed locations in the root file system of the image.";
+      description = ''
+        This option lists files to be copied to fixed locations in the
+        generated image. Glob patterns work.
+      '';
     };
 
     format = mkOption {
@@ -259,209 +69,126 @@ in
       default = "vpc";
       description = "The image format to output";
     };
+  };
 
-    registerImage = mkOption {
-      type = types.submodule (
-        { config, ... }:
-        {
-          freeformType = jsonFormat.type;
-          options = {
-            RootDeviceName = mkOption {
-              type = types.str;
-              default = "/dev/xvda";
-              description = "Device name of the root volume.";
-            };
-
-            BlockDeviceMappings = mkOption {
-              type = types.listOf jsonFormat.type;
-              default = [
-                {
-                  DeviceName = config.RootDeviceName;
-                  Ebs = {
-                    VolumeType = "gp3";
-                    VolumeSize = 4;
-                  };
-                }
-              ];
-              defaultText = literalExpression ''
-                [
-                  {
-                    DeviceName = config.amazonImage.registerImage.RootDeviceName;
-                    Ebs = {
-                      VolumeType = "gp3";
-                      VolumeSize = 4;
-                    };
-                  }
-                ]
-              '';
-              description = ''
-                Volumes of instances launched from the AMI. The uploader attaches the
-                image's snapshot to the mapping for `RootDeviceName`, whose
-                `Ebs.VolumeSize` in GiB is raised to fit the image.
-              '';
-            };
-
-            Architecture = mkOption {
-              type = types.enum [
-                "i386"
-                "x86_64"
-                "arm64"
-                "x86_64_mac"
-                "arm64_mac"
-              ];
-              default = pkgs.stdenv.hostPlatform.linuxArch;
-              defaultText = literalExpression "pkgs.stdenv.hostPlatform.linuxArch";
-              description = "Architecture of the image.";
-            };
-
-            BootMode = mkOption {
-              type = types.enum [
-                "legacy-bios"
-                "uefi"
-                "uefi-preferred"
-              ];
-              default = bootMode;
-              defaultText = literalExpression "config.ec2.bootMode";
-              description = "How instances boot the image.";
-            };
-
-            VirtualizationType = mkOption {
-              type = types.enum [
-                "hvm"
-                "paravirtual"
-              ];
-              default = "hvm";
-              description = "Virtualization type of instances.";
-            };
-
-            EnaSupport = mkOption {
-              type = types.bool;
-              default = true;
-              description = "Whether instances use the Elastic Network Adapter.";
-            };
-
-            SriovNetSupport = mkOption {
-              type = types.nullOr (types.enum [ "simple" ]);
-              default = "simple";
-              description = "Set to `null` to turn off enhanced networking with the Intel 82599 VF interface.";
-            };
-
-            ImdsSupport = mkOption {
-              type = types.nullOr (types.enum [ "v2.0" ]);
-              default = "v2.0";
-              description = "Set to `null` to let instances also use IMDSv1.";
-            };
-
-            TpmSupport = mkOption {
-              type = types.nullOr (types.enum [ "v2.0" ]);
-              default = null;
-              description = ''
-                Set to `"v2.0"` to give instances a NitroTPM. Requires
-                `ec2.bootMode = "uefi"` or `"uefi-preferred"`.
-              '';
-            };
-          };
+  # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
+  # to avoid breaking existing configs using that.
+  config.virtualisation.diskSize = lib.mkOverride 1490 (4 * 1024);
+  config.virtualisation.diskSizeAutoSupported = !config.ec2.zfs.enable;
+
+  config.system.nixos.tags = [ "amazon" ];
+  config.system.build.image = config.system.build.amazonImage;
+  config.image.extension = if cfg.format == "vpc" then "vhd" else cfg.format;
+
+  config.system.build.amazonImage =
+    let
+      configFile = pkgs.writeText "configuration.nix" ''
+        { modulesPath, ... }: {
+          imports = [ "''${modulesPath}/virtualisation/amazon-image.nix" ];
+          ${optionalString config.ec2.efi ''
+            ec2.efi = true;
+          ''}
+          ${optionalString config.ec2.zfs.enable ''
+            ec2.zfs.enable = true;
+            networking.hostId = "${config.networking.hostId}";
+          ''}
         }
-      );
-      default = { };
-      description = ''
-        Arguments to [RegisterImage](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_RegisterImage.html)
-        for AMI uploaders such as [NixOS/amis](https://github.com/NixOS/amis),
-        written to {file}`nix-support/register-image.json`. The uploader adds
-        `Name`, the image's snapshot and tags. `null` leaves an argument out.
       '';
-      example = literalExpression ''
-        {
-          TpmSupport = "v2.0";
-          BlockDeviceMappings = [
-            {
-              DeviceName = "/dev/xvda";
-              Ebs = {
-                VolumeType = "gp3";
-                VolumeSize = 8;
-              };
-            }
-          ];
-        }
-      '';
-    };
-  };
 
-  config = {
-    system.nixos.tags = [ "amazon" ];
-    system.build.image = config.system.build.amazonImage;
-    image.extension = if cfg.format == "vpc" then "vhd" else cfg.format;
+      zfsBuilder = import ../../../lib/make-multi-disk-zfs-image.nix {
+        inherit
+          lib
+          config
+          configFile
+          pkgs
+          ;
+        inherit (cfg) contents format;
+        name = config.image.baseName;
 
-    assertions = [
-      {
-        # systemd-repart skips sources it can't find, so a glob would copy nothing without an error.
-        assertion = lib.all (file: !lib.hasInfix "*" (toString file.source)) cfg.contents;
-        message = "amazonImage.contents does not support glob patterns in `source`.";
-      }
-      {
-        assertion = systemdBoot || limine.enable;
-        message = "The Amazon image boots with systemd-boot or Limine.";
-      }
-      {
-        assertion = cfg.registerImage.TpmSupport != null -> bootMode != "legacy-bios";
-        message = "amazonImage.registerImage.TpmSupport requires ec2.bootMode = \"uefi\" or \"uefi-preferred\".";
-      }
-      {
-        assertion =
-          lib.count (
-            mapping: (mapping.DeviceName or null) == cfg.registerImage.RootDeviceName
-          ) cfg.registerImage.BlockDeviceMappings == 1;
-        message = "amazonImage.registerImage.BlockDeviceMappings needs exactly one mapping for RootDeviceName.";
-      }
-    ];
+        includeChannel = true;
 
-    ec2.bootMode = mkDefault (if config.ec2.efi then "uefi" else "uefi-preferred");
-    # systemd-boot can't boot legacy BIOS.
-    boot.loader.systemd-boot.enable = mkDefault (bootMode == "uefi");
-    boot.loader.limine.enable = mkDefault (bootMode != "uefi");
+        bootSize = 1000; # 1G is the minimum EBS volume
 
-    image.repart = {
-      enable = true;
-      # repart derives image.baseName from this; keep its usual default.
-      name = options.image.baseName.default;
-      imageSize = if autoSize then "auto" else "${toString config.virtualisation.diskSize}M";
-      partitions = {
-        # Limine finds its BIOS stage 2 here.
-        bios-boot = mkIf limineBios {
-          repartConfig = {
-            Type = "21686148-6449-6e6f-744e-656564454649";
-            SizeMinBytes = "1M";
-            SizeMaxBytes = "1M";
-          };
-        };
-        # Both boot loaders read the kernels from the ESP, also under legacy BIOS.
-        esp.repartConfig = {
-          Type = "esp";
-          Format = "vfat";
-          Label = "ESP";
-          SizeMinBytes = "1G";
-          SizeMaxBytes = "1G";
-        };
-        root = {
-          inherit storePaths;
-          contents = {
-            "/etc/nixos/configuration.nix".source = configFile;
-          }
-          // lib.genAttrs' cfg.contents (
-            { source, target }: lib.nameValuePair "/${lib.removePrefix "/" target}" { inherit source; }
-          );
-          repartConfig = {
-            Type = "root";
-            Format = config.fileSystems."/".fsType;
-            Label = "nixos";
-          }
-          // lib.optionalAttrs autoSize { Minimize = "guess"; };
+        rootSize = config.virtualisation.diskSize;
+        rootPoolProperties = {
+          ashift = 12;
+          autoexpand = "on";
         };
+
+        datasets = config.ec2.zfs.datasets;
+
+        postVM = ''
+           extension=''${rootDiskImage##*.}
+           friendlyName=$out/${config.image.baseName}
+           rootDisk="$friendlyName.root.$extension"
+           bootDisk="$friendlyName.boot.$extension"
+           mv "$rootDiskImage" "$rootDisk"
+           mv "$bootDiskImage" "$bootDisk"
+
+           mkdir -p $out/nix-support
+           echo "file ${cfg.format} $bootDisk" >> $out/nix-support/hydra-build-products
+           echo "file ${cfg.format} $rootDisk" >> $out/nix-support/hydra-build-products
+
+          ${pkgs.jq}/bin/jq -n \
+            --arg system_version ${lib.escapeShellArg config.system.nixos.version} \
+            --arg system ${lib.escapeShellArg pkgs.stdenv.hostPlatform.system} \
+            --arg root_logical_bytes "$(${pkgs.qemu_kvm}/bin/qemu-img info --output json "$rootDisk" | ${pkgs.jq}/bin/jq '."virtual-size"')" \
+            --arg boot_logical_bytes "$(${pkgs.qemu_kvm}/bin/qemu-img info --output json "$bootDisk" | ${pkgs.jq}/bin/jq '."virtual-size"')" \
+            --arg boot_mode "${amiBootMode}" \
+            --arg root "$rootDisk" \
+            --arg boot "$bootDisk" \
+           '{}
+             | .label = $system_version
+             | .boot_mode = $boot_mode
+             | .system = $system
+             | .disks.boot.logical_bytes = $boot_logical_bytes
+             | .disks.boot.file = $boot
+             | .disks.root.logical_bytes = $root_logical_bytes
+             | .disks.root.file = $root
+             ' > $out/nix-support/image-info.json
+        '';
       };
-    };
 
-    system.build.amazonImage = amazonImage;
-  };
+      extBuilder = import ../../../lib/make-disk-image.nix {
+        inherit
+          lib
+          config
+          configFile
+          pkgs
+          ;
+
+        inherit (cfg) contents format;
+        inherit (config.image) baseName;
+        name = config.image.baseName;
+
+        fsType = "ext4";
+        partitionTableType = if config.ec2.efi then "efi" else "legacy+gpt";
+
+        inherit (config.virtualisation) diskSize;
+
+        postVM = ''
+           mkdir -p $out/nix-support
+           echo "file ${cfg.format} $diskImage" >> $out/nix-support/hydra-build-products
+
+          ${pkgs.jq}/bin/jq -n \
+            --arg system_version ${lib.escapeShellArg config.system.nixos.version} \
+            --arg system ${lib.escapeShellArg pkgs.stdenv.hostPlatform.system} \
+            --arg logical_bytes "$(${pkgs.qemu_kvm}/bin/qemu-img info --output json "$diskImage" | ${pkgs.jq}/bin/jq '."virtual-size"')" \
+            --arg boot_mode "${amiBootMode}" \
+            --arg file "$diskImage" \
+             '{}
+             | .label = $system_version
+             | .boot_mode = $boot_mode
+             | .system = $system
+             | .logical_bytes = $logical_bytes
+             | .file = $file
+             | .disks.root.logical_bytes = $logical_bytes
+             | .disks.root.file = $file
+             ' > $out/nix-support/image-info.json
+        '';
+      };
+    in
+    if config.ec2.zfs.enable then zfsBuilder else extBuilder;
 
   meta.maintainers = with lib.maintainers; [ arianvp ];
 }
diff --git a/nixos/modules/image/amend-repart-definitions.py b/nixos/modules/image/amend-repart-definitions.py
index e184932613af..be8a207726fd 100644
--- a/nixos/modules/image/amend-repart-definitions.py
+++ b/nixos/modules/image/amend-repart-definitions.py
@@ -13,7 +13,6 @@ files using the same mechanism.
 """
 
 import json
-import os
 import shutil
 import sys
 from pathlib import Path
@@ -46,10 +45,6 @@ def add_closure_to_definition(
     if not closure:
         return
 
-    # CopyFiles= follows a symlink source, so put symlink store paths in a
-    # directory and copy that instead.
-    symlinks = Path(f"{definition.stem}-store-symlinks").absolute()
-
     copy_files_lines: list[str] = []
     with open(closure, "r") as f:
         for line in f:
@@ -57,11 +52,6 @@ def add_closure_to_definition(
                 continue
 
             source = Path(line.strip())
-            if source.is_symlink():
-                symlinks.mkdir(exist_ok=True)
-                (symlinks / source.name).symlink_to(os.readlink(source))
-                continue
-
             option = f"CopyFiles={source}"
             if nix_store_prefix:
                 target = nix_store_prefix / source.relative_to("/nix/store/")
@@ -69,10 +59,6 @@ def add_closure_to_definition(
 
             copy_files_lines.append(f"{option}\n")
 
-    if symlinks.exists():
-        store_dir = nix_store_prefix or "/nix/store"
-        copy_files_lines.append(f"CopyFiles={symlinks}:{store_dir}\n")
-
     with open(definition, "a") as f:
         f.writelines(copy_files_lines)
 
diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
index 443c6b16b476..98a79b384fbd 100644
--- a/nixos/modules/image/repart.nix
+++ b/nixos/modules/image/repart.nix
@@ -320,7 +320,7 @@ in
         version = config.image.repart.version;
         versionInfix = if version != null then "_${version}" else "";
       in
-      lib.mkDefault (cfg.name + versionInfix);
+      cfg.name + versionInfix;
     image.extension =
       let
         compressionSuffix =
@@ -333,7 +333,7 @@ in
             ."${cfg.compression.algorithm}";
 
       in
-      lib.mkDefault ("raw" + compressionSuffix);
+      "raw" + compressionSuffix;
 
     image.repart =
       let
@@ -452,7 +452,7 @@ in
         );
       };
 
-    system.build.image = lib.mkDefault cfg.image;
+    system.build.image = cfg.image;
   };
 
   meta.maintainers = with lib.maintainers; [
diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index 6ffa5307bed2..a66687e3b36e 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -14,10 +14,6 @@
 let
   inherit (lib) mkDefault mkIf;
   cfg = config.ec2;
-  efiBoot = cfg.bootMode != "legacy-bios";
-  biosBoot = cfg.bootMode != "uefi";
-  # The Limine image has an ESP even when it boots with legacy BIOS.
-  hasEsp = efiBoot || config.boot.loader.limine.enable;
 in
 
 {
@@ -33,40 +29,35 @@ in
 
   config = {
 
-    assertions = [
-      {
-        assertion = biosBoot -> pkgs.stdenv.hostPlatform.isx86;
-        message = "ec2.bootMode = \"${cfg.bootMode}\" needs legacy BIOS, which only x86 instances have.";
-      }
-    ];
+    assertions = [ ];
 
     boot.growPartition = true;
 
-    fileSystems."/" = lib.mkDefault {
-      device = "/dev/disk/by-label/nixos";
-      fsType = "ext4";
-      autoResize = true;
-    };
+    fileSystems."/" = mkIf (!cfg.zfs.enable) (
+      lib.mkDefault {
+        device = "/dev/disk/by-label/nixos";
+        fsType = "ext4";
+        autoResize = true;
+      }
+    );
 
-    fileSystems.${config.boot.loader.efi.efiSysMountPoint} = mkIf hasEsp (
+    fileSystems."/boot" = mkIf (cfg.efi || cfg.zfs.enable) (
       lib.mkDefault {
+        # The ZFS image uses a partition labeled ESP whether or not we're
+        # booting with EFI.
         device = "/dev/disk/by-label/ESP";
         fsType = "vfat";
-        options = [
-          "fmask=0077"
-          "dmask=0077"
-        ];
       }
     );
 
+    services.zfs.expandOnBoot = mkIf cfg.zfs.enable "all";
+
+    boot.zfs.devNodes = mkIf cfg.zfs.enable "/dev/";
+
     boot.extraModulePackages = [
       config.boot.kernelPackages.ena
     ];
-    boot.initrd.availableKernelModules = [
-      "nvme"
-    ]
-    # Xen instance types, such as t2, need it to find the root disk.
-    ++ lib.optional pkgs.stdenv.hostPlatform.isx86 "xen-blkfront";
+    boot.initrd.availableKernelModules = [ "nvme" ];
     boot.kernelParams =
       let
         # Amazon recommends setting this to the highest possible value for a good EBS
@@ -90,22 +81,15 @@ in
       "xen_fbfront"
     ];
 
-    boot.loader.grub.device = if biosBoot then "/dev/xvda" else "nodev";
-    boot.loader.grub.efiSupport = efiBoot;
-    boot.loader.grub.efiInstallAsRemovable = efiBoot;
+    boot.loader.grub.device = if cfg.efi then "nodev" else "/dev/xvda";
+    boot.loader.grub.efiSupport = cfg.efi;
+    boot.loader.grub.efiInstallAsRemovable = cfg.efi;
     boot.loader.timeout = 1;
     boot.loader.grub.extraConfig = ''
       serial --unit=0 --speed=115200 --word=8 --parity=no --stop=1
       terminal_output console serial
       terminal_input console serial
     '';
-    boot.loader.limine = {
-      efiSupport = efiBoot;
-      efiInstallAsRemovable = efiBoot;
-      biosSupport = biosBoot;
-      biosDevice = if biosBoot then "/dev/xvda" else "nodev";
-      extraConfig = "serial: yes";
-    };
 
     systemd.services.fetch-ec2-metadata = {
       wantedBy = [ "multi-user.target" ];
diff --git a/nixos/modules/virtualisation/amazon-options.nix b/nixos/modules/virtualisation/amazon-options.nix
index fe900558fc22..1e41c1324ceb 100644
--- a/nixos/modules/virtualisation/amazon-options.nix
+++ b/nixos/modules/virtualisation/amazon-options.nix
@@ -6,23 +6,49 @@
 }:
 let
   inherit (lib) literalExpression types;
-  zfsRemoved = ''
-    The ZFS Amazon image was removed. On an instance built from it, replace
-    `ec2.zfs.enable = true;` with:
-
-      fileSystems."/boot" = { device = "/dev/disk/by-label/ESP"; fsType = "vfat"; };
-      services.zfs.expandOnBoot = "all";
-      boot.zfs.devNodes = "/dev/";
-  '';
 in
 {
-  imports = [
-    (lib.mkRemovedOptionModule [ "ec2" "zfs" "enable" ] zfsRemoved)
-    (lib.mkRemovedOptionModule [ "ec2" "zfs" "datasets" ] zfsRemoved)
-  ];
-
   options = {
     ec2 = {
+      zfs = {
+        enable = lib.mkOption {
+          default = false;
+          internal = true;
+          description = ''
+            Whether the EC2 instance uses a ZFS root.
+          '';
+        };
+
+        datasets = lib.mkOption {
+          description = ''
+            Datasets to create under the `tank` and `boot` zpools.
+
+            **NOTE:** This option is used only at image creation time, and
+            does not attempt to declaratively create or manage datasets
+            on an existing system.
+          '';
+
+          default = { };
+
+          type = types.attrsOf (
+            types.submodule {
+              options = {
+                mount = lib.mkOption {
+                  description = "Where to mount this dataset.";
+                  type = types.nullOr types.str;
+                  default = null;
+                };
+
+                properties = lib.mkOption {
+                  description = "Properties to set on this dataset.";
+                  type = types.attrsOf types.str;
+                  default = { };
+                };
+              };
+            }
+          );
+        };
+      };
       efi = lib.mkOption {
         default = pkgs.stdenv.hostPlatform.isAarch64;
         defaultText = literalExpression "pkgs.stdenv.hostPlatform.isAarch64";
@@ -31,20 +57,6 @@ in
           Whether the EC2 instance is using EFI.
         '';
       };
-      bootMode = lib.mkOption {
-        type = types.enum [
-          "legacy-bios"
-          "uefi"
-          "uefi-preferred"
-        ];
-        default = if config.ec2.efi then "uefi" else "legacy-bios";
-        defaultText = literalExpression ''if config.ec2.efi then "uefi" else "legacy-bios"'';
-        description = ''
-          The boot mode the instance uses on EC2. `uefi-preferred` installs the
-          boot loader for both UEFI and legacy BIOS, so the instance boots on
-          every instance type.
-        '';
-      };
       hvm = lib.mkOption {
         description = "Unused legacy option. While support for non-hvm has been dropped, we keep this option around so that NixOps remains compatible with a somewhat recent `nixpkgs` and machines with an old `stateVersion`.";
         internal = true;
@@ -53,4 +65,20 @@ in
       };
     };
   };
+
+  config = lib.mkIf config.ec2.zfs.enable {
+    networking.hostId = lib.mkDefault "00000000";
+
+    fileSystems =
+      let
+        mountable = lib.filterAttrs (_: value: ((value.mount or null) != null)) config.ec2.zfs.datasets;
+      in
+      lib.mapAttrs' (
+        dataset: opts:
+        lib.nameValuePair opts.mount {
+          device = dataset;
+          fsType = "zfs";
+        }
+      ) mountable;
+  };
 }
diff --git a/nixos/release.nix b/nixos/release.nix
index 63d1577eadc4..58cf13a85da9 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -352,6 +352,24 @@ rec {
     )
 
   );
+  amazonImageZfs = forMatchingSystems [ "x86_64-linux" "aarch64-linux" ] (
+    system:
+
+    with import ./.. { inherit system; };
+
+    hydraJob (
+      (import ./lib/eval-config.nix {
+        inherit system;
+        modules = [
+          configuration
+          versionModule
+          ./maintainers/scripts/ec2/amazon-image-zfs.nix
+        ];
+      }).config.system.build.amazonImage
+    )
+
+  );
+
   # An image that can be imported into incus and used for container creation
   incusContainerImage =
     forMatchingSystems
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index efc2fc11548c..481e356ce582 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -603,10 +603,6 @@ in
   easytier-modular = runTest ./easytier-modular.nix;
   ec2-config = (handleTestOn [ "x86_64-linux" ] ./ec2.nix { }).boot-ec2-config or { };
   ec2-image = runTest ./ec2-image.nix;
-  ec2-image-systemd-boot = runTest {
-    imports = [ ./ec2-image.nix ];
-    _module.args.bootMode = "uefi";
-  };
   ec2-nixops = (handleTestOn [ "x86_64-linux" ] ./ec2.nix { }).boot-ec2-nixops or { };
   echoip = runTest ./echoip.nix;
   ejabberd = runTest ./xmpp/ejabberd.nix;
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index 870d1d785ab3..b711ceadc2d5 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -6,7 +6,6 @@
   config,
   lib,
   hostPkgs,
-  bootMode,
   ...
 }:
 
@@ -25,22 +24,6 @@ let
         ../modules/testing/test-instrumentation.nix
         ../modules/profiles/qemu-guest.nix
         {
-          ec2.bootMode = lib.mkIf (bootMode != null) bootMode;
-          amazonImage.registerImage = lib.mkIf (bootMode == "uefi") {
-            TpmSupport = "v2.0";
-            # Smaller than the image, so register-image.json has to raise it.
-            BlockDeviceMappings = [
-              {
-                DeviceName = "/dev/xvda";
-                Ebs = {
-                  VolumeType = "gp3";
-                  VolumeSize = 1;
-                };
-              }
-            ];
-          };
-          # The default variant already covers the channel.
-          nix.channel.enable = bootMode != "uefi";
           amazonImage.format = "qcow2";
 
           # In a NixOS test the serial console is occupied by the "backdoor"
@@ -77,19 +60,9 @@ let
 
   image = "${imageCfg.system.build.amazonImage}/${imageCfg.image.fileName}";
 
-  # Hashing the store takes a while, so one variant covers it.
-  verifyFlags = lib.optionalString (bootMode == "uefi") " --check-contents";
-
-  registerImage = imageCfg.amazonImage.registerImage;
-  expectedRegisterImage = lib.filterAttrs (
-    name: value: value != null && name != "BlockDeviceMappings"
-  ) registerImage;
-
 in
 {
-  _module.args.bootMode = lib.mkDefault null;
-
-  name = "ec2-image" + lib.optionalString (bootMode == "uefi") "-systemd-boot";
+  name = "ec2-image";
   meta = {
     maintainers = with lib.maintainers; [
       roberth
@@ -118,7 +91,6 @@ in
   testScript =
     { nodes, ... }:
     ''
-      import json
       import os
       import re
       import subprocess
@@ -222,11 +194,8 @@ in
               + f" -netdev 'user,id=ec2meta,net=169.0.0.0/8,guestfwd=tcp:169.254.169.254:80-cmd:${lib.getExe imdsServer} {metadata_dir}'"
           )
 
-          # nixosTests.ec2-nixops covers the BIOS boot of the same image.
           start_command = (
               f"{QEMU}/bin/qemu-kvm -m 1024"
-              + " -drive if=pflash,format=raw,unit=0,readonly=on,file=${hostPkgs.OVMF.firmware}"
-              + " -drive if=pflash,format=raw,unit=1,readonly=on,file=${hostPkgs.OVMF.variables}"
               + f" -drive file={disk_image},if=virtio,werror=report"
               + vlan_net
               + metadata_net
@@ -326,39 +295,7 @@ in
               assert "Hello from test-instance" in ssh_result, f"Unexpected SSH result: {ssh_result}"
 
           with subtest("Basic EC2 functionality"):
-              machine.succeed("test -d /sys/firmware/efi")
-              machine.succeed("findmnt ${imageCfg.boot.loader.efi.efiSysMountPoint}")
-              machine.succeed("test $(stat -c %a ${imageCfg.boot.loader.efi.efiSysMountPoint}) = 700")
-              # The test resizes the disk to 10G, so the root file system must grow past the image.
-              root_bytes = int(machine.succeed("findmnt / -n -b -o SIZE"))
-              assert root_bytes > 8 * 1024**3, f"root file system did not grow: {root_bytes} bytes"
-
-          with subtest("Image metadata"):
-              nix_support = "${imageCfg.system.build.amazonImage}/nix-support"
-              with open(f"{nix_support}/image-info.json") as f:
-                  image_info = json.load(f)
-              assert isinstance(image_info["logical_bytes"], str), image_info
-              assert image_info["disks"]["root"]["logical_bytes"] == image_info["logical_bytes"], image_info
-              assert image_info["format"] == "QCOW2", image_info
-              with open(f"{nix_support}/register-image.json") as f:
-                  args = json.load(f)
-              expected = json.loads('${builtins.toJSON expectedRegisterImage}')
-              assert expected.items() <= args.items(), args
-              assert None not in args.values(), args
-              [root] = [m for m in args["BlockDeviceMappings"] if m["DeviceName"] == args["RootDeviceName"]]
-              size_gib = root["Ebs"]["VolumeSize"]
-              # RegisterImage rejects a root volume smaller than the snapshot.
-              assert size_gib * 1024**3 >= int(image_info["logical_bytes"]), args
-              assert size_gib >= ${toString (lib.head registerImage.BlockDeviceMappings).Ebs.VolumeSize}, args
-
-          with subtest("Store paths and profiles"):
-              machine.succeed("nix-store --check-validity ${imageCfg.system.build.toplevel}")
-              machine.succeed("nix-store --verify${verifyFlags}")
-              machine.succeed("test $(readlink -f /nix/var/nix/profiles/system) = ${imageCfg.system.build.toplevel}")
-              machine.fail("test -e /nix/var/nix/profiles/system-2-link")
-              ${lib.optionalString imageCfg.nix.channel.enable ''
-                machine.succeed("test -e /root/.nix-defexpr/channels/nixos/default.nix", "test $(stat -c %a /root) = 700")
-              ''}
+              machine.succeed("findmnt / -o SIZE -n | grep -E '[0-9]+G'")
 
           with subtest("Decompression of gzip-compressed user-data"):
               import gzip as gzip_mod
diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index 71b8203678e9..1a84033ffed5 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -18,6 +18,16 @@ let
         ../modules/testing/test-instrumentation.nix
         ../modules/profiles/qemu-guest.nix
         {
+          # Hack to make the partition resizing work in QEMU.
+          boot.initrd.services.udev.rules = ''
+            KERNEL==vda, SYMLINK+=xvda
+            KERNEL==vda1, SYMLINK+=xvda1
+          '';
+          services.udev.extraRules = ''
+            KERNEL==vda, SYMLINK+=xvda
+            KERNEL==vda1, SYMLINK+=xvda1
+          '';
+
           amazonImage.format = "qcow2";
 
           # In a NixOS test the serial console is occupied by the "backdoor"
@@ -102,7 +112,7 @@ in
       # Test whether the root disk was resized.
       blocks, block_size = map(int, machine.succeed("stat -c %b:%S -f /").split(":"))
       GB = 1024 ** 3
-      assert 8 * GB <= blocks * block_size <= 10 * GB
+      assert 9.7 * GB <= blocks * block_size <= 10 * GB
 
       # Just to make sure resizing is idempotent.
       machine.shutdown()
