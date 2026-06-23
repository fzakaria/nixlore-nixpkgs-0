From: "Darren Worrall" <darren.worrall@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] nixos/cloud-images: add configFile hooks
Date: Tue, 23 Jun 2026 16:13:03 +0000
Message-ID: <534637.patch.318178f335e8@nixpkgs.nixlore.dev>
In-Reply-To: <534637@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637/commits/318178f335e860bbbe94cad676d9350a65c12d85
X-GitHub-Login: DazWorrall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose Azure and Amazon image configFile options so callers can choose the runtime /etc/nixos/configuration.nix installed into generated images. This follows the existing pattern from google-compute-image.nix while preserving current default configurations.

Assisted-by: pi (OpenAI GPT-5.5)
---
 .../maintainers/scripts/ec2/amazon-image.nix  | 35 ++++++++++++-------
 nixos/modules/virtualisation/azure-image.nix  | 13 ++++++-
 2 files changed, 35 insertions(+), 13 deletions(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index e117b1d28d52..31e1fdf3fd0b 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -15,6 +15,18 @@ let
   inherit (lib.options) literalExpression;
   cfg = config.amazonImage;
   amiBootMode = if config.ec2.efi then "uefi" else "legacy-bios";
+  defaultConfigFile = pkgs.writeText "configuration.nix" ''
+    { modulesPath, ... }: {
+      imports = [ "''${modulesPath}/virtualisation/amazon-image.nix" ];
+      ${optionalString config.ec2.efi ''
+        ec2.efi = true;
+      ''}
+      ${optionalString config.ec2.zfs.enable ''
+        ec2.zfs.enable = true;
+        networking.hostId = "${config.networking.hostId}";
+      ''}
+    }
+  '';
 in
 {
   imports = [
@@ -46,6 +58,16 @@ in
   ];
 
   options.amazonImage = {
+    configFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        A path to a configuration file which will be placed at `/etc/nixos/configuration.nix`
+        and be used when switching to a new configuration.
+        If set to `null`, the default Amazon EC2 image configuration is used.
+      '';
+    };
+
     contents = mkOption {
       example = literalExpression ''
         [ { source = pkgs.memtest86 + "/memtest.bin";
@@ -82,18 +104,7 @@ in
 
   config.system.build.amazonImage =
     let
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
-        }
-      '';
+      configFile = if cfg.configFile == null then defaultConfigFile else cfg.configFile;
 
       zfsBuilder = import ../../../lib/make-multi-disk-zfs-image.nix {
         inherit
diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
index c3580274b4a6..cfc984ac5a2e 100644
--- a/nixos/modules/virtualisation/azure-image.nix
+++ b/nixos/modules/virtualisation/azure-image.nix
@@ -8,6 +8,7 @@
 with lib;
 let
   cfg = config.virtualisation.azureImage;
+  defaultConfigFile = ./azure-config-user.nix;
 in
 {
   imports = [
@@ -38,6 +39,16 @@ in
       '';
     };
 
+    configFile = mkOption {
+      type = with types; nullOr path;
+      default = null;
+      description = ''
+        A path to a configuration file which will be placed at `/etc/nixos/configuration.nix`
+        and be used when switching to a new configuration.
+        If set to `null`, the default Azure image configuration is used.
+      '';
+    };
+
     contents = mkOption {
       type = with types; listOf attrs;
       default = [ ];
@@ -98,7 +109,7 @@ in
         truncate -s +${cfg.additionalSpace} "$out/${config.image.fileName}"
         ${lib.getExe' pkgs.cloud-utils "growpart"} "$out/${config.image.fileName}" 1
       '';
-      configFile = ./azure-config-user.nix;
+      configFile = if cfg.configFile == null then defaultConfigFile else cfg.configFile;
 
       bootSize = "${toString cfg.bootSize}M";
       partitionTableType = if (cfg.vmGeneration == "v2") then "efi" else "legacy";
