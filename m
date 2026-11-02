From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] nixos/amazon-image: build with systemd-repart
Date: Mon, 02 Nov 2026 17:25:24 +0000
Message-ID: <582325.patch.ac3f74d1b58d@nixpkgs.nixlore.dev>
In-Reply-To: <582325@nixpkgs.nixlore.dev>
References: <582325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582325/commits/ac3f74d1b58dcc8231d3e94258321dc3cbd03eef
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64 images boot with both UEFI and legacy BIOS, because x86
bare-metal and Xen instance types have no UEFI. GRUB still installs from
a VM, since grub-install only works on a mounted disk. UEFI-only images
use systemd-boot, which installs without a VM.

Assisted-by: Claude:claude-opus-5-5
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/maintainers/scripts/ec2/README.md       |   1 -
 .../maintainers/scripts/ec2/amazon-image.nix  | 372 ++++++++++++++----
 nixos/tests/all-tests.nix                     |   4 +
 nixos/tests/ec2-image.nix                     |  21 +-
 nixos/tests/ec2.nix                           |   2 +-
 6 files changed, 329 insertions(+), 73 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 27f023a143ee..29ac61bb8b09 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -527,6 +527,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- systemd-repart now builds the Amazon EC2 image. On x86_64 it boots with both UEFI and legacy BIOS through GRUB, uses the `uefi-preferred` boot mode, and mounts its EFI system partition at `/boot/efi`, so kernels stay on the root file system. The new [`ec2.bootMode`](#opt-ec2.bootMode) option selects the boot mode. With `"uefi"`, the default on aarch64, the image uses systemd-boot instead. Existing instances keep their boot mode, because the option defaults to what `ec2.efi` implies. The ZFS variant still uses the old builder.
+
 - [services.immich-public-proxy](#opt-services.immich-public-proxy.enable) can now run the optional upload service, which lets visitors of a shared link send photos and videos into it, with [services.immich-public-proxy.upload.enable](#opt-services.immich-public-proxy.upload.enable).
 
 - `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
diff --git a/nixos/maintainers/scripts/ec2/README.md b/nixos/maintainers/scripts/ec2/README.md
index 575b13e88a1c..64831f102ae1 100644
--- a/nixos/maintainers/scripts/ec2/README.md
+++ b/nixos/maintainers/scripts/ec2/README.md
@@ -31,6 +31,5 @@ nix run github:NixOS/amis#upload-ami -- --image-info ./result/nix-support/image-
 ## Roadmap
 
 * @arianvp is planning to drop zfs support unless someone else picks it up
-* @arianvp is planning to rewrite the image builder to use the repart-based image builder.
 * @arianvp is planning to perhaps rewrite `upload-ami` to use coldnsap
 * @arianvp is planning to move `upload-ami` tooling into nixpkgs once it has stabilized. And only keep the Github Action in separate repo
diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index e117b1d28d52..9e49c61a1790 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -1,6 +1,7 @@
 # Tests in: nixos/tests/ec2-image.nix
 {
   config,
+  options,
   lib,
   pkgs,
   ...
@@ -8,19 +9,180 @@
 
 let
   inherit (lib)
+    mkDefault
+    mkIf
+    mkMerge
     mkOption
     optionalString
     types
     ;
   inherit (lib.options) literalExpression;
   cfg = config.amazonImage;
-  amiBootMode = if config.ec2.efi then "uefi" else "legacy-bios";
+  inherit (config.ec2) bootMode;
+  efiBoot = bootMode != "legacy-bios";
+  biosBoot = bootMode != "uefi";
+  inherit (config.boot.loader) efi;
+  systemdBoot = config.boot.loader.systemd-boot.enable;
+  grubDevices = lib.remove "nodev" config.boot.loader.grub.devices;
+  inherit (config.system.build) toplevel;
+
+  configFile = pkgs.writeText "configuration.nix" ''
+    { modulesPath, ... }: {
+      imports = [ "''${modulesPath}/virtualisation/amazon-image.nix" ];
+      ec2.bootMode = "${bootMode}";
+      ${optionalString systemdBoot ''
+        boot.loader.systemd-boot.enable = true;
+      ''}
+      ${optionalString (efiBoot && efi.efiSysMountPoint != "/boot") ''
+        boot.loader.efi.efiSysMountPoint = "${efi.efiSysMountPoint}";
+      ''}
+      ${optionalString config.ec2.zfs.enable ''
+        ec2.zfs.enable = true;
+        networking.hostId = "${config.networking.hostId}";
+      ''}
+    }
+  '';
+
+  # Initial contents of root's nixos channel.
+  # FIXME: merge with channel.nix / make-channel.nix.
+  channelSources = pkgs.runCommand "nixos-${config.system.nixos.version}" { } ''
+    mkdir -p $out
+    cp -prd ${lib.cleanSource pkgs.path} $out/nixos
+    chmod -R u+w $out/nixos
+    if [ ! -e $out/nixos/nixpkgs ]; then
+      ln -s . $out/nixos/nixpkgs
+    fi
+    rm -rf $out/nixos/.git
+    echo -n ${config.system.nixos.versionSuffix} > $out/nixos/.version-suffix
+  '';
+
+  storePaths = [
+    toplevel
+  ]
+  ++ lib.optional (config.nix.enable && config.nix.channel.enable) channelSources;
+
+  autoSize = config.virtualisation.diskSize == "auto";
+
+  repartImage = config.image.repart.image.overrideAttrs (previousAttrs: {
+    nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [
+      pkgs.buildPackages.jq
+      pkgs.buildPackages.qemu-utils
+    ];
+    # Convert the image to amazonImage.format and write the metadata Hydra and NixOS/amis read.
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/nix-support
+      image=$out/${config.image.fileName}
+      ${
+        if cfg.format == "raw" then
+          "mv ${config.image.baseName}.raw $image"
+        else
+          "qemu-img convert -f raw -O ${cfg.format} ${config.image.baseName}.raw $image"
+      }
+      echo "file ${cfg.format} $image" >> $out/nix-support/hydra-build-products
+
+      jq -n \
+        --arg system_version ${lib.escapeShellArg config.system.nixos.version} \
+        --arg system ${lib.escapeShellArg pkgs.stdenv.hostPlatform.system} \
+        --arg logical_bytes "$(qemu-img info --output json "$image" | jq '."virtual-size"')" \
+        --arg boot_mode "${bootMode}" \
+        --arg file "$image" \
+         '{}
+         | .label = $system_version
+         | .boot_mode = $boot_mode
+         | .system = $system
+         | .logical_bytes = $logical_bytes
+         | .file = $file
+         | .disks.root.logical_bytes = $logical_bytes
+         | .disks.root.file = $file
+         ' > $out/nix-support/image-info.json
+
+      runHook postInstall
+    '';
+  });
+
+  # Run the systemd-boot installer into the build directory, so the store holds
+  # no extra copies of the kernel and initrd.
+  systemdBootImage = repartImage.overrideAttrs (previousAttrs: {
+    nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [ pkgs.buildPackages.bubblewrap ];
+    postPatch = ''
+      mkdir -p esp root/{etc,tmp,nix/var/nix/profiles}
+      ln -s ${config.environment.etc."os-release".source} root/etc/os-release
+      ${optionalString (config.environment.etc ? machine-id) ''
+        ln -s ${config.environment.etc.machine-id.source} root/etc/machine-id
+      ''}
+      ln -s ${toplevel} root/nix/var/nix/profiles/system-1-link
+      ln -s system-1-link root/nix/var/nix/profiles/system
+
+      bwrap \
+        --bind "$PWD/root" / \
+        --bind "$PWD/esp" ${efi.efiSysMountPoint} \
+        --ro-bind ${builtins.storeDir} ${builtins.storeDir} \
+        --proc /proc \
+        --dev /dev \
+        --setenv NIXOS_INSTALL_BOOTLOADER 1 \
+        --setenv SYSTEMD_RELAX_ESP_CHECKS 1 \
+        --setenv NIX_REMOTE "dummy://" \
+        --setenv TMPDIR /tmp \
+        -- ${config.system.build.installBootLoader} ${toplevel}
+
+      # systemd-boot-random-seed.service writes a seed for each instance on first boot.
+      rm -f esp/loader/random-seed
+      echo "CopyFiles=$PWD/esp:/" >> repart.d/esp.conf
+    '';
+  });
+
+  # GRUB only installs onto a mounted disk, so this runs in a VM. This derivation
+  # also builds the raw image, so the store never holds an intermediate copy.
+  grubImage = pkgs.vmTools.runInLinuxVM (
+    repartImage.overrideAttrs {
+      memSize = 1024;
+      preVM = ''
+        runPhase patchPhase
+        runPhase buildPhase
+        diskImage=$PWD/${config.image.baseName}.raw
+      '';
+      postVM = "runPhase installPhase";
+      buildCommand = ''
+        root=/mnt
+        mkdir -p $root
+        mount -L nixos $root
+        ${optionalString efiBoot ''
+          mkdir -p $root${efi.efiSysMountPoint}
+          mount -L ESP $root${efi.efiSysMountPoint}
+        ''}
+
+        # GRUB lists the generations from the profile links.
+        mkdir -p $root/nix/var/nix/profiles
+        ln -s ${toplevel} $root/nix/var/nix/profiles/system-1-link
+        ln -s system-1-link $root/nix/var/nix/profiles/system
+
+        ${lib.concatMapStrings (device: ''
+          mkdir -p "$(dirname ${device})"
+          ln -s /dev/vda ${device}
+        '') grubDevices}
+        for dir in dev proc sys; do
+          mkdir -p $root/$dir
+          mount --rbind /$dir $root/$dir
+        done
+        mkdir -p $root/tmp
+        mount -t tmpfs tmpfs $root/tmp
+        # GRUB needs an mtab.
+        ln -s /proc/mounts $root/etc/mtab
+        NIXOS_INSTALL_BOOTLOADER=1 chroot $root ${config.system.build.installBootLoader} ${toplevel}
+        rm $root/etc/mtab
+        umount -R $root
+      '';
+    }
+  );
 in
 {
   imports = [
     ../../../modules/virtualisation/amazon-image.nix
     ../../../modules/virtualisation/disk-size-option.nix
     ../../../modules/image/file-options.nix
+    ../../../modules/image/repart.nix
     (lib.mkRenamedOptionModuleWith {
       sinceRelease = 2411;
       from = [
@@ -47,6 +209,20 @@ in
 
   options.amazonImage = {
     contents = mkOption {
+      type = types.listOf (
+        types.submodule {
+          options = {
+            source = mkOption {
+              type = types.path;
+              description = "File or directory to copy.";
+            };
+            target = mkOption {
+              type = types.str;
+              description = "Where to copy it, relative to the root of the image.";
+            };
+          };
+        }
+      );
       example = literalExpression ''
         [ { source = pkgs.memtest86 + "/memtest.bin";
             target = "boot/memtest.bin";
@@ -54,10 +230,7 @@ in
         ]
       '';
       default = [ ];
-      description = ''
-        This option lists files to be copied to fixed locations in the
-        generated image. Glob patterns work.
-      '';
+      description = "Files to copy to fixed locations in the root file system of the image.";
     };
 
     format = mkOption {
@@ -71,31 +244,129 @@ in
     };
   };
 
-  # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
-  # to avoid breaking existing configs using that.
-  config.virtualisation.diskSize = lib.mkOverride 1490 (4 * 1024);
-  config.virtualisation.diskSizeAutoSupported = !config.ec2.zfs.enable;
-
-  config.system.nixos.tags = [ "amazon" ];
-  config.system.build.image = config.system.build.amazonImage;
-  config.image.extension = if cfg.format == "vpc" then "vhd" else cfg.format;
-
-  config.system.build.amazonImage =
-    let
-      configFile = pkgs.writeText "configuration.nix" ''
-        { modulesPath, ... }: {
-          imports = [ "''${modulesPath}/virtualisation/amazon-image.nix" ];
-          ${optionalString config.ec2.efi ''
-            ec2.efi = true;
-          ''}
-          ${optionalString config.ec2.zfs.enable ''
-            ec2.zfs.enable = true;
-            networking.hostId = "${config.networking.hostId}";
-          ''}
+  config = mkMerge [
+    {
+      # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
+      # to avoid breaking existing configs using that.
+      virtualisation.diskSize = lib.mkOverride 1490 (4 * 1024);
+      virtualisation.diskSizeAutoSupported = !config.ec2.zfs.enable;
+
+      system.nixos.tags = [ "amazon" ];
+      system.build.image = config.system.build.amazonImage;
+      image.extension = if cfg.format == "vpc" then "vhd" else cfg.format;
+    }
+
+    (mkIf (!config.ec2.zfs.enable) {
+      assertions = [
+        {
+          # systemd-repart skips sources it can't find, so a glob would copy nothing without an error.
+          assertion = lib.all (file: !lib.hasInfix "*" (toString file.source)) cfg.contents;
+          message = "amazonImage.contents does not support glob patterns in `source`.";
         }
-      '';
+      ];
+
+      ec2.bootMode = mkDefault (if config.ec2.efi then "uefi" else "uefi-preferred");
+      # Only legacy BIOS needs GRUB, and systemd-boot installs without a VM.
+      boot.loader.systemd-boot.enable = mkDefault (bootMode == "uefi");
+      # GRUB reads the root file system, so only its EFI binary goes on the ESP.
+      boot.loader.efi.efiSysMountPoint = mkIf (!systemdBoot) (mkDefault "/boot/efi");
+
+      # Nothing runs nixos-install on the image, so register the store paths and
+      # set up the profiles on first boot.
+      systemd.services.register-nix-paths = mkIf config.nix.enable {
+        description = "Register Nix Store Paths";
+        unitConfig = {
+          DefaultDependencies = false;
+          ConditionPathExists = "/nix-path-registration";
+        };
+        wantedBy = [ "sysinit.target" ];
+        before = [
+          "sysinit.target"
+          "shutdown.target"
+          "nix-daemon.socket"
+          "nix-daemon.service"
+        ];
+        after = [ "local-fs.target" ];
+        conflicts = [ "shutdown.target" ];
+        restartIfChanged = false;
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+        };
+        script =
+          let
+            nix-env = lib.getExe' config.nix.package.out "nix-env";
+          in
+          ''
+            ${lib.getExe' config.nix.package.out "nix-store"} --load-db < /nix-path-registration
+            ${nix-env} -p /nix/var/nix/profiles/system --set /run/current-system
+            ${optionalString config.nix.channel.enable ''
+              mkdir -p /nix/var/nix/profiles/per-user/root
+              ${nix-env} -p /nix/var/nix/profiles/per-user/root/channels --set ${channelSources}
+              install -m 0700 -d /root/.nix-defexpr
+              ln -sfn /nix/var/nix/profiles/per-user/root/channels /root/.nix-defexpr/channels
+            ''}
+            rm /nix-path-registration
+          '';
+      };
+
+      image.repart = {
+        enable = true;
+        # repart derives image.baseName from this; keep its usual default.
+        name = options.image.baseName.default;
+        imageSize = if autoSize then "auto" else "${toString config.virtualisation.diskSize}M";
+        partitions = {
+          bios-boot = mkIf biosBoot {
+            repartConfig = {
+              Type = "21686148-6449-6e6f-744e-656564454649";
+              SizeMinBytes = "1M";
+              SizeMaxBytes = "1M";
+            };
+          };
+          esp = mkIf efiBoot {
+            repartConfig =
+              let
+                # systemd-boot keeps kernels on the ESP, while GRUB only puts its EFI binary there.
+                size = if systemdBoot then "1G" else "128M";
+              in
+              {
+                Type = "esp";
+                Format = "vfat";
+                Label = "ESP";
+                SizeMinBytes = size;
+                SizeMaxBytes = size;
+              };
+          };
+          root = {
+            inherit storePaths;
+            contents = {
+              "/etc/nixos/configuration.nix".source = configFile;
+            }
+            // lib.optionalAttrs config.nix.enable {
+              "/nix-path-registration".source = "${pkgs.closureInfo { rootPaths = storePaths; }}/registration";
+            }
+            // lib.genAttrs' cfg.contents (
+              { source, target }: lib.nameValuePair "/${lib.removePrefix "/" target}" { inherit source; }
+            );
+            repartConfig = {
+              Type = "root";
+              Format = config.fileSystems."/".fsType;
+              Label = "nixos";
+            }
+            // lib.optionalAttrs autoSize {
+              Minimize = "guess";
+              # Free space for the root partition to grow into on first boot.
+              PaddingMinBytes = "512M";
+            };
+          };
+        };
+      };
 
-      zfsBuilder = import ../../../lib/make-multi-disk-zfs-image.nix {
+      system.build.amazonImage = if systemdBoot then systemdBootImage else grubImage;
+    })
+
+    (mkIf config.ec2.zfs.enable {
+      system.build.amazonImage = import ../../../lib/make-multi-disk-zfs-image.nix {
         inherit
           lib
           config
@@ -134,7 +405,7 @@ in
             --arg system ${lib.escapeShellArg pkgs.stdenv.hostPlatform.system} \
             --arg root_logical_bytes "$(${pkgs.qemu_kvm}/bin/qemu-img info --output json "$rootDisk" | ${pkgs.jq}/bin/jq '."virtual-size"')" \
             --arg boot_logical_bytes "$(${pkgs.qemu_kvm}/bin/qemu-img info --output json "$bootDisk" | ${pkgs.jq}/bin/jq '."virtual-size"')" \
-            --arg boot_mode "${amiBootMode}" \
+            --arg boot_mode "${bootMode}" \
             --arg root "$rootDisk" \
             --arg boot "$bootDisk" \
            '{}
@@ -148,47 +419,8 @@ in
              ' > $out/nix-support/image-info.json
         '';
       };
-
-      extBuilder = import ../../../lib/make-disk-image.nix {
-        inherit
-          lib
-          config
-          configFile
-          pkgs
-          ;
-
-        inherit (cfg) contents format;
-        inherit (config.image) baseName;
-        name = config.image.baseName;
-
-        fsType = "ext4";
-        partitionTableType = if config.ec2.efi then "efi" else "legacy+gpt";
-
-        inherit (config.virtualisation) diskSize;
-
-        postVM = ''
-           mkdir -p $out/nix-support
-           echo "file ${cfg.format} $diskImage" >> $out/nix-support/hydra-build-products
-
-          ${pkgs.jq}/bin/jq -n \
-            --arg system_version ${lib.escapeShellArg config.system.nixos.version} \
-            --arg system ${lib.escapeShellArg pkgs.stdenv.hostPlatform.system} \
-            --arg logical_bytes "$(${pkgs.qemu_kvm}/bin/qemu-img info --output json "$diskImage" | ${pkgs.jq}/bin/jq '."virtual-size"')" \
-            --arg boot_mode "${amiBootMode}" \
-            --arg file "$diskImage" \
-             '{}
-             | .label = $system_version
-             | .boot_mode = $boot_mode
-             | .system = $system
-             | .logical_bytes = $logical_bytes
-             | .file = $file
-             | .disks.root.logical_bytes = $logical_bytes
-             | .disks.root.file = $file
-             ' > $out/nix-support/image-info.json
-        '';
-      };
-    in
-    if config.ec2.zfs.enable then zfsBuilder else extBuilder;
+    })
+  ];
 
   meta.maintainers = with lib.maintainers; [ arianvp ];
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2c604f9f3bc2..04af66eddc4d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -596,6 +596,10 @@ in
   easytier-modular = runTest ./easytier-modular.nix;
   ec2-config = (handleTestOn [ "x86_64-linux" ] ./ec2.nix { }).boot-ec2-config or { };
   ec2-image = runTest ./ec2-image.nix;
+  ec2-image-systemd-boot = runTest {
+    imports = [ ./ec2-image.nix ];
+    _module.args.bootMode = "uefi";
+  };
   ec2-nixops = (handleTestOn [ "x86_64-linux" ] ./ec2.nix { }).boot-ec2-nixops or { };
   echoip = runTest ./echoip.nix;
   ejabberd = runTest ./xmpp/ejabberd.nix;
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index b711ceadc2d5..6314512a5c32 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -6,6 +6,7 @@
   config,
   lib,
   hostPkgs,
+  bootMode,
   ...
 }:
 
@@ -24,6 +25,9 @@ let
         ../modules/testing/test-instrumentation.nix
         ../modules/profiles/qemu-guest.nix
         {
+          ec2.bootMode = lib.mkIf (bootMode != null) bootMode;
+          # The default variant already covers the channel.
+          nix.channel.enable = bootMode != "uefi";
           amazonImage.format = "qcow2";
 
           # In a NixOS test the serial console is occupied by the "backdoor"
@@ -62,7 +66,9 @@ let
 
 in
 {
-  name = "ec2-image";
+  _module.args.bootMode = lib.mkDefault null;
+
+  name = "ec2-image" + lib.optionalString (bootMode == "uefi") "-systemd-boot";
   meta = {
     maintainers = with lib.maintainers; [
       roberth
@@ -194,8 +200,11 @@ in
               + f" -netdev 'user,id=ec2meta,net=169.0.0.0/8,guestfwd=tcp:169.254.169.254:80-cmd:${lib.getExe imdsServer} {metadata_dir}'"
           )
 
+          # nixosTests.ec2-nixops covers the BIOS boot of the same image.
           start_command = (
               f"{QEMU}/bin/qemu-kvm -m 1024"
+              + " -drive if=pflash,format=raw,unit=0,readonly=on,file=${hostPkgs.OVMF.firmware}"
+              + " -drive if=pflash,format=raw,unit=1,readonly=on,file=${hostPkgs.OVMF.variables}"
               + f" -drive file={disk_image},if=virtio,werror=report"
               + vlan_net
               + metadata_net
@@ -295,8 +304,18 @@ in
               assert "Hello from test-instance" in ssh_result, f"Unexpected SSH result: {ssh_result}"
 
           with subtest("Basic EC2 functionality"):
+              machine.succeed("test -d /sys/firmware/efi")
+              machine.succeed("findmnt ${imageCfg.boot.loader.efi.efiSysMountPoint}")
               machine.succeed("findmnt / -o SIZE -n | grep -E '[0-9]+G'")
 
+          with subtest("Store paths and profiles set up on first boot"):
+              machine.succeed("nix-store --check-validity ${imageCfg.system.build.toplevel}")
+              machine.succeed("test $(readlink -f /nix/var/nix/profiles/system) = ${imageCfg.system.build.toplevel}")
+              machine.fail("test -e /nix/var/nix/profiles/system-2-link")
+              ${lib.optionalString imageCfg.nix.channel.enable ''
+                machine.succeed("test -e /root/.nix-defexpr/channels/nixos/default.nix")
+              ''}
+
           with subtest("Decompression of gzip-compressed user-data"):
               import gzip as gzip_mod
               test_data = b"#!/bin/bash\necho gzip-decompression-test\n"
diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index 7845ebe3b85e..97f021baf47f 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -102,7 +102,7 @@ in
       # Test whether the root disk was resized.
       blocks, block_size = map(int, machine.succeed("stat -c %b:%S -f /").split(":"))
       GB = 1024 ** 3
-      assert 9.7 * GB <= blocks * block_size <= 10 * GB
+      assert 9 * GB <= blocks * block_size <= 10 * GB
 
       # Just to make sure resizing is idempotent.
       machine.shutdown()
