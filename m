From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] google-compute-image: use systemd-repart for EFI boot...
Date: Wed, 19 Nov 2025 09:23:04 +0000
Message-ID: <463135.patch.b430c9fb3e51@nixpkgs.nixlore.dev>
In-Reply-To: <463135@nixpkgs.nixlore.dev>
References: <463135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463135/commits/b430c9fb3e5159dae67439d0c41143fcbd2fd197
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...and enable systemd-boot in that case. Support for other bootloaders
can be added later on, if needed.

Support for legacy MBR booting (with GRUB) is retained, but emits a
warning that it will be removed before 25.06 is released unless it
turns out there is a reason it's still needed.

EFI booting has been the default on Google Compute Engine since
April 2020, 5.5 years ago.

Reasons for systemd-repart include not requiring a VM to build images
as well as more flexibility w.r.t. disk layouts compared to
`make-disk-image.nix`.
---
 .../virtualisation/google-compute-image.nix   | 184 +++++++++++++-----
 1 file changed, 138 insertions(+), 46 deletions(-)

diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
index 305758756a38..ce87b439e7e6 100644
--- a/nixos/modules/virtualisation/google-compute-image.nix
+++ b/nixos/modules/virtualisation/google-compute-image.nix
@@ -16,6 +16,25 @@ let
       ];
     }
   '';
