From: "Darren Worrall" <darren.worrall@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] nixos/cloud-images: Dont allow configFile's to be null
Date: Tue, 23 Jun 2026 16:13:04 +0000
Message-ID: <534637.patch.fe10d5fe81ed@nixpkgs.nixlore.dev>
In-Reply-To: <534637@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637/commits/fe10d5fe81edc473d6686793583ab1173b25f7c8
X-GitHub-Login: DazWorrall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/ec2/amazon-image.nix | 7 +++----
 nixos/modules/virtualisation/azure-image.nix   | 8 +++-----
 2 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 31e1fdf3fd0b..6740e9dbd40e 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -59,12 +59,11 @@ in
 
   options.amazonImage = {
     configFile = mkOption {
-      type = types.nullOr types.path;
-      default = null;
+      type = types.path;
+      default = defaultConfigFile;
       description = ''
         A path to a configuration file which will be placed at `/etc/nixos/configuration.nix`
         and be used when switching to a new configuration.
-        If set to `null`, the default Amazon EC2 image configuration is used.
       '';
     };
 
@@ -104,7 +103,7 @@ in
 
   config.system.build.amazonImage =
     let
-      configFile = if cfg.configFile == null then defaultConfigFile else cfg.configFile;
+      configFile = cfg.configFile;
 
       zfsBuilder = import ../../../lib/make-multi-disk-zfs-image.nix {
         inherit
diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
index cfc984ac5a2e..234f2ae16ab6 100644
--- a/nixos/modules/virtualisation/azure-image.nix
+++ b/nixos/modules/virtualisation/azure-image.nix
@@ -8,7 +8,6 @@
 with lib;
 let
   cfg = config.virtualisation.azureImage;
-  defaultConfigFile = ./azure-config-user.nix;
 in
 {
   imports = [
@@ -40,12 +39,11 @@ in
     };
 
     configFile = mkOption {
-      type = with types; nullOr path;
-      default = null;
+      type = types.path;
+      default = ./azure-config-user.nix;
       description = ''
         A path to a configuration file which will be placed at `/etc/nixos/configuration.nix`
         and be used when switching to a new configuration.
-        If set to `null`, the default Azure image configuration is used.
       '';
     };
 
@@ -109,7 +107,7 @@ in
         truncate -s +${cfg.additionalSpace} "$out/${config.image.fileName}"
         ${lib.getExe' pkgs.cloud-utils "growpart"} "$out/${config.image.fileName}" 1
       '';
-      configFile = if cfg.configFile == null then defaultConfigFile else cfg.configFile;
+      configFile = cfg.configFile;
 
       bootSize = "${toString cfg.bootSize}M";
       partitionTableType = if (cfg.vmGeneration == "v2") then "efi" else "legacy";
