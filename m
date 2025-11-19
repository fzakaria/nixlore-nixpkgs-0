From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] HACK, don't merge: vendor system.build.image for repart image post-processsing
Date: Wed, 19 Nov 2025 09:23:05 +0000
Message-ID: <463135.patch.54ceabaa5a76@nixpkgs.nixlore.dev>
In-Reply-To: <463135@nixpkgs.nixlore.dev>
References: <463135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463135/commits/54ceabaa5a76432a41a511ccd749936d72fd72ae
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...as GCE complained about my .raw image but booted it if called
disk.raw inside a tar.gz
---
 .../virtualisation/google-compute-image.nix   | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
index ce87b439e7e6..3f273246286d 100644
--- a/nixos/modules/virtualisation/google-compute-image.nix
+++ b/nixos/modules/virtualisation/google-compute-image.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 
@@ -181,6 +182,56 @@ in
 
       boot.loader.systemd-boot.enable = true;
       system.build.googleComputeImage = config.system.build.image;
+
+      # TODO: This hack just vendors this system.build.image from image/repart.nix
+      # for the moment, as the latter does not give us a nice way to call overrideAttrs
+      # on system.build.image.
+      system.build.image = lib.mkForce (
+        let
+          cfg = config.image.repart;
+          mkfsOptionsToEnv =
+            opts:
+            lib.mapAttrs' (fsType: options: {
+              name = "SYSTEMD_REPART_MKFS_OPTIONS_${lib.toUpper fsType}";
+              value = builtins.concatStringsSep " " options;
+            }) opts;
+
+          fileSystems = lib.filter (f: f != null) (
+            lib.mapAttrsToList (_n: v: v.repartConfig.Format or null) cfg.partitions
+          );
+
+          format = pkgs.formats.ini { listsAsDuplicateKeys = true; };
+
+          definitionsDirectory = utils.systemdUtils.lib.definitions "repart.d" format (
+            lib.mapAttrs (_n: v: { Partition = v.repartConfig; }) cfg.finalPartitions
+          );
+
+          mkfsEnv = mkfsOptionsToEnv cfg.mkfsOptions;
+          val = pkgs.callPackage ../image/repart-image.nix {
+            systemd = cfg.package;
+            inherit (config.image) baseName;
+            inherit (cfg)
+              name
+              version
+              compression
+              split
+              seed
+              sectorSize
+              finalPartitions
+              ;
+            inherit fileSystems definitionsDirectory mkfsEnv;
+          };
+        in
+        lib.asserts.checkAssertWarn cfg.assertions cfg.warnings (
+          val.overrideAttrs (old: {
+            postInstall = ''
+              mv $out/${old.name}.raw disk.raw
+              tar -Sczf $out/${old.name}.tar.gz disk.raw
+            '';
+          })
+        )
+      );
+
       image = {
         repart = {
           # OVMF does not work with the default repart sector size of 4096
