From: "Jan B." <git@keksgesicht.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/installer: add option to change fileystem during sd-image creation
Date: Fri, 10 Oct 2025 19:56:18 +0000
Message-ID: <450774.patch.0d896304de68@nixpkgs.nixlore.dev>
In-Reply-To: <450774@nixpkgs.nixlore.dev>
References: <450774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450774/commits/0d896304de6875b630ff6426cd82781ae9149ad6
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enables the usage of different filesystems besides EXT4 for the root partition on the sd-card (e.g. BTRFS, XFS, ...)
---
 nixos/modules/installer/sd-card/sd-image.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
index 7a2e271c4dde..c43f1642cdec 100644
--- a/nixos/modules/installer/sd-card/sd-image.nix
+++ b/nixos/modules/installer/sd-card/sd-image.nix
@@ -21,7 +21,7 @@
 with lib;
 
 let
-  rootfsImage = pkgs.callPackage ../../../lib/make-ext4-fs.nix (
+  rootfsImage = pkgs.callPackage config.sdImage.rootFilesystemCreator (
     {
       inherit (config.sdImage) storePaths;
       compressImage = config.sdImage.compressImage;
@@ -128,6 +128,20 @@ in
       '';
     };
 
+    rootFilesystemCreator = mkOption {
+      type = types.oneOf [
+        types.package
+        types.path
+      ];
+      default = ../../../lib/make-ext4-fs.nix;
+      example = ''
+        nixpkgs/nixos/lib/make-btrfs-fs.nix
+      '';
+      description = ''
+        The filesystem creator used for the root partition.
+      '';
+    };
+
     firmwareSize = mkOption {
       type = types.int;
       # As of 2019-08-18 the Raspberry pi firmware + u-boot takes ~18MiB
