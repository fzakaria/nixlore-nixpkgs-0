From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/modules: remove with lib pt1
Date: Sat, 27 Sep 2025 16:23:13 +0000
Message-ID: <446700.patch.527cb9779ba9@nixpkgs.nixlore.dev>
In-Reply-To: <446700@nixpkgs.nixlore.dev>
References: <446700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446700/commits/527cb9779ba94e4bee2a3f7eea64d125187c2b41
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/cpu/amd-sev.nix        |   1 -
 nixos/modules/hardware/uni-sync.nix           |  43 ++--
 .../installer/netboot/netboot-base.nix        |   2 -
 nixos/modules/installer/netboot/netboot.nix   |  19 +-
 nixos/modules/installer/sd-card/sd-image.nix  |  81 ++++---
 nixos/modules/profiles/nix-builder-vm.nix     |  26 +--
 nixos/modules/programs/nix-index.nix          |  12 +-
 .../modules/programs/nix-required-mounts.nix  |  20 +-
 nixos/modules/programs/wayland/lib.nix        |   6 +-
 nixos/modules/security/pam.nix                |  37 ++-
 nixos/modules/security/rtkit.nix              |  14 +-
 nixos/modules/services/admin/meshcentral.nix  |  15 +-
 nixos/modules/services/audio/mympd.nix        |  12 +-
 .../services/cluster/kubernetes/kubelet.nix   | 174 +++++++-------
 .../services/cluster/kubernetes/pki.nix       | 217 +++++++++---------
 .../services/cluster/kubernetes/proxy.nix     |  49 ++--
 .../gocd-server/default.nix                   |  71 +++---
 17 files changed, 387 insertions(+), 412 deletions(-)

diff --git a/nixos/modules/hardware/cpu/amd-sev.nix b/nixos/modules/hardware/cpu/amd-sev.nix
index 4bf43f70c70c..526be9a9807c 100644
--- a/nixos/modules/hardware/cpu/amd-sev.nix
+++ b/nixos/modules/hardware/cpu/amd-sev.nix
@@ -27,7 +27,6 @@ let
     };
   };
 in
-with lib;
 {
   options.hardware.cpu.amd.sev = optionsFor "SEV" "sev";
 
diff --git a/nixos/modules/hardware/uni-sync.nix b/nixos/modules/hardware/uni-sync.nix
index 2fc93772562d..5f0bd91f854e 100644
--- a/nixos/modules/hardware/uni-sync.nix
+++ b/nixos/modules/hardware/uni-sync.nix
@@ -4,20 +4,19 @@
   pkgs,
   ...
 }:
