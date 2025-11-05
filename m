From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/amazonImage: add setting extraFsOptions
Date: Wed, 05 Nov 2025 16:23:10 +0000
Message-ID: <458868.patch.290e3d02df0f@nixpkgs.nixlore.dev>
In-Reply-To: <458868@nixpkgs.nixlore.dev>
References: <458868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458868/commits/290e3d02df0f33d1d52a88250b0eb346a4456a7a
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The filesystem baked into amazonImage constrains some configuration
(like bytes-to-inode ratio) which can not be modified ex post facto.
extraFsOptions is intended to be a catch-all configuration option to
support modifying values like these.
---
 nixos/lib/make-disk-image.nix                  |  7 +++++--
 nixos/maintainers/scripts/ec2/amazon-image.nix | 11 +++++++++++
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index f9785333a7a8..e1a9173219c5 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -150,6 +150,9 @@
   # The root file system type.
   fsType ? "ext4",
 
+  # i.e. [ "-i 256" ] for ext4
+  extraFsOptions ? [ ],
+
   # Filesystem label
   label ? if onlyNixStore then "nix-store" else "nixos",
 
@@ -616,11 +619,11 @@ let
           # Get start & length of the root partition in sectors to $START and $SECTORS.
           eval $(partx $diskImage -o START,SECTORS --nr ${rootPartition} --pairs)
 
-          mkfs.${fsType} -b ${blockSize} -F -L ${label} $diskImage -E offset=$(sectorsToBytes $START) $(sectorsToKilobytes $SECTORS)K
+          mkfs.${fsType} -b ${blockSize} -F -L ${label} ${lib.escapeShellArgs extraFsOptions} $diskImage -E offset=$(sectorsToBytes $START) $(sectorsToKilobytes $SECTORS)K
         ''
       else
         ''
-          mkfs.${fsType} -b ${blockSize} -F -L ${label} $diskImage
+          mkfs.${fsType} -b ${blockSize} -F -L ${label} ${lib.escapeShellArgs extraFsOptions} $diskImage
         ''
     }
 
diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index e0bb2b6d50ef..8e738d528648 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -56,6 +56,14 @@ in
     [ "nvme_core.io_timeout=${timeout}" ];
 
   options.amazonImage = {
+    extraFsOptions = mkOption {
+      default = [ ];
+      type = types.listOf types.str;
+      description = ''
+        Extra command-line options to pass to mkfs when creating the rootfs.
+      '';
+    };
+
     contents = mkOption {
       example = literalExpression ''
         [ { source = pkgs.memtest86 + "/memtest.bin";
@@ -171,7 +179,10 @@ in
         inherit (config.image) baseName;
         name = config.image.baseName;
 
+        extraFsOptions = cfg.extraFsOptions;
+
         fsType = "ext4";
+
         partitionTableType = if config.ec2.efi then "efi" else "legacy+gpt";
 
         inherit (config.virtualisation) diskSize;
