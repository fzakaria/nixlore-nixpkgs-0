From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] nixos/amazon-image: add amazonImage.root
Date: Thu, 19 Nov 2026 21:21:57 +0000
Message-ID: <590611.patch.9aa6749676f7@nixpkgs.nixlore.dev>
In-Reply-To: <590611@nixpkgs.nixlore.dev>
References: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611/commits/9aa6749676f77e2ffd91dd7c0f40264e576e12bf
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a read-only store the image doesn't need a root partition.
systemd-repart creates it in the initrd on first boot, at the volume's
full size.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/maintainers/scripts/ec2/README.md       |  30 ++++
 .../maintainers/scripts/ec2/amazon-image.nix  | 151 +++++++++++++++++-
 2 files changed, 175 insertions(+), 6 deletions(-)

diff --git a/nixos/maintainers/scripts/ec2/README.md b/nixos/maintainers/scripts/ec2/README.md
index 12223f91139d..85739534cd5f 100644
--- a/nixos/maintainers/scripts/ec2/README.md
+++ b/nixos/maintainers/scripts/ec2/README.md
@@ -49,6 +49,10 @@ images and partition 4 otherwise. Find partitions by `label`, or read their
 
 `partitions.root.size` is the root partition's size in the image. Instances grow
 the partition and its file system to fill the volume on first boot.
+
+With `amazonImage.root = "first-boot"`, the image has no root partition and
+`partitions.root` is absent. Don't expect it.
+
 ## Root partition growth
 
 On first boot, and after the EBS volume grows, systemd-repart grows the root
@@ -65,6 +69,32 @@ enabled. `boot.growPartition` refuses to run alongside systemd-repart, so such a
 configuration fails to evaluate until you add `root` back or set
 `boot.growPartition = false`.
 
+## Creating root on first boot
+
+With `amazonImage.store = "erofs"` and `nix.enable = false`, the image needs no
+root partition. `amazonImage.root = "first-boot"` leaves it out, and
+systemd-repart creates it in the initrd on first boot, filling the volume, with
+`amazonImage.rootFsType` (ext4 or xfs).
+
+systemd-repart creates root on the disk that has the `nix-store` partition. See
+[Volumes cloned from the image](#volumes-cloned-from-the-image) for what happens
+when more than one disk has one.
+
+## Volumes cloned from the image
+
+Don't attach a volume cloned from this image's volume, or from a running
+instance's root volume, to an instance that boots this image, at first boot or
+later.
+
+* With `amazonImage.root = "first-boot"`, the initrd checks on every boot
+  whether more than one disk has a `nix-store` partition. If so, it stops in
+  emergency mode before systemd-repart runs, and writes to neither disk. Detach
+  the volume and reboot.
+* With `amazonImage.store = "erofs"` or `"erofs-overlay"` and
+  `amazonImage.root = "image"`, there is no such check. The initrd mounts the
+  store by its partition label and root by its file system label, so it can
+  mount either of them from the clone.
+
 ## Roadmap
 
 * @arianvp is planning to perhaps rewrite `upload-ami` to use coldnsap
diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index e876feb0fb2d..b36373efe0f3 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -4,12 +4,14 @@
   options,
   lib,
   pkgs,
+  utils,
   ...
 }:
 
 let
   inherit (lib)
     mkDefault
+    mkMerge
     mkIf
     mkOption
     optionalString
@@ -117,6 +119,16 @@ let
           "limine";
     }
     // lib.optionalAttrs biosBootPartition { legacy-bios = "limine"; };
