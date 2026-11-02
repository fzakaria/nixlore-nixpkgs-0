From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] nixos/amazon-image: boot hybrid images with Limine
Date: Mon, 02 Nov 2026 17:25:27 +0000
Message-ID: <582325.patch.d98a617f2e94@nixpkgs.nixlore.dev>
In-Reply-To: <582325@nixpkgs.nixlore.dev>
References: <582325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582325/commits/d98a617f2e94f105304e1802c76b19150ceb963a
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

limine bios-install writes straight to the image file, so building
the image no longer needs a VM.

Assisted-by: Claude:claude-opus-5-5
---
 .../manual/release-notes/rl-2611.section.md   |   2 +-
 .../maintainers/scripts/ec2/amazon-image.nix  | 155 +++++++-----------
 nixos/modules/virtualisation/amazon-image.nix |  13 +-
 .../modules/virtualisation/amazon-options.nix |   6 +-
 nixos/tests/ec2.nix                           |   2 +-
 5 files changed, 77 insertions(+), 101 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 29ac61bb8b09..3ee77a50e052 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -527,7 +527,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- systemd-repart now builds the Amazon EC2 image. On x86_64 it boots with both UEFI and legacy BIOS through GRUB, uses the `uefi-preferred` boot mode, and mounts its EFI system partition at `/boot/efi`, so kernels stay on the root file system. The new [`ec2.bootMode`](#opt-ec2.bootMode) option selects the boot mode. With `"uefi"`, the default on aarch64, the image uses systemd-boot instead. Existing instances keep their boot mode, because the option defaults to what `ec2.efi` implies. The ZFS variant still uses the old builder.
+- systemd-repart now builds the Amazon EC2 image, and the kernels live on a 1 GiB EFI system partition mounted at `/boot`. On x86_64 the image boots with both UEFI and legacy BIOS through Limine and uses the `uefi-preferred` boot mode. The new [`ec2.bootMode`](#opt-ec2.bootMode) option selects the boot mode. With `"uefi"`, the default on aarch64, the image uses systemd-boot instead. Existing instances keep their boot loader and boot mode. The ZFS variant still uses the old builder.
 
 - [services.immich-public-proxy](#opt-services.immich-public-proxy.enable) can now run the optional upload service, which lets visitors of a shared link send photos and videos into it, with [services.immich-public-proxy.upload.enable](#opt-services.immich-public-proxy.upload.enable).
 
diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index ce5b290b30bf..9bce429bb062 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -19,11 +19,10 @@ let
   inherit (lib.options) literalExpression;
   cfg = config.amazonImage;
   inherit (config.ec2) bootMode;
-  efiBoot = bootMode != "legacy-bios";
-  biosBoot = bootMode != "uefi";
-  inherit (config.boot.loader) efi;
+  inherit (config.boot.loader) efi limine;
   systemdBoot = config.boot.loader.systemd-boot.enable;
-  grubDevices = lib.remove "nodev" config.boot.loader.grub.devices;
+  # The Limine installer writes the BIOS stages to biosDevice.
+  limineBios = limine.enable && limine.biosSupport && limine.biosDevice != "nodev";
   inherit (config.system.build) toplevel;
 
   configFile = pkgs.writeText "configuration.nix" ''
@@ -33,7 +32,10 @@ let
       ${optionalString systemdBoot ''
         boot.loader.systemd-boot.enable = true;
       ''}
-      ${optionalString (efiBoot && efi.efiSysMountPoint != "/boot") ''
+      ${optionalString limine.enable ''
+        boot.loader.limine.enable = true;
+      ''}
+      ${optionalString (efi.efiSysMountPoint != "/boot") ''
         boot.loader.efi.efiSysMountPoint = "${efi.efiSysMountPoint}";
       ''}
       ${optionalString config.ec2.zfs.enable ''
@@ -63,13 +65,14 @@ let
 
   autoSize = config.virtualisation.diskSize == "auto";
 
-  repartImage = config.image.repart.image.overrideAttrs (previousAttrs: {
+  amazonImage = config.image.repart.image.overrideAttrs (previousAttrs: {
     nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [
+      pkgs.buildPackages.bubblewrap
       pkgs.buildPackages.jq
       pkgs.buildPackages.qemu-utils
     ];
-    # Set up /nix/var/nix and root's channel the way nixos-install does.
     postPatch = ''
+      # Set up /nix/var/nix and root's channel the way nixos-install does.
       mkdir -p nix-state/profiles
       ln -s ${toplevel} nix-state/profiles/system-1-link
       ln -s system-1-link nix-state/profiles/system
@@ -91,6 +94,42 @@ let
         echo "CopyFiles=$PWD/root-home:/root" >> repart.d/root.conf
       ''}
       echo "CopyFiles=$PWD/nix-state:/nix/var/nix" >> repart.d/root.conf
+
+      # Install the boot loader into the build directory, so the store holds no
+      # extra copies of the kernel and initrd.
+      mkdir -p esp root/{etc,tmp}
+      ln -s ${config.environment.etc."os-release".source} root/etc/os-release
+      ${optionalString (config.environment.etc ? machine-id) ''
+        ln -s ${config.environment.etc.machine-id.source} root/etc/machine-id
+      ''}
+      bwrapArgs=()
+      ${optionalString limineBios ''
+        # postBuild installs the BIOS stages into the image, so give the
+        # installer a scratch disk.
+        truncate -s 2M bios-scratch.raw
+        echo "type=21686148-6449-6E6F-744E-656564454649" | sfdisk -q -X gpt bios-scratch.raw
+        bwrapArgs+=(--bind "$PWD/bios-scratch.raw" ${limine.biosDevice})
+      ''}
+      bwrap \
+        --bind "$PWD/root" / \
+        --bind "$PWD/esp" ${efi.efiSysMountPoint} \
+        --ro-bind ${builtins.storeDir} ${builtins.storeDir} \
+        --bind "$PWD/nix-state" /nix/var/nix \
+        --proc /proc \
+        --dev /dev \
+        "''${bwrapArgs[@]}" \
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
+    postBuild = optionalString limineBios ''
+      ${lib.getExe' limine.package "limine"} bios-install ${config.image.baseName}.raw
     '';
     # Convert the image to amazonImage.format and write the metadata Hydra and NixOS/amis read.
     installPhase = ''
@@ -125,74 +164,6 @@ let
       runHook postInstall
     '';
   });
-
-  # Run the systemd-boot installer into the build directory, so the store holds
-  # no extra copies of the kernel and initrd.
-  systemdBootImage = repartImage.overrideAttrs (previousAttrs: {
-    nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [ pkgs.buildPackages.bubblewrap ];
-    postPatch = previousAttrs.postPatch + ''
-      mkdir -p esp root/{etc,tmp}
-      ln -s ${config.environment.etc."os-release".source} root/etc/os-release
-      ${optionalString (config.environment.etc ? machine-id) ''
-        ln -s ${config.environment.etc.machine-id.source} root/etc/machine-id
-      ''}
-
-      bwrap \
-        --bind "$PWD/root" / \
-        --bind "$PWD/esp" ${efi.efiSysMountPoint} \
-        --ro-bind ${builtins.storeDir} ${builtins.storeDir} \
-        --bind "$PWD/nix-state" /nix/var/nix \
-        --proc /proc \
-        --dev /dev \
-        --setenv NIXOS_INSTALL_BOOTLOADER 1 \
-        --setenv SYSTEMD_RELAX_ESP_CHECKS 1 \
-        --setenv NIX_REMOTE "dummy://" \
-        --setenv TMPDIR /tmp \
-        -- ${config.system.build.installBootLoader} ${toplevel}
-
-      # systemd-boot-random-seed.service writes a seed for each instance on first boot.
-      rm -f esp/loader/random-seed
-      echo "CopyFiles=$PWD/esp:/" >> repart.d/esp.conf
-    '';
-  });
-
-  # GRUB only installs onto a mounted disk, so this runs in a VM. This derivation
-  # also builds the raw image, so the store never holds an intermediate copy.
-  grubImage = pkgs.vmTools.runInLinuxVM (
-    repartImage.overrideAttrs {
-      memSize = 1024;
-      preVM = ''
-        runPhase patchPhase
-        runPhase buildPhase
-        diskImage=$PWD/${config.image.baseName}.raw
-      '';
-      postVM = "runPhase installPhase";
-      buildCommand = ''
-        root=/mnt
-        mkdir -p $root
-        mount -L nixos $root
-        ${optionalString efiBoot ''
-          mkdir -p $root${efi.efiSysMountPoint}
-          mount -L ESP $root${efi.efiSysMountPoint}
-        ''}
-        ${lib.concatMapStrings (device: ''
-          mkdir -p "$(dirname ${device})"
-          ln -s /dev/vda ${device}
-        '') grubDevices}
-        for dir in dev proc sys; do
-          mkdir -p $root/$dir
-          mount --rbind /$dir $root/$dir
-        done
-        mkdir -p $root/tmp
-        mount -t tmpfs tmpfs $root/tmp
-        # GRUB needs an mtab.
-        ln -s /proc/mounts $root/etc/mtab
-        NIXOS_INSTALL_BOOTLOADER=1 chroot $root ${config.system.build.installBootLoader} ${toplevel}
-        rm $root/etc/mtab
-        umount -R $root
-      '';
-    }
-  );
 in
 {
   imports = [
@@ -280,13 +251,16 @@ in
           assertion = lib.all (file: !lib.hasInfix "*" (toString file.source)) cfg.contents;
           message = "amazonImage.contents does not support glob patterns in `source`.";
         }
+        {
+          assertion = systemdBoot || limine.enable;
+          message = "The Amazon image boots with systemd-boot or Limine.";
+        }
       ];
 
       ec2.bootMode = mkDefault (if config.ec2.efi then "uefi" else "uefi-preferred");
-      # Only legacy BIOS needs GRUB, and systemd-boot installs without a VM.
+      # systemd-boot can't boot legacy BIOS.
       boot.loader.systemd-boot.enable = mkDefault (bootMode == "uefi");
-      # GRUB reads the root file system, so only its EFI binary goes on the ESP.
-      boot.loader.efi.efiSysMountPoint = mkIf (!systemdBoot) (mkDefault "/boot/efi");
+      boot.loader.limine.enable = mkDefault (bootMode != "uefi");
 
       image.repart = {
         enable = true;
@@ -294,26 +268,21 @@ in
         name = options.image.baseName.default;
         imageSize = if autoSize then "auto" else "${toString config.virtualisation.diskSize}M";
         partitions = {
-          bios-boot = mkIf biosBoot {
+          # Limine finds its BIOS stage 2 here.
+          bios-boot = mkIf limineBios {
             repartConfig = {
               Type = "21686148-6449-6e6f-744e-656564454649";
               SizeMinBytes = "1M";
               SizeMaxBytes = "1M";
             };
           };
-          esp = mkIf efiBoot {
-            repartConfig =
-              let
-                # systemd-boot keeps kernels on the ESP, while GRUB only puts its EFI binary there.
-                size = if systemdBoot then "1G" else "128M";
-              in
-              {
-                Type = "esp";
-                Format = "vfat";
-                Label = "ESP";
-                SizeMinBytes = size;
-                SizeMaxBytes = size;
-              };
+          # Both boot loaders read the kernels from the ESP, also under legacy BIOS.
+          esp.repartConfig = {
+            Type = "esp";
+            Format = "vfat";
+            Label = "ESP";
+            SizeMinBytes = "1G";
+            SizeMaxBytes = "1G";
           };
           root = {
             inherit storePaths;
@@ -337,7 +306,7 @@ in
         };
       };
 
-      system.build.amazonImage = if systemdBoot then systemdBootImage else grubImage;
+      system.build.amazonImage = amazonImage;
     })
 
     (mkIf config.ec2.zfs.enable {
diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index b5b0f4fe7299..03f0d232fc3b 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -16,6 +16,8 @@ let
   cfg = config.ec2;
   efiBoot = cfg.bootMode != "legacy-bios";
   biosBoot = cfg.bootMode != "uefi";
+  # The ZFS and Limine images have an ESP even when they boot with legacy BIOS.
+  hasEsp = efiBoot || cfg.zfs.enable || config.boot.loader.limine.enable;
 in
 
 {
@@ -48,10 +50,8 @@ in
       }
     );
 
-    fileSystems.${config.boot.loader.efi.efiSysMountPoint} = mkIf (efiBoot || cfg.zfs.enable) (
+    fileSystems.${config.boot.loader.efi.efiSysMountPoint} = mkIf hasEsp (
       lib.mkDefault {
-        # The ZFS image uses a partition labeled ESP whether or not we're
-        # booting with EFI.
         device = "/dev/disk/by-label/ESP";
         fsType = "vfat";
       }
@@ -101,6 +101,13 @@ in
       terminal_output console serial
       terminal_input console serial
     '';
+    boot.loader.limine = {
+      efiSupport = efiBoot;
+      efiInstallAsRemovable = efiBoot;
+      biosSupport = biosBoot;
+      biosDevice = if biosBoot then "/dev/xvda" else "nodev";
+      extraConfig = "serial: yes";
+    };
 
     systemd.services.fetch-ec2-metadata = {
       wantedBy = [ "multi-user.target" ];
diff --git a/nixos/modules/virtualisation/amazon-options.nix b/nixos/modules/virtualisation/amazon-options.nix
index 42bbe5a0d5be..a5b32c7d651f 100644
--- a/nixos/modules/virtualisation/amazon-options.nix
+++ b/nixos/modules/virtualisation/amazon-options.nix
@@ -66,9 +66,9 @@ in
         default = if config.ec2.efi then "uefi" else "legacy-bios";
         defaultText = literalExpression ''if config.ec2.efi then "uefi" else "legacy-bios"'';
         description = ''
-          The boot mode the instance uses on EC2. `uefi-preferred` installs GRUB
-          for both UEFI and legacy BIOS, so the instance boots on every instance
-          type.
+          The boot mode the instance uses on EC2. `uefi-preferred` installs the
+          boot loader for both UEFI and legacy BIOS, so the instance boots on
+          every instance type.
         '';
       };
       hvm = lib.mkOption {
diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index 97f021baf47f..71b8203678e9 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -102,7 +102,7 @@ in
       # Test whether the root disk was resized.
       blocks, block_size = map(int, machine.succeed("stat -c %b:%S -f /").split(":"))
       GB = 1024 ** 3
-      assert 9 * GB <= blocks * block_size <= 10 * GB
+      assert 8 * GB <= blocks * block_size <= 10 * GB
 
       # Just to make sure resizing is idempotent.
       machine.shutdown()