-with lib;
 let
   cfg = config.hardware.uni-sync;
 in
 {
-  meta.maintainers = with maintainers; [ yunfachi ];
+  meta.maintainers = with lib.maintainers; [ yunfachi ];
 
   options.hardware.uni-sync = {
-    enable = mkEnableOption "udev rules and software for Lian Li Uni Controllers";
-    package = mkPackageOption pkgs "uni-sync" { };
+    enable = lib.mkEnableOption "udev rules and software for Lian Li Uni Controllers";
+    package = lib.mkPackageOption pkgs "uni-sync" { };
 
-    devices = mkOption {
+    devices = lib.mkOption {
       default = [ ];
-      example = literalExpression ''
+      example = lib.literalExpression ''
         [
           {
             device_id = "VID:1111/PID:11111/SN:1111111111";
@@ -53,23 +52,23 @@ in
         ]
       '';
       description = "List of controllers with their configurations.";
-      type = types.listOf (
-        types.submodule {
+      type = lib.types.listOf (
+        lib.types.submodule {
           options = {
-            device_id = mkOption {
-              type = types.str;
+            device_id = lib.mkOption {
+              type = lib.types.str;
               example = "VID:1111/PID:11111/SN:1111111111";
               description = "Unique device ID displayed at each startup.";
             };
-            sync_rgb = mkOption {
-              type = types.bool;
+            sync_rgb = lib.mkOption {
+              type = lib.types.bool;
               default = false;
               example = true;
               description = "Enable ARGB header sync.";
             };
-            channels = mkOption {
+            channels = lib.mkOption {
               default = [ ];
-              example = literalExpression ''
+              example = lib.literalExpression ''
                 [
                   {
                     mode = "PWM";
@@ -89,11 +88,11 @@ in
                 ]
               '';
               description = "List of channels connected to the controller.";
-              type = types.listOf (
-                types.submodule {
+              type = lib.types.listOf (
+                lib.types.submodule {
                   options = {
-                    mode = mkOption {
-                      type = types.enum [
+                    mode = lib.mkOption {
+                      type = lib.types.enum [
                         "Manual"
                         "PWM"
                       ];
@@ -101,8 +100,8 @@ in
                       example = "PWM";
                       description = "\"PWM\" to enable PWM sync. \"Manual\" to set speed.";
                     };
-                    speed = mkOption {
-                      type = types.int;
+                    speed = lib.mkOption {
+                      type = lib.types.int;
                       default = "50";
                       example = "100";
                       description = "Fan speed as percentage (clamped between 0 and 100).";
@@ -117,8 +116,8 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    environment.etc."uni-sync/uni-sync.json".text = mkIf (cfg.devices != [ ]) (
+  config = lib.mkIf cfg.enable {
+    environment.etc."uni-sync/uni-sync.json".text = lib.mkIf (cfg.devices != [ ]) (
       builtins.toJSON { configs = cfg.devices; }
     );
 
diff --git a/nixos/modules/installer/netboot/netboot-base.nix b/nixos/modules/installer/netboot/netboot-base.nix
index 25578b06fea1..ebb7645dd3a3 100644
--- a/nixos/modules/installer/netboot/netboot-base.nix
+++ b/nixos/modules/installer/netboot/netboot-base.nix
@@ -1,8 +1,6 @@
 # This module contains the basic configuration for building netboot
 # images
 
-{ lib, ... }:
-
 {
   imports = [
     ./netboot.nix
diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index a4d9664a5531..2beccdfabdec 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -8,9 +8,6 @@
   modulesPath,
   ...
 }:
-
-with lib;
-
 {
   imports = [
     ../../image/file-options.nix
@@ -18,17 +15,17 @@ with lib;
 
   options = {
 
-    netboot.squashfsCompression = mkOption {
+    netboot.squashfsCompression = lib.mkOption {
       default = "zstd -Xcompression-level 19";
       description = ''
         Compression settings to use for the squashfs nix store.
       '';
       example = "zstd -Xcompression-level 6";
-      type = types.str;
+      type = lib.types.str;
     };
 
-    netboot.storeContents = mkOption {
-      example = literalExpression "[ pkgs.stdenv ]";
+    netboot.storeContents = lib.mkOption {
+      example = lib.literalExpression "[ pkgs.stdenv ]";
       description = ''
         This option lists additional derivations to be included in the
         Nix store in the generated netboot image.
@@ -42,14 +39,14 @@ with lib;
     # here and it causes a cyclic dependency.
     boot.loader.grub.enable = false;
 
-    fileSystems."/" = mkImageMediaOverride {
+    fileSystems."/" = lib.mkImageMediaOverride {
       fsType = "tmpfs";
       options = [ "mode=0755" ];
     };
 
     # In stage 1, mount a tmpfs on top of /nix/store (the squashfs
     # image) to make this a live CD.
-    fileSystems."/nix/.ro-store" = mkImageMediaOverride {
+    fileSystems."/nix/.ro-store" = lib.mkImageMediaOverride {
       fsType = "squashfs";
       device = "../nix-store.squashfs";
       options = [
@@ -59,13 +56,13 @@ with lib;
       neededForBoot = true;
     };
 
-    fileSystems."/nix/.rw-store" = mkImageMediaOverride {
+    fileSystems."/nix/.rw-store" = lib.mkImageMediaOverride {
       fsType = "tmpfs";
       options = [ "mode=0755" ];
       neededForBoot = true;
     };
 
-    fileSystems."/nix/store" = mkImageMediaOverride {
+    fileSystems."/nix/store" = lib.mkImageMediaOverride {
       overlay = {
         lowerdir = [ "/nix/.ro-store" ];
         upperdir = "/nix/.rw-store/store";
diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
index b3251f9c6e1d..4cead16bef79 100644
--- a/nixos/modules/installer/sd-card/sd-image.nix
+++ b/nixos/modules/installer/sd-card/sd-image.nix
@@ -17,9 +17,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   rootfsImage = pkgs.callPackage config.sdImage.rootFilesystemCreator (
     {
@@ -28,17 +25,17 @@ let
       populateImageCommands = config.sdImage.populateRootCommands;
       volumeLabel = config.sdImage.rootVolumeLabel;
     }
-    // optionalAttrs (config.sdImage.rootPartitionUUID != null) {
+    // lib.optionalAttrs (config.sdImage.rootPartitionUUID != null) {
       uuid = config.sdImage.rootPartitionUUID;
     }
   );
 in
 {
   imports = [
-    (mkRemovedOptionModule [ "sdImage" "bootPartitionID" ]
+    (lib.mkRemovedOptionModule [ "sdImage" "bootPartitionID" ]
       "The FAT partition for SD image now only holds the Raspberry Pi firmware files. Use firmwarePartitionID to configure that partition's ID."
     )
-    (mkRemovedOptionModule [ "sdImage" "bootSize" ]
+    (lib.mkRemovedOptionModule [ "sdImage" "bootSize" ]
       "The boot files for SD image have been moved to the main ext4 partition. The FAT partition now only holds the Raspberry Pi firmware files. Changing its size may not be required."
     )
     (lib.mkRenamedOptionModuleWith {
@@ -68,16 +65,16 @@ in
   ];
 
   options.sdImage = {
-    storePaths = mkOption {
-      type = with types; listOf package;
-      example = literalExpression "[ pkgs.stdenv ]";
+    storePaths = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      example = lib.literalExpression "[ pkgs.stdenv ]";
       description = ''
         Derivations to be included in the Nix store in the generated SD image.
       '';
     };
 
-    firmwarePartitionOffset = mkOption {
-      type = types.int;
+    firmwarePartitionOffset = lib.mkOption {
+      type = lib.types.int;
       default = 8;
       description = ''
         Gap in front of the /boot/firmware partition, in MiB (1024×1024 bytes).
@@ -91,8 +88,8 @@ in
       '';
     };
 
-    firmwarePartitionID = mkOption {
-      type = types.str;
+    firmwarePartitionID = lib.mkOption {
+      type = lib.types.str;
       default = "0x2178694e";
       description = ''
         Volume ID for the /boot/firmware partition on the SD card. This value
@@ -100,16 +97,16 @@ in
       '';
     };
 
-    firmwarePartitionName = mkOption {
-      type = types.str;
+    firmwarePartitionName = lib.mkOption {
+      type = lib.types.str;
       default = "FIRMWARE";
       description = ''
         Name of the filesystem which holds the boot firmware.
       '';
     };
 
-    rootPartitionUUID = mkOption {
-      type = types.nullOr types.str;
+    rootPartitionUUID = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       default = null;
       example = "14e19a7b-0ae0-484d-9d54-43bd6fdc20c7";
       description = ''
@@ -117,8 +114,8 @@ in
       '';
     };
 
-    rootVolumeLabel = mkOption {
-      type = types.str;
+    rootVolumeLabel = lib.mkOption {
+      type = lib.types.str;
       default = "NIXOS_SD";
       example = "NIXOS_PENDRIVE";
       description = ''
@@ -128,10 +125,10 @@ in
       '';
     };
 
-    rootFilesystemCreator = mkOption {
-      type = types.oneOf [
-        types.package
-        types.path
+    rootFilesystemCreator = lib.mkOption {
+      type = lib.types.oneOf [
+        lib.types.package
+        lib.types.path
       ];
       default = ../../../lib/make-ext4-fs.nix;
       example = ''
@@ -142,8 +139,8 @@ in
       '';
     };
 
-    rootFilesystemImage = mkOption {
-      type = types.package;
+    rootFilesystemImage = lib.mkOption {
+      type = lib.types.package;
       default = rootfsImage;
       description = ''
         The finished root partition image with all custom fileystem modifications.
@@ -151,8 +148,8 @@ in
       '';
     };
 
-    firmwareSize = mkOption {
-      type = types.int;
+    firmwareSize = lib.mkOption {
+      type = lib.types.int;
       # As of 2019-08-18 the Raspberry pi firmware + u-boot takes ~18MiB
       default = 30;
       description = ''
@@ -160,8 +157,8 @@ in
       '';
     };
 
-    populateFirmwareCommands = mkOption {
-      example = literalExpression "'' cp \${pkgs.myBootLoader}/u-boot.bin firmware/ ''";
+    populateFirmwareCommands = lib.mkOption {
+      example = lib.literalExpression "'' cp \${pkgs.myBootLoader}/u-boot.bin firmware/ ''";
       description = ''
         Shell commands to populate the ./firmware directory.
         All files in that directory are copied to the
@@ -169,8 +166,8 @@ in
       '';
     };
 
-    populateRootCommands = mkOption {
-      example = literalExpression "''\${config.boot.loader.generic-extlinux-compatible.populateCmd} -c \${config.system.build.toplevel} -d ./files/boot''";
+    populateRootCommands = lib.mkOption {
+      example = lib.literalExpression "''\${config.boot.loader.generic-extlinux-compatible.populateCmd} -c \${config.system.build.toplevel} -d ./files/boot''";
       description = ''
         Shell commands to populate the ./files directory.
         All files in that directory are copied to the
@@ -179,8 +176,8 @@ in
       '';
     };
 
-    postBuildCommands = mkOption {
-      example = literalExpression "'' dd if=\${pkgs.myBootLoader}/SPL of=$img bs=1024 seek=1 conv=notrunc ''";
+    postBuildCommands = lib.mkOption {
+      example = lib.literalExpression "'' dd if=\${pkgs.myBootLoader}/SPL of=$img bs=1024 seek=1 conv=notrunc ''";
       default = "";
       description = ''
         Shell commands to run after the image is built.
@@ -188,8 +185,8 @@ in
       '';
     };
 
-    compressImage = mkOption {
-      type = types.bool;
+    compressImage = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = ''
         Whether the SD image should be compressed using
@@ -197,16 +194,16 @@ in
       '';
     };
 
-    expandOnBoot = mkOption {
-      type = types.bool;
+    expandOnBoot = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = ''
         Whether to configure the sd image to expand it's partition on boot.
       '';
     };
 
-    nixPathRegistrationFile = mkOption {
-      type = types.str;
+    nixPathRegistrationFile = lib.mkOption {
+      type = lib.types.str;
       default = "/nix-path-registration";
       description = ''
         Location of the file containing the input for nix-store --load-db once the machine has booted.
@@ -285,11 +282,11 @@ in
           ''}
 
           # Gap in front of the first partition, in MiB
-          gap=${toString config.sdImage.firmwarePartitionOffset}
+          gap=${lib.toString config.sdImage.firmwarePartitionOffset}
 
           # Create the image file sized to fit /boot/firmware and /, plus slack for the gap.
           rootSizeBlocks=$(du -B 512 --apparent-size $root_fs | awk '{ print $1 }')
-          firmwareSizeBlocks=$((${toString config.sdImage.firmwareSize} * 1024 * 1024 / 512))
+          firmwareSizeBlocks=$((${lib.toString config.sdImage.firmwareSize} * 1024 * 1024 / 512))
           imageSize=$((rootSizeBlocks * 512 + firmwareSizeBlocks * 512 + gap * 1024 * 1024))
           truncate -s $imageSize $img
 
@@ -301,7 +298,7 @@ in
               label-id: ${config.sdImage.firmwarePartitionID}
 
               start=''${gap}M, size=$firmwareSizeBlocks, type=b
-              start=$((gap + ${toString config.sdImage.firmwareSize}))M, type=83, bootable
+              start=$((gap + ${lib.toString config.sdImage.firmwareSize}))M, type=83, bootable
           EOF
 
           # Copy the rootfs into the SD image
diff --git a/nixos/modules/profiles/nix-builder-vm.nix b/nixos/modules/profiles/nix-builder-vm.nix
index 3bb9953cf28c..1d480117821b 100644
--- a/nixos/modules/profiles/nix-builder-vm.nix
+++ b/nixos/modules/profiles/nix-builder-vm.nix
@@ -47,49 +47,49 @@ in
     }
   ];
 
-  options.virtualisation.darwin-builder = with lib; {
-    diskSize = mkOption {
+  options.virtualisation.darwin-builder = {
+    diskSize = lib.mkOption {
       default = 20 * 1024;
-      type = types.int;
+      type = lib.types.int;
       example = 30720;
       description = "The maximum disk space allocated to the runner in MiB (1024×1024 bytes).";
     };
-    memorySize = mkOption {
+    memorySize = lib.mkOption {
       default = 3 * 1024;
-      type = types.int;
+      type = lib.types.int;
       example = 8192;
       description = "The runner's memory in MiB (1024×1024 bytes).";
     };
-    min-free = mkOption {
+    min-free = lib.mkOption {
       default = 1024 * 1024 * 1024;
-      type = types.int;
+      type = lib.types.int;
       example = 1073741824;
       description = ''
         The threshold (in bytes) of free disk space left at which to
         start garbage collection on the runner
       '';
     };
-    max-free = mkOption {
+    max-free = lib.mkOption {
       default = 3 * 1024 * 1024 * 1024;
-      type = types.int;
+      type = lib.types.int;
       example = 3221225472;
       description = ''
         The threshold (in bytes) of free disk space left at which to
         stop garbage collection on the runner
       '';
     };
-    workingDirectory = mkOption {
+    workingDirectory = lib.mkOption {
       default = ".";
-      type = types.str;
+      type = lib.types.str;
       example = "/var/lib/darwin-builder";
       description = ''
         The working directory to use to run the script. When running
         as part of a flake will need to be set to a non read-only filesystem.
       '';
     };
-    hostPort = mkOption {
+    hostPort = lib.mkOption {
       default = 31022;
-      type = types.port;
+      type = lib.types.port;
       example = 22;
       description = ''
         The localhost host port to forward TCP to the guest port.
diff --git a/nixos/modules/programs/nix-index.nix b/nixos/modules/programs/nix-index.nix
index 21e9eb9e1765..161fbe234e19 100644
--- a/nixos/modules/programs/nix-index.nix
+++ b/nixos/modules/programs/nix-index.nix
@@ -8,20 +8,20 @@ let
   cfg = config.programs.nix-index;
 in
 {
-  options.programs.nix-index = with lib; {
-    enable = mkEnableOption "nix-index, a file database for nixpkgs";
+  options.programs.nix-index = {
+    enable = lib.mkEnableOption "nix-index, a file database for nixpkgs";
 
-    package = mkPackageOption pkgs "nix-index" { };
+    package = lib.mkPackageOption pkgs "nix-index" { };
 
-    enableBashIntegration = mkEnableOption "Bash integration" // {
+    enableBashIntegration = lib.mkEnableOption "Bash integration" // {
       default = true;
     };
 
-    enableZshIntegration = mkEnableOption "Zsh integration" // {
+    enableZshIntegration = lib.mkEnableOption "Zsh integration" // {
       default = true;
     };
 
-    enableFishIntegration = mkEnableOption "Fish integration" // {
+    enableFishIntegration = lib.mkEnableOption "Fish integration" // {
       default = true;
     };
   };
diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
index a7ec09fe5f9a..0ffcd673808b 100644
--- a/nixos/modules/programs/nix-required-mounts.nix
+++ b/nixos/modules/programs/nix-required-mounts.nix
@@ -9,18 +9,16 @@ let
   cfg = config.programs.nix-required-mounts;
   package = pkgs.nix-required-mounts;
 
-  Mount =
-    with lib;
-    types.submodule {
-      options.host = mkOption {
-        type = types.str;
-        description = "Host path to mount";
-      };
-      options.guest = mkOption {
-        type = types.str;
-        description = "Location in the sandbox to mount the host path at";
-      };
+  Mount = lib.types.submodule {
+    options.host = lib.mkOption {
+      type = lib.types.str;
+      description = "Host path to mount";
     };
+    options.guest = lib.mkOption {
+      type = lib.types.str;
+      description = "Location in the sandbox to mount the host path at";
+    };
+  };
   Pattern =
     with lib.types;
     types.submodule (
diff --git a/nixos/modules/programs/wayland/lib.nix b/nixos/modules/programs/wayland/lib.nix
index bc130b7c0e58..d7b18b48f56b 100644
--- a/nixos/modules/programs/wayland/lib.nix
+++ b/nixos/modules/programs/wayland/lib.nix
@@ -5,9 +5,9 @@
     pkg: args:
     let
       expectedArgs = lib.naturalSort (lib.attrNames args);
-      existingArgs =
-        with lib;
-        naturalSort (intersectLists expectedArgs (attrNames (functionArgs pkg.override)));
+      existingArgs = lib.naturalSort (
+        lib.intersectLists expectedArgs (lib.attrNames (lib.functionArgs pkg.override))
+      );
     in
     if existingArgs != expectedArgs then pkg else pkg.override args;
 }
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 21859a64d74b..d15d31aff211 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -2388,26 +2388,23 @@ in
       lib.concatMapStrings (name: "r ${config.environment.etc."pam.d/${name}".source},\n") (
         lib.attrNames enabledServices
       )
-      + (
-        with lib;
-        pipe enabledServices [
-          lib.attrValues
-          (catAttrs "rules")
-          (lib.concatMap lib.attrValues)
-          (lib.concatMap lib.attrValues)
-          (lib.filter (rule: rule.enable))
-          (lib.catAttrs "modulePath")
-          (map (
-            modulePath:
-            lib.throwIfNot (lib.hasPrefix "/" modulePath)
-              ''non-absolute PAM modulePath "${modulePath}" is unsupported by apparmor''
-              modulePath
-          ))
-          lib.unique
-          (map (module: "mr ${module},"))
-          concatLines
-        ]
-      );
+      + (lib.pipe enabledServices [
+        lib.attrValues
+        (lib.catAttrs "rules")
+        (lib.concatMap lib.attrValues)
+        (lib.concatMap lib.attrValues)
+        (lib.filter (rule: rule.enable))
+        (lib.catAttrs "modulePath")
+        (lib.map (
+          modulePath:
+          lib.throwIfNot (lib.hasPrefix "/" modulePath)
+            ''non-absolute PAM modulePath "${modulePath}" is unsupported by apparmor''
+            modulePath
+        ))
+        lib.unique
+        (lib.map (module: "mr ${module},"))
+        lib.concatLines
+      ]);
 
     security.sudo.extraConfig = optionalSudoConfigForSSHAgentAuth;
     security.sudo-rs.extraConfig = optionalSudoConfigForSSHAgentAuth;
diff --git a/nixos/modules/security/rtkit.nix b/nixos/modules/security/rtkit.nix
index f2cd256468da..0587e61b2277 100644
--- a/nixos/modules/security/rtkit.nix
+++ b/nixos/modules/security/rtkit.nix
@@ -8,20 +8,16 @@
   utils,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.security.rtkit;
   package = pkgs.rtkit;
-
 in
 {
 
   options = {
 
-    security.rtkit.enable = mkOption {
-      type = types.bool;
+    security.rtkit.enable = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Whether to enable the RealtimeKit system service, which hands
@@ -31,8 +27,8 @@ in
       '';
     };
 
-    security.rtkit.args = mkOption {
-      type = types.listOf types.str;
+    security.rtkit.args = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [ ];
       description = ''
         Command-line options for `rtkit-daemon`.
@@ -45,7 +41,7 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     security.polkit.enable = true;
 
diff --git a/nixos/modules/services/admin/meshcentral.nix b/nixos/modules/services/admin/meshcentral.nix
index f736429fd234..69e487c1940a 100644
--- a/nixos/modules/services/admin/meshcentral.nix
+++ b/nixos/modules/services/admin/meshcentral.nix
@@ -9,12 +9,11 @@ let
   configFormat = pkgs.formats.json { };
   configFile = configFormat.generate "meshcentral-config.json" cfg.settings;
 in
-with lib;
 {
-  options.services.meshcentral = with types; {
-    enable = mkEnableOption "MeshCentral computer management server";
-    package = mkPackageOption pkgs "meshcentral" { };
-    settings = mkOption {
+  options.services.meshcentral = {
+    enable = lib.mkEnableOption "MeshCentral computer management server";
+    package = lib.mkPackageOption pkgs "meshcentral" { };
+    settings = lib.mkOption {
       description = ''
         Settings for MeshCentral. Refer to upstream documentation for details:
 
@@ -23,8 +22,8 @@ with lib;
         - [complex sample configuration](https://github.com/Ylianst/MeshCentral/blob/master/sample-config-advanced.json)
         - [Old homepage with documentation link](https://www.meshcommander.com/meshcentral2)
       '';
-      type = types.submodule {
-        freeformType = attrsOf configFormat.type;
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf configFormat.type;
       };
       example = {
         settings = {
@@ -37,7 +36,7 @@ with lib;
       };
     };
   };
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.meshcentral.settings.settings.autoBackup.backupPath =
       lib.mkDefault "/var/lib/meshcentral/backups";
     systemd.services.meshcentral = {
diff --git a/nixos/modules/services/audio/mympd.nix b/nixos/modules/services/audio/mympd.nix
index 3e728abaa4de..c8bb5c445360 100644
--- a/nixos/modules/services/audio/mympd.nix
+++ b/nixos/modules/services/audio/mympd.nix
@@ -85,17 +85,19 @@ in
       # upstream service config: https://github.com/jcorporation/myMPD/blob/master/contrib/initscripts/mympd.service.in
       after = [ "mpd.service" ];
       wantedBy = [ "multi-user.target" ];
-      preStart = with lib; ''
+      preStart = ''
         config_dir="/var/lib/mympd/config"
         mkdir -p "$config_dir"
 
-        ${pipe cfg.settings [
-          (mapAttrsToList (
+        ${lib.pipe cfg.settings [
+          (lib.mapAttrsToList (
             name: value: ''
-              echo -n "${if isBool value then boolToString value else toString value}" > "$config_dir/${name}"
+              echo -n "${
+                if lib.isBool value then lib.boolToString value else toString value
+              }" > "$config_dir/${name}"
             ''
           ))
-          (concatStringsSep "\n")
+          (lib.concatStringsSep "\n")
         ]}
       '';
       unitConfig = {
diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
index 46e7c7c2550a..3627bbe8ac68 100644
--- a/nixos/modules/services/cluster/kubernetes/kubelet.nix
+++ b/nixos/modules/services/cluster/kubernetes/kubelet.nix
@@ -5,9 +5,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   top = config.services.kubernetes;
   otop = options.services.kubernetes;
@@ -21,7 +18,7 @@ let
     else
       (pkgs.buildEnv {
         name = "kubernetes-cni-config";
-        paths = imap (
+        paths = lib.imap (
           i: entry: pkgs.writeTextDir "${toString (10 + i)}-${entry.type}.conf" (builtins.toJSON entry)
         ) cfg.cni.config;
       });
@@ -82,24 +79,23 @@ let
   manifestPath = "kubernetes/manifests";
 
   taintOptions =
-    with lib.types;
     { name, ... }:
     {
       options = {
-        key = mkOption {
+        key = lib.mkOption {
           description = "Key of taint.";
           default = name;
-          defaultText = literalMD "Name of this submodule.";
-          type = str;
+          defaultText = lib.literalMD "Name of this submodule.";
+          type = lib.types.str;
         };
-        value = mkOption {
+        value = lib.mkOption {
           description = "Value of taint.";
-          type = str;
+          type = lib.types.str;
         };
-        effect = mkOption {
+        effect = lib.mkOption {
           description = "Effect of taint.";
           example = "NoSchedule";
-          type = enum [
+          type = lib.types.enum [
             "NoSchedule"
             "PreferNoSchedule"
             "NoExecute"
@@ -108,58 +104,60 @@ let
       };
     };
 
-  taints = concatMapStringsSep "," (v: "${v.key}=${v.value}:${v.effect}") (attrValues cfg.taints);
+  taints = lib.concatMapStringsSep "," (v: "${v.key}=${v.value}:${v.effect}") (
+    lib.attrValues cfg.taints
+  );
 in
 {
   imports = [
-    (mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "applyManifests" ] "")
-    (mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "cadvisorPort" ] "")
-    (mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "allowPrivileged" ] "")
-    (mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "networkPlugin" ] "")
-    (mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "containerRuntime" ] "")
+    (lib.mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "applyManifests" ] "")
+    (lib.mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "cadvisorPort" ] "")
+    (lib.mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "allowPrivileged" ] "")
+    (lib.mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "networkPlugin" ] "")
+    (lib.mkRemovedOptionModule [ "services" "kubernetes" "kubelet" "containerRuntime" ] "")
   ];
 
   ###### interface
-  options.services.kubernetes.kubelet = with lib.types; {
+  options.services.kubernetes.kubelet = {
 
-    address = mkOption {
+    address = lib.mkOption {
       description = "Kubernetes kubelet info server listening address.";
       default = "0.0.0.0";
-      type = str;
+      type = lib.types.str;
     };
 
-    clusterDns = mkOption {
+    clusterDns = lib.mkOption {
       description = "Use alternative DNS.";
       default = [ "10.1.0.1" ];
-      type = listOf str;
+      type = lib.types.listOf lib.types.str;
     };
 
-    clusterDomain = mkOption {
+    clusterDomain = lib.mkOption {
       description = "Use alternative domain.";
       default = config.services.kubernetes.addons.dns.clusterDomain;
-      defaultText = literalExpression "config.${options.services.kubernetes.addons.dns.clusterDomain}";
-      type = str;
+      defaultText = lib.literalExpression "config.${options.services.kubernetes.addons.dns.clusterDomain}";
+      type = lib.types.str;
     };
 
-    clientCaFile = mkOption {
+    clientCaFile = lib.mkOption {
       description = "Kubernetes apiserver CA file for client authentication.";
       default = top.caFile;
-      defaultText = literalExpression "config.${otop.caFile}";
-      type = nullOr path;
+      defaultText = lib.literalExpression "config.${otop.caFile}";
+      type = lib.types.nullOr lib.types.path;
     };
 
     cni = {
-      packages = mkOption {
+      packages = lib.mkOption {
         description = "List of network plugin packages to install.";
-        type = listOf package;
+        type = lib.types.listOf lib.types.package;
         default = [ ];
       };
 
-      config = mkOption {
+      config = lib.mkOption {
         description = "Kubernetes CNI configuration.";
-        type = listOf attrs;
+        type = lib.types.listOf lib.types.attrs;
         default = [ ];
-        example = literalExpression ''
+        example = lib.literalExpression ''
           [{
             "cniVersion": "0.3.1",
             "name": "mynet",
@@ -181,28 +179,28 @@ in
         '';
       };
 
-      configDir = mkOption {
+      configDir = lib.mkOption {
         description = "Path to Kubernetes CNI configuration directory.";
-        type = nullOr path;
+        type = lib.types.nullOr lib.types.path;
         default = null;
       };
     };
 
-    containerRuntimeEndpoint = mkOption {
+    containerRuntimeEndpoint = lib.mkOption {
       description = "Endpoint at which to find the container runtime api interface/socket";
-      type = str;
+      type = lib.types.str;
       default = "unix:///run/containerd/containerd.sock";
     };
 
-    enable = mkEnableOption "Kubernetes kubelet";
+    enable = lib.mkEnableOption "Kubernetes kubelet";
 
-    extraOpts = mkOption {
+    extraOpts = lib.mkOption {
       description = "Kubernetes kubelet extra command line options.";
       default = "";
-      type = separatedString " ";
+      type = lib.types.separatedString " ";
     };
 
-    extraConfig = mkOption {
+    extraConfig = lib.mkOption {
       description = ''
         Kubernetes kubelet extra configuration file entries.
 
@@ -210,106 +208,106 @@ in
         and [Kubelet Configuration](https://kubernetes.io/docs/reference/config-api/kubelet-config.v1beta1/).
       '';
       default = { };
-      type = attrsOf ((pkgs.formats.json { }).type);
+      type = lib.types.attrsOf ((pkgs.formats.json { }).type);
     };
 
-    featureGates = mkOption {
+    featureGates = lib.mkOption {
       description = "Attribute set of feature gate";
       default = top.featureGates;
-      defaultText = literalExpression "config.${otop.featureGates}";
-      type = attrsOf bool;
+      defaultText = lib.literalExpression "config.${otop.featureGates}";
+      type = lib.types.attrsOf lib.types.bool;
     };
 
     healthz = {
-      bind = mkOption {
+      bind = lib.mkOption {
         description = "Kubernetes kubelet healthz listening address.";
         default = "127.0.0.1";
-        type = str;
+        type = lib.types.str;
       };
 
-      port = mkOption {
+      port = lib.mkOption {
         description = "Kubernetes kubelet healthz port.";
         default = 10248;
-        type = port;
+        type = lib.types.port;
       };
     };
 
-    hostname = mkOption {
+    hostname = lib.mkOption {
       description = "Kubernetes kubelet hostname override.";
-      defaultText = literalExpression "config.networking.fqdnOrHostName";
-      type = str;
+      defaultText = lib.literalExpression "config.networking.fqdnOrHostName";
+      type = lib.types.str;
     };
 
     kubeconfig = top.lib.mkKubeConfigOptions "Kubelet";
 
-    manifests = mkOption {
+    manifests = lib.mkOption {
       description = "List of manifests to bootstrap with kubelet (only pods can be created as manifest entry)";
-      type = attrsOf attrs;
+      type = lib.types.attrsOf lib.types.attrs;
       default = { };
     };
 
-    nodeIp = mkOption {
+    nodeIp = lib.mkOption {
       description = "IP address of the node. If set, kubelet will use this IP address for the node.";
       default = null;
-      type = nullOr str;
+      type = lib.types.nullOr lib.types.str;
     };
 
-    registerNode = mkOption {
+    registerNode = lib.mkOption {
       description = "Whether to auto register kubelet with API server.";
       default = true;
-      type = bool;
+      type = lib.types.bool;
     };
 
-    port = mkOption {
+    port = lib.mkOption {
       description = "Kubernetes kubelet info server listening port.";
       default = 10250;
-      type = port;
+      type = lib.types.port;
     };
 
-    seedDockerImages = mkOption {
+    seedDockerImages = lib.mkOption {
       description = "List of docker images to preload on system";
       default = [ ];
-      type = listOf package;
+      type = lib.types.listOf lib.types.package;
     };
 
-    taints = mkOption {
+    taints = lib.mkOption {
       description = "Node taints (https://kubernetes.io/docs/concepts/configuration/assign-pod-node/).";
       default = { };
-      type = attrsOf (submodule [ taintOptions ]);
+      type = lib.types.attrsOf (lib.types.submodule [ taintOptions ]);
     };
 
-    tlsCertFile = mkOption {
+    tlsCertFile = lib.mkOption {
       description = "File containing x509 Certificate for HTTPS.";
       default = null;
-      type = nullOr path;
+      type = lib.types.nullOr lib.types.path;
     };
 
-    tlsKeyFile = mkOption {
+    tlsKeyFile = lib.mkOption {
       description = "File containing x509 private key matching tlsCertFile.";
       default = null;
-      type = nullOr path;
+      type = lib.types.nullOr lib.types.path;
     };
 
-    unschedulable = mkOption {
+    unschedulable = lib.mkOption {
       description = "Whether to set node taint to unschedulable=true as it is the case of node that has only master role.";
       default = false;
-      type = bool;
+      type = lib.types.bool;
     };
 
-    verbosity = mkOption {
+    verbosity = lib.mkOption {
       description = ''
         Optional glog verbosity level for logging statements. See
         <https://github.com/kubernetes/community/blob/master/contributors/devel/logging.md>
       '';
       default = null;
-      type = nullOr int;
+      type = lib.types.nullOr lib.types.int;
     };
 
   };
 
   ###### implementation
-  config = mkMerge [
-    (mkIf cfg.enable {
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
 
       environment.etc."cni/net.d".source = cniConfig;
 
@@ -344,7 +342,7 @@ in
           ++ lib.optional config.boot.zfs.enabled config.boot.zfs.package
           ++ top.path;
         preStart = ''
-          ${concatMapStrings (img: ''
+          ${lib.concatMapStrings (img: ''
             echo "Seeding container image: ${img}"
             ${
               if (lib.hasSuffix "gz" img) then
@@ -355,7 +353,7 @@ in
           '') cfg.seedDockerImages}
 
           rm /opt/cni/bin/* || true
-          ${concatMapStrings (package: ''
+          ${lib.concatMapStrings (package: ''
             echo "Linking cni package: ${package}"
             ln -fs ${package}/bin/* /opt/cni/bin
           '') cfg.cni.packages}
@@ -370,12 +368,14 @@ in
                         --config=${kubeletConfig} \
                         --hostname-override=${cfg.hostname} \
                         --kubeconfig=${kubeconfig} \
-                        ${optionalString (cfg.nodeIp != null) "--node-ip=${cfg.nodeIp}"} \
+                        ${lib.optionalString (cfg.nodeIp != null) "--node-ip=${cfg.nodeIp}"} \
                         --pod-infra-container-image=pause \
-                        ${optionalString (cfg.manifests != { }) "--pod-manifest-path=/etc/${manifestPath}"} \
-                        ${optionalString (taints != "") "--register-with-taints=${taints}"} \
+                        ${
+                          lib.optionalString (cfg.manifests != { }) "--pod-manifest-path=/etc/${manifestPath}"
+                        } \
+                        ${lib.optionalString (taints != "") "--register-with-taints=${taints}"} \
                         --root-dir=${top.dataDir} \
-                        ${optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
+                        ${lib.optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
                         ${cfg.extraOpts}
           '';
           WorkingDirectory = top.dataDir;
@@ -396,7 +396,7 @@ in
         "overlay"
       ];
 
-      services.kubernetes.kubelet.hostname = mkDefault (lib.toLower config.networking.fqdnOrHostName);
+      services.kubernetes.kubelet.hostname = lib.mkDefault (lib.toLower config.networking.fqdnOrHostName);
 
       services.kubernetes.pki.certs = with top.lib; {
         kubelet = mkCert {
@@ -415,20 +415,20 @@ in
         };
       };
 
-      services.kubernetes.kubelet.kubeconfig.server = mkDefault top.apiserverAddress;
+      services.kubernetes.kubelet.kubeconfig.server = lib.mkDefault top.apiserverAddress;
     })
 
-    (mkIf (cfg.enable && cfg.manifests != { }) {
-      environment.etc = mapAttrs' (
+    (lib.mkIf (cfg.enable && cfg.manifests != { }) {
+      environment.etc = lib.mapAttrs' (
         name: manifest:
-        nameValuePair "${manifestPath}/${name}.json" {
+        lib.nameValuePair "${manifestPath}/${name}.json" {
           text = builtins.toJSON manifest;
           mode = "0755";
         }
       ) cfg.manifests;
     })
 
-    (mkIf (cfg.unschedulable && cfg.enable) {
+    (lib.mkIf (cfg.unschedulable && cfg.enable) {
       services.kubernetes.kubelet.taints.unschedulable = {
         value = "true";
         effect = "NoSchedule";
diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
index e4f8cf44e703..03df146e55cc 100644
--- a/nixos/modules/services/cluster/kubernetes/pki.nix
+++ b/nixos/modules/services/cluster/kubernetes/pki.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   top = config.services.kubernetes;
   cfg = top.pki;
@@ -17,7 +14,7 @@ let
         algo = "rsa";
         size = 2048;
       };
-      names = singleton cfg.caSpec;
+      names = lib.singleton cfg.caSpec;
     }
   );
 
@@ -45,74 +42,74 @@ let
       keyFile = key;
     };
 
-  remote = with config.services; "https://${kubernetes.masterAddress}:${toString cfssl.port}";
+  remote = "https://${config.services.kubernetes.masterAddress}:${toString config.services.cfssl.port}";
 in
 {
   ###### interface
-  options.services.kubernetes.pki = with lib.types; {
+  options.services.kubernetes.pki = {
 
-    enable = mkEnableOption "easyCert issuer service";
+    enable = lib.mkEnableOption "easyCert issuer service";
 
-    certs = mkOption {
+    certs = lib.mkOption {
       description = "List of certificate specs to feed to cert generator.";
       default = { };
-      type = attrs;
+      type = lib.types.attrs;
     };
 
-    genCfsslCACert = mkOption {
+    genCfsslCACert = lib.mkOption {
       description = ''
         Whether to automatically generate cfssl CA certificate and key,
         if they don't exist.
       '';
       default = true;
-      type = bool;
+      type = lib.types.bool;
     };
 
-    genCfsslAPICerts = mkOption {
+    genCfsslAPICerts = lib.mkOption {
       description = ''
         Whether to automatically generate cfssl API webserver TLS cert and key,
         if they don't exist.
       '';
       default = true;
-      type = bool;
+      type = lib.types.bool;
     };
 
-    cfsslAPIExtraSANs = mkOption {
+    cfsslAPIExtraSANs = lib.mkOption {
       description = ''
         Extra x509 Subject Alternative Names to be added to the cfssl API webserver TLS cert.
       '';
       default = [ ];
       example = [ "subdomain.example.com" ];
-      type = listOf str;
+      type = lib.types.listOf lib.types.str;
     };
 
-    genCfsslAPIToken = mkOption {
+    genCfsslAPIToken = lib.mkOption {
       description = ''
         Whether to automatically generate cfssl API-token secret,
         if they doesn't exist.
       '';
       default = true;
-      type = bool;
+      type = lib.types.bool;
     };
 
-    pkiTrustOnBootstrap = mkOption {
+    pkiTrustOnBootstrap = lib.mkOption {
       description = "Whether to always trust remote cfssl server upon initial PKI bootstrap.";
       default = true;
-      type = bool;
+      type = lib.types.bool;
     };
 
-    caCertPathPrefix = mkOption {
+    caCertPathPrefix = lib.mkOption {
       description = ''
         Path-prefrix for the CA-certificate to be used for cfssl signing.
         Suffixes ".pem" and "-key.pem" will be automatically appended for
         the public and private keys respectively.
       '';
       default = "${config.services.cfssl.dataDir}/ca";
-      defaultText = literalExpression ''"''${config.services.cfssl.dataDir}/ca"'';
-      type = str;
+      defaultText = lib.literalExpression ''"''${config.services.cfssl.dataDir}/ca"'';
+      type = lib.types.str;
     };
 
-    caSpec = mkOption {
+    caSpec = lib.mkOption {
       description = "Certificate specification for the auto-generated CAcert.";
       default = {
         CN = "kubernetes-cluster-ca";
@@ -120,22 +117,22 @@ in
         OU = "services.kubernetes.pki.caSpec";
         L = "auto-generated";
       };
-      type = attrs;
+      type = lib.types.attrs;
     };
 
-    etcClusterAdminKubeconfig = mkOption {
+    etcClusterAdminKubeconfig = lib.mkOption {
       description = ''
         Symlink a kubeconfig with cluster-admin privileges to environment path
         (/etc/\<path\>).
       '';
       default = null;
-      type = nullOr str;
+      type = lib.types.nullOr lib.types.str;
     };
 
   };
 
   ###### implementation
-  config = mkIf cfg.enable (
+  config = lib.mkIf cfg.enable (
     let
       cfsslCertPathPrefix = "${config.services.cfssl.dataDir}/cfssl";
       cfsslCert = "${cfsslCertPathPrefix}.pem";
@@ -143,7 +140,7 @@ in
     in
     {
 
-      services.cfssl = mkIf (top.apiserver.enable) {
+      services.cfssl = lib.mkIf (top.apiserver.enable) {
         enable = true;
         address = "0.0.0.0";
         tlsCert = cfsslCert;
@@ -172,24 +169,25 @@ in
       };
 
       systemd.services.cfssl.preStart =
-        with pkgs;
-        with config.services.cfssl;
-        mkIf (top.apiserver.enable) (
-          concatStringsSep "\n" [
+        let
+          cfsslDataDir = config.services.cfssl.dataDir;
+        in
+        lib.mkIf (top.apiserver.enable) (
+          lib.concatStringsSep "\n" [
             "set -e"
-            (optionalString cfg.genCfsslCACert ''
+            (lib.optionalString cfg.genCfsslCACert ''
               if [ ! -f "${cfg.caCertPathPrefix}.pem" ]; then
-                ${cfssl}/bin/cfssl genkey -initca ${csrCA} | \
-                  ${cfssl}/bin/cfssljson -bare ${cfg.caCertPathPrefix}
+                ${pkgs.cfssl}/bin/cfssl genkey -initca ${csrCA} | \
+                  ${pkgs.cfssl}/bin/cfssljson -bare ${cfg.caCertPathPrefix}
               fi
             '')
-            (optionalString cfg.genCfsslAPICerts ''
-              if [ ! -f "${dataDir}/cfssl.pem" ]; then
-                ${cfssl}/bin/cfssl gencert -ca "${cfg.caCertPathPrefix}.pem" -ca-key "${cfg.caCertPathPrefix}-key.pem" ${csrCfssl} | \
-                  ${cfssl}/bin/cfssljson -bare ${cfsslCertPathPrefix}
+            (lib.optionalString cfg.genCfsslAPICerts ''
+              if [ ! -f "${cfsslDataDir}/cfssl.pem" ]; then
+                ${pkgs.cfssl}/bin/cfssl gencert -ca "${cfg.caCertPathPrefix}.pem" -ca-key "${cfg.caCertPathPrefix}-key.pem" ${csrCfssl} | \
+                  ${pkgs.cfssl}/bin/cfssljson -bare ${cfsslCertPathPrefix}
               fi
             '')
-            (optionalString cfg.genCfsslAPIToken ''
+            (lib.optionalString cfg.genCfsslAPIToken ''
               if [ ! -f "${cfsslAPITokenPath}" ]; then
                 install -o cfssl -m 400 <(head -c ${
                   toString (cfsslAPITokenLength / 2)
@@ -203,7 +201,7 @@ in
         description = "Kubernetes certmgr bootstrapper";
         wantedBy = [ "certmgr.service" ];
         after = [ "cfssl.target" ];
-        script = concatStringsSep "\n" [
+        script = lib.concatStringsSep "\n" [
           ''
             set -e
 
@@ -219,7 +217,7 @@ in
               install -m 600 /dev/null "${certmgrAPITokenPath}"
             fi
           ''
-          (optionalString (cfg.pkiTrustOnBootstrap) ''
+          (lib.optionalString (cfg.pkiTrustOnBootstrap) ''
             if [ ! -f "${top.caFile}" ] || [ $(cat "${top.caFile}" | wc -c) -lt 1 ]; then
               ${pkgs.curl}/bin/curl --fail-early -f -kd '{}' ${remote}/api/v1/cfssl/info | \
                 ${pkgs.cfssl}/bin/cfssljson -stdout >${top.caFile}
@@ -261,7 +259,7 @@ in
               };
             };
           in
-          mapAttrs mkSpec cfg.certs;
+          lib.mapAttrs mkSpec cfg.certs;
       };
 
       #TODO: Get rid of kube-addon-manager in the future for the following reasons
@@ -269,38 +267,39 @@ in
       # - it assumes that it is clusterAdmin or can gain clusterAdmin rights through serviceAccount
       # - it is designed to be used with k8s system components only
       # - it would be better with a more Nix-oriented way of managing addons
-      systemd.services.kube-addon-manager = mkIf top.addonManager.enable (mkMerge [
-        {
-          environment.KUBECONFIG =
-            with cfg.certs.addonManager;
-            top.lib.mkKubeConfig "addon-manager" {
-              server = top.apiserverAddress;
-              certFile = cert;
-              keyFile = key;
-            };
-        }
-
-        (optionalAttrs (top.addonManager.bootstrapAddons != { }) {
-          serviceConfig.PermissionsStartOnly = true;
-          preStart =
-            with pkgs;
-            let
-              files = mapAttrsToList (
-                n: v: writeText "${n}.json" (builtins.toJSON v)
-              ) top.addonManager.bootstrapAddons;
-            in
-            ''
-              export KUBECONFIG=${clusterAdminKubeconfig}
-              ${top.package}/bin/kubectl apply -f ${concatStringsSep " \\\n -f " files}
-            '';
-        })
-      ]);
-
-      environment.etc.${cfg.etcClusterAdminKubeconfig}.source = mkIf (
+      systemd.services.kube-addon-manager = lib.mkIf top.addonManager.enable (
+        lib.mkMerge [
+          {
+            environment.KUBECONFIG =
+              with cfg.certs.addonManager;
+              top.lib.mkKubeConfig "addon-manager" {
+                server = top.apiserverAddress;
+                certFile = cert;
+                keyFile = key;
+              };
+          }
+
+          (lib.optionalAttrs (top.addonManager.bootstrapAddons != { }) {
+            serviceConfig.PermissionsStartOnly = true;
+            preStart =
+              let
+                files = lib.mapAttrsToList (
+                  n: v: pkgs.writeText "${n}.json" (builtins.toJSON v)
+                ) top.addonManager.bootstrapAddons;
+              in
+              ''
+                export KUBECONFIG=${clusterAdminKubeconfig}
+                ${top.package}/bin/kubectl apply -f ${lib.concatStringsSep " \\\n -f " files}
+              '';
+          })
+        ]
+      );
+
+      environment.etc.${cfg.etcClusterAdminKubeconfig}.source = lib.mkIf (
         cfg.etcClusterAdminKubeconfig != null
       ) clusterAdminKubeconfig;
 
-      environment.systemPackages = mkIf (top.kubelet.enable || top.proxy.enable) [
+      environment.systemPackages = lib.mkIf (top.kubelet.enable || top.proxy.enable) [
         (pkgs.writeScriptBin "nixos-kubernetes-node-join" ''
           set -e
           exec 1>&2
@@ -331,19 +330,19 @@ in
 
           echo "Waiting for certs to appear..." >&1
 
-          ${optionalString top.kubelet.enable ''
+          ${lib.optionalString top.kubelet.enable ''
             while [ ! -f ${cfg.certs.kubelet.cert} ]; do sleep 1; done
             echo "Restarting kubelet..." >&1
             systemctl restart kubelet
           ''}
 
-          ${optionalString top.proxy.enable ''
+          ${lib.optionalString top.proxy.enable ''
             while [ ! -f ${cfg.certs.kubeProxyClient.cert} ]; do sleep 1; done
             echo "Restarting kube-proxy..." >&1
             systemctl restart kube-proxy
           ''}
 
-          ${optionalString top.flannel.enable ''
+          ${lib.optionalString top.flannel.enable ''
             while [ ! -f ${cfg.certs.flannelClient.cert} ]; do sleep 1; done
             echo "Restarting flannel..." >&1
             systemctl restart flannel
@@ -361,11 +360,11 @@ in
         advertiseClientUrls = [ "https://etcd.local:2379" ];
         initialCluster = [ "${top.masterAddress}=https://etcd.local:2380" ];
         initialAdvertisePeerUrls = [ "https://etcd.local:2380" ];
-        certFile = mkDefault cert;
-        keyFile = mkDefault key;
-        trustedCaFile = mkDefault caCert;
+        certFile = lib.mkDefault cert;
+        keyFile = lib.mkDefault key;
+        trustedCaFile = lib.mkDefault caCert;
       };
-      networking.extraHosts = mkIf (config.services.etcd.enable) ''
+      networking.extraHosts = lib.mkIf (config.services.etcd.enable) ''
         127.0.0.1 etcd.${top.addons.dns.clusterDomain} etcd.local
       '';
 
@@ -379,54 +378,54 @@ in
 
       services.kubernetes = {
 
-        apiserver = mkIf top.apiserver.enable (
+        apiserver = lib.mkIf top.apiserver.enable (
           with cfg.certs.apiServer;
           {
             etcd = with cfg.certs.apiserverEtcdClient; {
               servers = [ "https://etcd.local:2379" ];
-              certFile = mkDefault cert;
-              keyFile = mkDefault key;
-              caFile = mkDefault caCert;
+              certFile = lib.mkDefault cert;
+              keyFile = lib.mkDefault key;
+              caFile = lib.mkDefault caCert;
             };
-            clientCaFile = mkDefault caCert;
-            tlsCertFile = mkDefault cert;
-            tlsKeyFile = mkDefault key;
-            serviceAccountKeyFile = mkDefault cfg.certs.serviceAccount.cert;
-            serviceAccountSigningKeyFile = mkDefault cfg.certs.serviceAccount.key;
-            kubeletClientCaFile = mkDefault caCert;
-            kubeletClientCertFile = mkDefault cfg.certs.apiserverKubeletClient.cert;
-            kubeletClientKeyFile = mkDefault cfg.certs.apiserverKubeletClient.key;
-            proxyClientCertFile = mkDefault cfg.certs.apiserverProxyClient.cert;
-            proxyClientKeyFile = mkDefault cfg.certs.apiserverProxyClient.key;
+            clientCaFile = lib.mkDefault caCert;
+            tlsCertFile = lib.mkDefault cert;
+            tlsKeyFile = lib.mkDefault key;
+            serviceAccountKeyFile = lib.mkDefault cfg.certs.serviceAccount.cert;
+            serviceAccountSigningKeyFile = lib.mkDefault cfg.certs.serviceAccount.key;
+            kubeletClientCaFile = lib.mkDefault caCert;
+            kubeletClientCertFile = lib.mkDefault cfg.certs.apiserverKubeletClient.cert;
+            kubeletClientKeyFile = lib.mkDefault cfg.certs.apiserverKubeletClient.key;
+            proxyClientCertFile = lib.mkDefault cfg.certs.apiserverProxyClient.cert;
+            proxyClientKeyFile = lib.mkDefault cfg.certs.apiserverProxyClient.key;
           }
         );
-        controllerManager = mkIf top.controllerManager.enable {
-          serviceAccountKeyFile = mkDefault cfg.certs.serviceAccount.key;
+        controllerManager = lib.mkIf top.controllerManager.enable {
+          serviceAccountKeyFile = lib.mkDefault cfg.certs.serviceAccount.key;
           rootCaFile = cfg.certs.controllerManagerClient.caCert;
           kubeconfig = with cfg.certs.controllerManagerClient; {
-            certFile = mkDefault cert;
-            keyFile = mkDefault key;
+            certFile = lib.mkDefault cert;
+            keyFile = lib.mkDefault key;
           };
         };
-        scheduler = mkIf top.scheduler.enable {
+        scheduler = lib.mkIf top.scheduler.enable {
           kubeconfig = with cfg.certs.schedulerClient; {
-            certFile = mkDefault cert;
-            keyFile = mkDefault key;
+            certFile = lib.mkDefault cert;
+            keyFile = lib.mkDefault key;
           };
         };
-        kubelet = mkIf top.kubelet.enable {
-          clientCaFile = mkDefault cfg.certs.kubelet.caCert;
-          tlsCertFile = mkDefault cfg.certs.kubelet.cert;
-          tlsKeyFile = mkDefault cfg.certs.kubelet.key;
+        kubelet = lib.mkIf top.kubelet.enable {
+          clientCaFile = lib.mkDefault cfg.certs.kubelet.caCert;
+          tlsCertFile = lib.mkDefault cfg.certs.kubelet.cert;
+          tlsKeyFile = lib.mkDefault cfg.certs.kubelet.key;
           kubeconfig = with cfg.certs.kubeletClient; {
-            certFile = mkDefault cert;
-            keyFile = mkDefault key;
+            certFile = lib.mkDefault cert;
+            keyFile = lib.mkDefault key;
           };
         };
-        proxy = mkIf top.proxy.enable {
+        proxy = lib.mkIf top.proxy.enable {
           kubeconfig = with cfg.certs.kubeProxyClient; {
-            certFile = mkDefault cert;
-            keyFile = mkDefault key;
+            certFile = lib.mkDefault cert;
+            keyFile = lib.mkDefault key;
           };
         };
       };
diff --git a/nixos/modules/services/cluster/kubernetes/proxy.nix b/nixos/modules/services/cluster/kubernetes/proxy.nix
index 32d2b072f587..bd6b1a514b25 100644
--- a/nixos/modules/services/cluster/kubernetes/proxy.nix
+++ b/nixos/modules/services/cluster/kubernetes/proxy.nix
@@ -5,9 +5,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   top = config.services.kubernetes;
   otop = options.services.kubernetes;
@@ -15,58 +12,58 @@ let
 in
 {
   imports = [
-    (mkRenamedOptionModule
+    (lib.mkRenamedOptionModule
       [ "services" "kubernetes" "proxy" "address" ]
       [ "services" "kubernetes" "proxy" "bindAddress" ]
     )
   ];
 
   ###### interface
-  options.services.kubernetes.proxy = with lib.types; {
+  options.services.kubernetes.proxy = {
 
-    bindAddress = mkOption {
+    bindAddress = lib.mkOption {
       description = "Kubernetes proxy listening address.";
       default = "0.0.0.0";
-      type = str;
+      type = lib.types.str;
     };
 
-    enable = mkEnableOption "Kubernetes proxy";
+    enable = lib.mkEnableOption "Kubernetes proxy";
 
-    extraOpts = mkOption {
+    extraOpts = lib.mkOption {
       description = "Kubernetes proxy extra command line options.";
       default = "";
-      type = separatedString " ";
+      type = lib.types.separatedString " ";
     };
 
-    featureGates = mkOption {
+    featureGates = lib.mkOption {
       description = "Attribute set of feature gates.";
       default = top.featureGates;
-      defaultText = literalExpression "config.${otop.featureGates}";
-      type = attrsOf bool;
+      defaultText = lib.literalExpression "config.${otop.featureGates}";
+      type = lib.types.attrsOf lib.types.bool;
     };
 
-    hostname = mkOption {
+    hostname = lib.mkOption {
       description = "Kubernetes proxy hostname override.";
       default = config.networking.hostName;
-      defaultText = literalExpression "config.networking.hostName";
-      type = str;
+      defaultText = lib.literalExpression "config.networking.hostName";
+      type = lib.types.str;
     };
 
     kubeconfig = top.lib.mkKubeConfigOptions "Kubernetes proxy";
 
-    verbosity = mkOption {
+    verbosity = lib.mkOption {
       description = ''
         Optional glog verbosity level for logging statements. See
         <https://github.com/kubernetes/community/blob/master/contributors/devel/logging.md>
       '';
       default = null;
-      type = nullOr int;
+      type = lib.types.nullOr lib.types.int;
     };
 
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.kube-proxy = {
       description = "Kubernetes Proxy Service";
       wantedBy = [ "kubernetes.target" ];
@@ -80,18 +77,18 @@ in
         ExecStart = ''
           ${top.package}/bin/kube-proxy \
           --bind-address=${cfg.bindAddress} \
-          ${optionalString (top.clusterCidr != null) "--cluster-cidr=${top.clusterCidr}"} \
+          ${lib.optionalString (top.clusterCidr != null) "--cluster-cidr=${top.clusterCidr}"} \
           ${
-            optionalString (cfg.featureGates != { })
+            lib.optionalString (cfg.featureGates != { })
               "--feature-gates=${
-                concatStringsSep "," (
-                  builtins.attrValues (mapAttrs (n: v: "${n}=${trivial.boolToString v}") cfg.featureGates)
+                lib.concatStringsSep "," (
+                  builtins.attrValues (lib.mapAttrs (n: v: "${n}=${lib.trivial.boolToString v}") cfg.featureGates)
                 )
               }"
           } \
           --hostname-override=${cfg.hostname} \
           --kubeconfig=${top.lib.mkKubeConfig "kube-proxy" cfg.kubeconfig} \
-          ${optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
+          ${lib.optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
           ${cfg.extraOpts}
         '';
         WorkingDirectory = top.dataDir;
@@ -103,7 +100,7 @@ in
       };
     };
 
-    services.kubernetes.proxy.hostname = with config.networking; mkDefault hostName;
+    services.kubernetes.proxy.hostname = lib.mkDefault config.networking.hostName;
 
     services.kubernetes.pki.certs = {
       kubeProxyClient = top.lib.mkCert {
@@ -113,7 +110,7 @@ in
       };
     };
 
-    services.kubernetes.proxy.kubeconfig.server = mkDefault top.apiserverAddress;
+    services.kubernetes.proxy.kubeconfig.server = lib.mkDefault top.apiserverAddress;
   };
 
   meta.buildDocsInSandbox = false;
diff --git a/nixos/modules/services/continuous-integration/gocd-server/default.nix b/nixos/modules/services/continuous-integration/gocd-server/default.nix
index de4403b30208..a412f902c330 100644
--- a/nixos/modules/services/continuous-integration/gocd-server/default.nix
+++ b/nixos/modules/services/continuous-integration/gocd-server/default.nix
@@ -5,9 +5,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.gocd-server;
   opt = options.services.gocd-server;
@@ -15,27 +12,27 @@ in
 {
   options = {
     services.gocd-server = {
-      enable = mkEnableOption "gocd-server";
+      enable = lib.mkEnableOption "gocd-server";
 
-      user = mkOption {
+      user = lib.mkOption {
         default = "gocd-server";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           User the Go.CD server should execute under.
         '';
       };
 
-      group = mkOption {
+      group = lib.mkOption {
         default = "gocd-server";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           If the default user "gocd-server" is configured then this is the primary group of that user.
         '';
       };
 
-      extraGroups = mkOption {
+      extraGroups = lib.mkOption {
         default = [ ];
-        type = types.listOf types.str;
+        type = lib.types.listOf lib.types.str;
         example = [
           "wheel"
           "docker"
@@ -45,40 +42,40 @@ in
         '';
       };
 
-      listenAddress = mkOption {
+      listenAddress = lib.mkOption {
         default = "0.0.0.0";
         example = "localhost";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           Specifies the bind address on which the Go.CD server HTTP interface listens.
         '';
       };
 
-      port = mkOption {
+      port = lib.mkOption {
         default = 8153;
-        type = types.port;
+        type = lib.types.port;
         description = ''
           Specifies port number on which the Go.CD server HTTP interface listens.
         '';
       };
 
-      sslPort = mkOption {
+      sslPort = lib.mkOption {
         default = 8154;
-        type = types.port;
+        type = lib.types.port;
         description = ''
           Specifies port number on which the Go.CD server HTTPS interface listens.
         '';
       };
 
-      workDir = mkOption {
+      workDir = lib.mkOption {
         default = "/var/lib/go-server";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           Specifies the working directory in which the Go.CD server java archive resides.
         '';
       };
 
-      packages = mkOption {
+      packages = lib.mkOption {
         default = [
           pkgs.stdenv
           pkgs.jre
@@ -86,31 +83,31 @@ in
           config.programs.ssh.package
           pkgs.nix
         ];
-        defaultText = literalExpression "[ pkgs.stdenv pkgs.jre pkgs.git config.programs.ssh.package pkgs.nix ]";
-        type = types.listOf types.package;
+        defaultText = lib.literalExpression "[ pkgs.stdenv pkgs.jre pkgs.git config.programs.ssh.package pkgs.nix ]";
+        type = lib.types.listOf lib.types.package;
         description = ''
           Packages to add to PATH for the Go.CD server's process.
         '';
       };
 
-      initialJavaHeapSize = mkOption {
+      initialJavaHeapSize = lib.mkOption {
         default = "512m";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           Specifies the initial java heap memory size for the Go.CD server's java process.
         '';
       };
 
-      maxJavaHeapMemory = mkOption {
+      maxJavaHeapMemory = lib.mkOption {
         default = "1024m";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           Specifies the java maximum heap memory size for the Go.CD server's java process.
         '';
       };
 
-      startupOptions = mkOption {
-        type = types.listOf types.str;
+      startupOptions = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [
           "-Xms${cfg.initialJavaHeapSize}"
           "-Xmx${cfg.maxJavaHeapMemory}"
@@ -125,7 +122,7 @@ in
           "--add-opens=java.base/java.lang=ALL-UNNAMED"
           "--add-opens=java.base/java.util=ALL-UNNAMED"
         ];
-        defaultText = literalExpression ''
+        defaultText = lib.literalExpression ''
           [
             "-Xms''${config.${opt.initialJavaHeapSize}}"
             "-Xmx''${config.${opt.maxJavaHeapMemory}}"
@@ -148,9 +145,9 @@ in
         '';
       };
 
-      extraOptions = mkOption {
+      extraOptions = lib.mkOption {
         default = [ ];
-        type = types.listOf types.str;
+        type = lib.types.listOf lib.types.str;
         example = [
           "-X debug"
           "-Xrunjdwp:transport=dt_socket,server=y,suspend=n,address=5005"
@@ -167,9 +164,9 @@ in
         '';
       };
 
-      environment = mkOption {
+      environment = lib.mkOption {
         default = { };
-        type = with types; attrsOf str;
+        type = lib.types.attrsOf lib.types.str;
         description = ''
           Additional environment variables to be passed to the gocd-server process.
           As a base environment, gocd-server receives NIX_PATH from
@@ -180,12 +177,12 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    users.groups = optionalAttrs (cfg.group == "gocd-server") {
+  config = lib.mkIf cfg.enable {
+    users.groups = lib.optionalAttrs (cfg.group == "gocd-server") {
       gocd-server.gid = config.ids.gids.gocd-server;
     };
 
-    users.users = optionalAttrs (cfg.user == "gocd-server") {
+    users.users = lib.optionalAttrs (cfg.user == "gocd-server") {
       gocd-server = {
         description = "gocd-server user";
         createHome = true;
@@ -218,8 +215,8 @@ in
 
       script = ''
         ${pkgs.git}/bin/git config --global --add http.sslCAinfo ${config.security.pki.caBundle}
-        ${pkgs.jre}/bin/java -server ${concatStringsSep " " cfg.startupOptions} \
-                               ${concatStringsSep " " cfg.extraOptions}  \
+        ${pkgs.jre}/bin/java -server ${lib.concatStringsSep " " cfg.startupOptions} \
+                               ${lib.concatStringsSep " " cfg.extraOptions}  \
                               -jar ${pkgs.gocd-server}/go-server/lib/go.jar
       '';
 