+  firstBootRoot = cfg.root == "first-boot";
+  rootLabel = "nixos";
+  # The disk with the store partition.
+  bootDisk = "/dev/disk/amazon-image-boot";
+  isBootDisk = pkgs.writeShellScript "amazon-image-is-boot-disk" ''
+    while read -r name; do
+      [[ $name == nix-store ]] && exit 0
+    done < <(${lib.getExe' pkgs.util-linux "partx"} --show --noheadings --output NAME "$1" 2> /dev/null)
+    exit 1
+  '';
   # systemd-repart doesn't label erofs file systems.
   storeDevice = "/dev/disk/by-partlabel/nix-store";
   storeFileSystems =
@@ -185,7 +197,9 @@ let
         chmod 0700 root-home root-home/.nix-defexpr
         echo "CopyFiles=$PWD/root-home:/root" >> repart.d/root.conf
       ''}
-      echo "CopyFiles=$PWD/nix-state:/nix/var/nix" >> repart.d/root.conf
+      ${optionalString (!firstBootRoot) ''
+        echo "CopyFiles=$PWD/nix-state:/nix/var/nix" >> repart.d/root.conf
+      ''}
 
       mkdir -p esp
       echo "CopyFiles=$PWD/esp:/" >> repart.d/esp.conf
@@ -362,6 +376,35 @@ in
   ];
 
   options.amazonImage = {
+    root = mkOption {
+      type = types.enum [
+        "image"
+        "first-boot"
+      ];
+      default = "image";
+      description = ''
+        Where the root file system comes from.
+
+        - `"image"` ships it in the image, and instances grow it to fill the
+          volume.
+        - `"first-boot"` leaves it out. systemd-repart creates it in the initrd
+          on first boot, at the volume's full size. Needs `store = "erofs"` and
+          `nix.enable = false`. {file}`image-info.json` then has no
+          `partitions.root`.
+      '';
+    };
+
+    rootFsType = mkOption {
+      type = types.enum [
+        "ext4"
+        "xfs"
+      ];
+      default = "ext4";
+      description = ''
+        File system of the root partition that `root = "first-boot"` creates.
+      '';
+    };
+
     contents = mkOption {
       type = types.listOf (
         types.submodule {
@@ -384,7 +427,11 @@ in
         ]
       '';
       default = [ ];
-      description = "Files to copy to fixed locations in the root file system of the image.";
+      description = ''
+        Files to copy to fixed locations in the root file system of the image.
+        With `root = "first-boot"`, systemd-tmpfiles copies them on every boot
+        where they are missing, so a deleted file comes back.
+      '';
     };
 
     format = mkOption {
@@ -618,6 +665,18 @@ in
         assertion = lib.all (file: !lib.hasInfix "*" (toString file.source)) cfg.contents;
         message = "amazonImage.contents does not support glob patterns in `source`.";
       }
+      {
+        assertion = firstBootRoot -> readOnlyStore;
+        message = "amazonImage.root = \"first-boot\" needs amazonImage.store = \"erofs\", so that the image holds the whole system without a root partition.";
+      }
+      {
+        assertion = firstBootRoot -> !config.nix.enable;
+        message = "amazonImage.root = \"first-boot\" needs nix.enable = false. Nix keeps its database on the root file system, which the image doesn't have.";
+      }
+      {
+        assertion = cfg.rootFsType != "ext4" -> firstBootRoot;
+        message = "amazonImage.rootFsType only applies to amazonImage.root = \"first-boot\".";
+      }
       {
         assertion = systemdBoot || limine.enable || ukiBoot;
         message = "The Amazon image boots with systemd-boot or Limine.";
@@ -655,7 +714,66 @@ in
 
     # Grow root, the last partition, in the initrd instead of with growpart.
     boot.initrd.systemd.repart.enable = mkDefault true;
-    systemd.repart.partitions.root.Type = "root";
+    systemd.repart.partitions.root = {
+      Type = "root";
+    }
+    # With root = "first-boot", systemd-repart creates root instead.
+    // lib.optionalAttrs firstBootRoot {
+      Format = cfg.rootFsType;
+      Label = rootLabel;
+    };
+    # There is no root yet to find the disk by.
+    boot.initrd.systemd.repart.device = mkIf firstBootRoot bootDisk;
+    # A new EBS volume already reads as zeros.
+    boot.initrd.systemd.repart.discard = mkIf firstBootRoot (mkDefault false);
+    boot.initrd.supportedFilesystems = mkIf firstBootRoot { ${cfg.rootFsType} = true; };
+    boot.initrd.systemd.storePaths = mkIf firstBootRoot [
+      isBootDisk
+      (lib.getExe' pkgs.util-linux "partx")
+    ];
+    boot.initrd.services.udev.rules = mkIf firstBootRoot ''
+      SUBSYSTEM=="block", ENV{DEVTYPE}=="disk", ENV{ID_PART_TABLE_TYPE}=="gpt", PROGRAM="${isBootDisk} $devnode", SYMLINK+="${lib.removePrefix "/dev/" bootDisk}"
+    '';
+    boot.initrd.systemd.services = mkIf firstBootRoot {
+      # A clone of the volume has a store partition too, and could get root.
+      amazon-image-boot-disk = {
+        description = "Check that one disk holds the Nix store";
+        requiredBy = [ "systemd-repart.service" ];
+        after = [ "${utils.escapeSystemdPath bootDisk}.device" ];
+        before = [
+          "systemd-repart.service"
+          "initrd-switch-root.target"
+          "shutdown.target"
+        ];
+        conflicts = [
+          "initrd-switch-root.target"
+          "shutdown.target"
+        ];
+        unitConfig = {
+          DefaultDependencies = false;
+          OnFailure = "emergency.target";
+          OnFailureJobMode = "replace-irreversibly";
+        };
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          StandardError = "journal+console";
+        };
+        script = ''
+          disks=()
+          for dev in /sys/block/*; do
+            (( $(< "$dev/size") > 0 )) || continue
+            if ${isBootDisk} "/dev/''${dev##*/}"; then
+              disks+=("/dev/''${dev##*/}")
+            fi
+          done
+          if (( ''${#disks[@]} > 1 )); then
+            echo "''${disks[*]} all have a nix-store partition. Not creating root on any of them." >&2
+            exit 1
+          fi
+        '';
+      };
+    };
 
     # systemd-boot can't boot legacy BIOS.
     boot.loader.systemd-boot.enable = mkDefault (bootMode == "uefi" && !ukiBoot);
@@ -665,7 +783,17 @@ in
     boot.initrd.systemd.dmVerity.enable = mkIf cfg.verity true;
     boot.initrd.nix-store-veritysetup.enable = mkIf cfg.verity true;
 
-    fileSystems = storeFileSystems;
+    fileSystems = mkMerge [
+      storeFileSystems
+      (mkIf firstBootRoot {
+        "/" = {
+          device = "/dev/disk/by-partlabel/${rootLabel}";
+          fsType = cfg.rootFsType;
+          autoResize = true;
+          options = [ "x-systemd.after=systemd-repart.service" ];
+        };
+      })
+    ];
     # Instances can't update channels on a read-only store.
     nix.channel.enable = mkIf readOnlyStore (mkDefault false);
     # Nix chowns the store to its build group on start, which fails on a read-only store.
@@ -673,6 +801,17 @@ in
     # switch-to-configuration and the boot loader installer need a writable store.
     system.switch.enable = mkIf readOnlyStore (mkDefault false);
 
+    # What the image would otherwise copy into root.
+    systemd.tmpfiles.settings.amazon-image = mkIf firstBootRoot (
+      {
+        "/nix/var/nix/profiles/system".L.argument = "/run/booted-system";
+      }
+      // lib.genAttrs' cfg.contents (
+        { source, target }:
+        lib.nameValuePair "/${lib.removePrefix "/" target}" { C.argument = "${source}"; }
+      )
+    );
+
     image.repart = {
       # Larger compression clusters make the image about 6% smaller.
       mkfsOptions.erofs = mkIf erofsStore [ "-C65536" ];
@@ -724,7 +863,7 @@ in
             Minimize = "best";
           };
         };
-        root = {
+        root = mkIf (!firstBootRoot) {
           storePaths = lib.optionals (!erofsStore) storePaths;
           contents = {
             "/etc/nixos/configuration.nix".source = configFile;
@@ -735,7 +874,7 @@ in
           repartConfig = {
             Type = "root";
             Format = config.fileSystems."/".fsType;
-            Label = "nixos";
+            Label = rootLabel;
           }
           // lib.optionalAttrs autoSize { Minimize = "guess"; };
         };
