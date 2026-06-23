From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] nixos/virtualisation: use virtualisation.configFile in remaining builders
Date: Tue, 23 Jun 2026 16:13:10 +0000
Message-ID: <534637.patch.4f8728625e27@nixpkgs.nixlore.dev>
In-Reply-To: <534637@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637/commits/4f8728625e27841119bb7c242e692158b34c1824
X-GitHub-Login: DazWorrall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/openstack/openstack-image.nix     | 15 ++++++++++-----
 .../virtualisation/digital-ocean-image.nix    | 19 +++++++++++--------
 nixos/modules/virtualisation/linode-image.nix | 15 ++++++++++-----
 nixos/modules/virtualisation/oci-image.nix    |  5 ++++-
 4 files changed, 35 insertions(+), 19 deletions(-)

diff --git a/nixos/maintainers/scripts/openstack/openstack-image.nix b/nixos/maintainers/scripts/openstack/openstack-image.nix
index 66837396bb90..931bc94c5b0c 100644
--- a/nixos/maintainers/scripts/openstack/openstack-image.nix
+++ b/nixos/maintainers/scripts/openstack/openstack-image.nix
@@ -13,12 +13,21 @@ in
 {
   imports = [
     ../../../modules/virtualisation/openstack-config.nix
+    ../../../modules/image/config-file-option.nix
     ../../../modules/image/file-options.nix
   ]
   ++ (lib.optional copyChannel ../../../modules/installer/cd-dvd/channel.nix);
 
   documentation.enable = copyChannel;
 
+  virtualisation.configFile = lib.mkDefault (
+    pkgs.writeText "configuration.nix" ''
+      {
+        imports = [ <nixpkgs/nixos/modules/virtualisation/openstack-config.nix> ];
+      }
+    ''
+  );
+
   image.extension = format;
   system.nixos.tags = [ "openstack" ];
   system.build.image = config.system.build.openstackImage;
@@ -32,11 +41,7 @@ in
     inherit (config.image) baseName;
     additionalSpace = "1024M";
     pkgs = import ../../../.. { inherit (pkgs.stdenv.hostPlatform) system; }; # ensure we use the regular qemu-kvm package
-    configFile = pkgs.writeText "configuration.nix" ''
-      {
-        imports = [ <nixpkgs/nixos/modules/virtualisation/openstack-config.nix> ];
-      }
-    '';
+    inherit (config.virtualisation) configFile;
   };
 
 }
diff --git a/nixos/modules/virtualisation/digital-ocean-image.nix b/nixos/modules/virtualisation/digital-ocean-image.nix
index 3d9fe52bb0db..c2b4b77f3c70 100644
--- a/nixos/modules/virtualisation/digital-ocean-image.nix
+++ b/nixos/modules/virtualisation/digital-ocean-image.nix
@@ -13,6 +13,7 @@ in
 
   imports = [
     ./digital-ocean-config.nix
+    ../image/config-file-option.nix
     ./disk-size-option.nix
     ../image/file-options.nix
     (lib.mkRenamedOptionModuleWith {
@@ -36,9 +37,10 @@ in
       description = ''
         A path to a configuration file which will be placed at
         `/etc/nixos/configuration.nix` and be used when switching
-        to a new configuration. If set to `null`, a default
-        configuration is used that imports
-        `(modulesPath + "/virtualisation/digital-ocean-config.nix")`.
+        to a new configuration. Prefer setting
+        `virtualisation.configFile` for image-builder-agnostic
+        configurations. If set to `null`, `virtualisation.configFile`
+        is used.
       '';
     };
 
@@ -73,6 +75,11 @@ in
           .${cfg.compressionMethod}
         )
       ];
+      virtualisation.configFile = mkMerge [
+        (mkDefault config.virtualisation.digitalOcean.defaultConfigFile)
+        (mkIf (cfg.configFile != null) cfg.configFile)
+      ];
+
       system.nixos.tags = [ "digital-ocean" ];
       system.build.image = config.system.build.digitalOceanImage;
       system.build.digitalOceanImage = import ../../lib/make-disk-image.nix {
@@ -97,11 +104,7 @@ in
           ''
             ${compress} $diskImage
           '';
-        configFile =
-          if cfg.configFile == null then
-            config.virtualisation.digitalOcean.defaultConfigFile
-          else
-            cfg.configFile;
+        inherit (config.virtualisation) configFile;
       };
 
     };
diff --git a/nixos/modules/virtualisation/linode-image.nix b/nixos/modules/virtualisation/linode-image.nix
index 80aefbf54a36..2e85dd7023f7 100644
--- a/nixos/modules/virtualisation/linode-image.nix
+++ b/nixos/modules/virtualisation/linode-image.nix
@@ -19,6 +19,7 @@ in
 {
   imports = [
     ./linode-config.nix
+    ../image/config-file-option.nix
     ./disk-size-option.nix
     ../image/file-options.nix
     (lib.mkRenamedOptionModuleWith {
@@ -42,9 +43,9 @@ in
       default = null;
       description = ''
         A path to a configuration file which will be placed at `/etc/nixos/configuration.nix`
-        and be used when switching to a new configuration.
-        If set to `null`, a default configuration is used, where the only import is
-        `<nixpkgs/nixos/modules/virtualisation/linode-image.nix>`
+        and be used when switching to a new configuration. Prefer setting
+        `virtualisation.configFile` for image-builder-agnostic configurations.
+        If set to `null`, `virtualisation.configFile` is used.
       '';
     };
 
@@ -58,6 +59,11 @@ in
   };
 
   config = {
+    virtualisation.configFile = mkMerge [
+      (mkDefault defaultConfigFile)
+      (mkIf (cfg.configFile != null) cfg.configFile)
+    ];
+
     system.nixos.tags = [ "linode" ];
     image.extension = "img.gz";
     system.build.image = config.system.build.linodeImage;
@@ -73,8 +79,7 @@ in
       '';
       format = "raw";
       partitionTableType = "none";
-      configFile = if cfg.configFile == null then defaultConfigFile else cfg.configFile;
-      inherit (config.virtualisation) diskSize;
+      inherit (config.virtualisation) configFile diskSize;
       inherit config lib pkgs;
     };
   };
diff --git a/nixos/modules/virtualisation/oci-image.nix b/nixos/modules/virtualisation/oci-image.nix
index 1856b16f3d17..df5bc1bd65d7 100644
--- a/nixos/modules/virtualisation/oci-image.nix
+++ b/nixos/modules/virtualisation/oci-image.nix
@@ -11,10 +11,13 @@ in
 {
   imports = [
     ./oci-common.nix
+    ../image/config-file-option.nix
     ../image/file-options.nix
   ];
 
   config = {
+    virtualisation.configFile = lib.mkDefault ./oci-config-user.nix;
+
     # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
     # to avoid breaking existing configs using that.
     virtualisation.diskSize = lib.mkOverride 1490 (8 * 1024);
@@ -28,7 +31,7 @@ in
       inherit (config.virtualisation) diskSize;
       name = "oci-image";
       baseName = config.image.baseName;
-      configFile = ./oci-config-user.nix;
+      inherit (config.virtualisation) configFile;
       format = "qcow2";
       partitionTableType = if cfg.efi then "efi" else "legacy";
     };
