From: "Darren Worrall" <darren.worrall@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] nixos/cloud-images: Implement virtualisation.configFile
Date: Tue, 23 Jun 2026 16:13:05 +0000
Message-ID: <534637.patch.328791fda826@nixpkgs.nixlore.dev>
In-Reply-To: <534637@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637/commits/328791fda8262f0d4322d6f4a4aa1038d0151adf
X-GitHub-Login: DazWorrall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And plumb amazon-image, azure-image, and google-compute-image. Preserves
compatibility with googleComputeImage.configFile
---
 nixos/maintainers/scripts/ec2/amazon-image.nix     | 13 +++----------
 nixos/modules/virtualisation/azure-image.nix       | 14 ++++----------
 .../modules/virtualisation/config-file-option.nix  | 12 ++++++++++++
 .../virtualisation/google-compute-image.nix        | 11 +++++++----
 4 files changed, 26 insertions(+), 24 deletions(-)
 create mode 100644 nixos/modules/virtualisation/config-file-option.nix

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 6740e9dbd40e..3a9fdcbaac60 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -31,6 +31,7 @@ in
 {
   imports = [
     ../../../modules/virtualisation/amazon-image.nix
+    ../../../modules/virtualisation/config-file-option.nix
     ../../../modules/virtualisation/disk-size-option.nix
     ../../../modules/image/file-options.nix
     (lib.mkRenamedOptionModuleWith {
@@ -58,15 +59,6 @@ in
   ];
 
   options.amazonImage = {
-    configFile = mkOption {
-      type = types.path;
-      default = defaultConfigFile;
-      description = ''
-        A path to a configuration file which will be placed at `/etc/nixos/configuration.nix`
-        and be used when switching to a new configuration.
-      '';
-    };
-
     contents = mkOption {
       example = literalExpression ''
         [ { source = pkgs.memtest86 + "/memtest.bin";
@@ -94,6 +86,7 @@ in
 
   # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
   # to avoid breaking existing configs using that.
+  config.virtualisation.configFile = lib.mkDefault defaultConfigFile;
   config.virtualisation.diskSize = lib.mkOverride 1490 (4 * 1024);
   config.virtualisation.diskSizeAutoSupported = !config.ec2.zfs.enable;
 
@@ -103,7 +96,7 @@ in
 
   config.system.build.amazonImage =
     let
-      configFile = cfg.configFile;
+      configFile = config.virtualisation.configFile;
 
       zfsBuilder = import ../../../lib/make-multi-disk-zfs-image.nix {
         inherit
diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
index 234f2ae16ab6..7b228a390d9f 100644
--- a/nixos/modules/virtualisation/azure-image.nix
+++ b/nixos/modules/virtualisation/azure-image.nix
@@ -12,6 +12,7 @@ in
 {
   imports = [
     ./azure-common.nix
+    ./config-file-option.nix
     ./disk-size-option.nix
     ../image/file-options.nix
     (lib.mkRenamedOptionModuleWith {
@@ -38,15 +39,6 @@ in
       '';
     };
 
-    configFile = mkOption {
-      type = types.path;
-      default = ./azure-config-user.nix;
-      description = ''
-        A path to a configuration file which will be placed at `/etc/nixos/configuration.nix`
-        and be used when switching to a new configuration.
-      '';
-    };
-
     contents = mkOption {
       type = with types; listOf attrs;
       default = [ ];
@@ -89,6 +81,8 @@ in
   };
 
   config = {
+    virtualisation.configFile = lib.mkDefault ./azure-config-user.nix;
+
     image.extension = "vhd";
     system.nixos.tags = [ "azure" ];
     system.build.image = config.system.build.azureImage;
@@ -107,7 +101,7 @@ in
         truncate -s +${cfg.additionalSpace} "$out/${config.image.fileName}"
         ${lib.getExe' pkgs.cloud-utils "growpart"} "$out/${config.image.fileName}" 1
       '';
-      configFile = cfg.configFile;
+      configFile = config.virtualisation.configFile;
 
       bootSize = "${toString cfg.bootSize}M";
       partitionTableType = if (cfg.vmGeneration == "v2") then "efi" else "legacy";
diff --git a/nixos/modules/virtualisation/config-file-option.nix b/nixos/modules/virtualisation/config-file-option.nix
new file mode 100644
index 000000000000..033987f93b2b
--- /dev/null
+++ b/nixos/modules/virtualisation/config-file-option.nix
@@ -0,0 +1,12 @@
+{ lib, ... }:
+
+{
+  options.virtualisation.configFile = lib.mkOption {
+    type = lib.types.path;
+    description = ''
+      A path to a NixOS configuration file which will be placed at
+      `/etc/nixos/configuration.nix` in generated virtual machine images and
+      used when switching to a new configuration.
+    '';
+  };
+}
diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
index 305758756a38..53d577bc04de 100644
--- a/nixos/modules/virtualisation/google-compute-image.nix
+++ b/nixos/modules/virtualisation/google-compute-image.nix
@@ -21,6 +21,7 @@ in
 
   imports = [
     ./google-compute-config.nix
+    ./config-file-option.nix
     ./disk-size-option.nix
     ../image/file-options.nix
     (lib.mkRenamedOptionModuleWith {
@@ -43,9 +44,9 @@ in
       default = null;
       description = ''
         A path to a configuration file which will be placed at `/etc/nixos/configuration.nix`
-        and be used when switching to a new configuration.
-        If set to `null`, a default configuration is used, where the only import is
-        `<nixpkgs/nixos/modules/virtualisation/google-compute-image.nix>`.
+        and be used when switching to a new configuration. Prefer setting
+        `virtualisation.configFile` for image-builder-agnostic configurations.
+        If set to `null`, `virtualisation.configFile` is used.
       '';
     };
 
@@ -106,6 +107,8 @@ in
       fsType = "vfat";
     };
 
+    virtualisation.configFile = lib.mkDefault defaultConfigFile;
+
     system.nixos.tags = [ "google-compute" ];
     image.extension = "raw.tar.gz";
     system.build.image = config.system.build.googleComputeImage;
@@ -131,7 +134,7 @@ in
         popd
       '';
       format = "raw";
-      configFile = if cfg.configFile == null then defaultConfigFile else cfg.configFile;
+      configFile = if cfg.configFile == null then config.virtualisation.configFile else cfg.configFile;
       inherit (cfg) contents;
       partitionTableType = if cfg.efi then "efi" else "legacy";
       inherit (config.virtualisation) diskSize;