+  configFile = if cfg.configFile == null then defaultConfigFile else cfg.configFile;
+
+  contentsToRepart =
+    contents:
+    lib.listToAttrs (
+      lib.map (
+        entry:
+        if (entry ? "user" || entry ? "group" || entry ? "mode") then
+          throw ''
+            virtualisation.googleComputeImage.contents: systemd-repart does not support setting user, group & mode.
+            If you need them, please use systemd.tmpfiles.rules instead.
+          ''
+        else
+          {
+            name = entry.target;
+            value.source = entry.source;
+          }
+      ) contents
+    );
 in
 {
 
@@ -23,6 +42,7 @@ in
     ./google-compute-config.nix
     ./disk-size-option.nix
     ../image/file-options.nix
+    ../image/repart.nix
     (lib.mkRenamedOptionModuleWith {
       sinceRelease = 2411;
       from = [
@@ -42,7 +62,7 @@ in
       type = with types; nullOr str;
       default = null;
       description = ''
-        A path to a configuration file which will be placed at `/etc/nixos/configuration.nix`
+          A path to a configuration file which will be placed at `/etc/nixos/configuration.nix`
         and be used when switching to a new configuration.
         If set to `null`, a default configuration is used, where the only import is
         `<nixpkgs/nixos/modules/virtualisation/google-compute-image.nix>`.
@@ -67,7 +87,7 @@ in
       type = with types; listOf attrs;
       default = [ ];
       description = ''
-        The files and directories to be placed in the image.
+          The files and directories to be placed in the image.
         This is a list of attribute sets {source, target, mode, user, group} where
         `source' is the file system object (regular file or directory) to be
         grafted in the file system at path `target', `mode' is a string containing
@@ -77,7 +97,7 @@ in
         When setting one of `user' or `group', the other needs to be set too.
       '';
       example = literalExpression ''
-        [
+          [
           {
             source = ./default.nix;
             target = "/etc/nixos/default.nix";
@@ -93,52 +113,124 @@ in
   };
 
   #### implementation
-  config = {
-    boot.initrd.availableKernelModules = [ "nvme" ];
-    boot.loader.grub = mkIf cfg.efi {
-      device = mkForce "nodev";
-      efiSupport = true;
-      efiInstallAsRemovable = true;
-    };
+  config = lib.mkMerge [
+    {
+      boot.initrd.availableKernelModules = [ "nvme" ];
+      boot.loader.grub = mkIf cfg.efi {
+        device = mkForce "nodev";
+        efiSupport = true;
+        efiInstallAsRemovable = true;
+      };
 
-    fileSystems."/boot" = mkIf cfg.efi {
-      device = "/dev/disk/by-label/ESP";
-      fsType = "vfat";
-    };
+      fileSystems."/boot" = mkIf cfg.efi {
+        device = "/dev/disk/by-label/ESP";
+        fsType = "vfat";
+      };
 
-    system.nixos.tags = [ "google-compute" ];
-    image.extension = "raw.tar.gz";
-    system.build.image = config.system.build.googleComputeImage;
-    system.build.googleComputeImage = import ../../lib/make-disk-image.nix {
-      name = "google-compute-image";
-      inherit (config.image) baseName;
-      postVM = ''
-        PATH=$PATH:${
-          with pkgs;
-          lib.makeBinPath [
-            gnutar
-            gzip
-          ]
+      system.nixos.tags = [ "google-compute" ];
+      image.extension = lib.mkForce "raw.tar.gz";
+      image.repart.name =
+        if config.system.name == "unnamed" then "google-compute-image" else config.system.name;
+    }
+    (lib.mkIf (!cfg.efi) {
+      warnings = [
+        ''
+          virtualisation.googleComputeImage: Support for legacy boot is scheduled for removal in NixOS 26.05.
+          Let us know if you need it in [github issue]
+        ''
+      ];
+
+      system.build.image = config.system.build.googleComputeImage;
+      system.build.googleComputeImage = import ../../lib/make-disk-image.nix {
+        name = "google-compute-image";
+        inherit (config.image) baseName;
+        postVM = ''
+              PATH=$PATH:${
+                with pkgs;
+                lib.makeBinPath [
+                  gnutar
+                  gzip
+                ]
+              }
+          pushd $out
+          # RTFM:
+          # https://cloud.google.com/compute/docs/images/create-custom
+          # https://cloud.google.com/compute/docs/import/import-existing-image
+          mv $diskImage disk.raw
+          tar -Sc disk.raw | gzip -${toString cfg.compressionLevel} > \
+            ${config.image.fileName}
+          rm disk.raw
+          popd
+        '';
+        format = "raw";
+        inherit configFile;
+        inherit (cfg) contents;
+        partitionTableType = "legacy";
+        inherit (config.virtualisation) diskSize;
+        memSize = cfg.buildMemSize;
+        inherit config lib pkgs;
+      };
+    })
+    (lib.mkIf cfg.efi {
+      assertions = [
+        {
+          assertion = config.boot.loader.systemd-boot.enable;
+          message = "virtualisation.googleComputeImage.efi only supports systemd-boot";
         }
-        pushd $out
-        # RTFM:
-        # https://cloud.google.com/compute/docs/images/create-custom
-        # https://cloud.google.com/compute/docs/import/import-existing-image
-        mv $diskImage disk.raw
-        tar -Sc disk.raw | gzip -${toString cfg.compressionLevel} > \
-          ${config.image.fileName}
-        rm disk.raw
-        popd
-      '';
-      format = "raw";
-      configFile = if cfg.configFile == null then defaultConfigFile else cfg.configFile;
-      inherit (cfg) contents;
-      partitionTableType = if cfg.efi then "efi" else "legacy";
-      inherit (config.virtualisation) diskSize;
-      memSize = cfg.buildMemSize;
-      inherit config lib pkgs;
-    };
+      ];
 
-  };
+      boot.loader.systemd-boot.enable = true;
+      system.build.googleComputeImage = config.system.build.image;
+      image = {
+        repart = {
+          # OVMF does not work with the default repart sector size of 4096
+          sectorSize = 512;
+
+          partitions = {
+            "esp" = {
+              contents =
+                let
+                  efiArch = pkgs.stdenv.hostPlatform.efiArch;
+                in
+                {
+                  "/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI".source =
+                    "${pkgs.systemd}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
 
+                  "/EFI/Linux/${config.system.boot.loader.ukiFile}".source =
+                    "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
+                };
+              repartConfig = {
+                Type = "esp";
+                Format = "vfat";
+                SizeMinBytes = "128M";
+              };
+            };
+
+            "nixos" = {
+              storePaths = [ config.system.build.toplevel ];
+              contents = (contentsToRepart cfg.contents) // {
+                "/etc/nixos/configuration.nix".source = configFile;
+              };
+              repartConfig = {
+                Type = "root";
+                Format = config.fileSystems."/".fsType;
+                Label = "nixos";
+              }
+              // (
+                if config.virtualisation.diskSize == "auto" then
+                  {
+                    Minimize = "guess";
+                  }
+                else
+                  {
+                    SizeMinBytes = "${toString config.virtualisation.diskSize}M";
+                  }
+              );
+            };
+          };
+        };
+      };
+
+    })
+  ];
 }
