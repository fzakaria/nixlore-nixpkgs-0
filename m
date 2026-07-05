From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/image/repart: add option for passing env
Date: Sun, 05 Jul 2026 20:17:37 +0000
Message-ID: <538774.patch.4c8e1014884c@nixpkgs.nixlore.dev>
In-Reply-To: <538774@nixpkgs.nixlore.dev>
References: <538774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538774/commits/4c8e1014884c5481e3d48af6826c371af6ad2f80
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows users to set a new option, `image.repart.env`. This option
lets users override the `env` attribute of the derivation that is built
by the repart module, meaning you can pre/post process the image using
only the module system and do not have to create a new derivation, or
use overrideAttrs.
---
 nixos/modules/image/repart-image.nix |  6 ++----
 nixos/modules/image/repart.nix       | 10 +++++++++-
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
index 9b4447b18816..c59d379ed569 100644
--- a/nixos/modules/image/repart-image.nix
+++ b/nixos/modules/image/repart-image.nix
@@ -39,7 +39,7 @@
   definitionsDirectory,
   imageSize ? "auto",
   sectorSize,
-  mkfsEnv ? { },
+  env ? { },
   createEmpty ? true,
 }:
 
@@ -159,9 +159,7 @@ stdenvNoCC.mkDerivation (
     ]
     ++ fileSystemTools;
 
-    env = mkfsEnv;
-
-    inherit finalPartitions definitionsDirectory;
+    inherit env finalPartitions definitionsDirectory;
 
     partitionsJSON = builtins.toJSON finalAttrs.finalPartitions;
 
diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
index cfa90fd5f512..db6cac94b9a6 100644
--- a/nixos/modules/image/repart.nix
+++ b/nixos/modules/image/repart.nix
@@ -311,6 +311,13 @@ in
       '';
     };
 
+    env = lib.mkOption {
+      type = lib.types.attrs;
+      default = { };
+      description = ''
+        env attribute to pass to the repart-image.nix builder
+      '';
+    };
   };
 
   config = {
@@ -380,6 +387,7 @@ in
             mkfsEnv = mkfsOptionsToEnv cfg.mkfsOptions;
             val = pkgs.callPackage ./repart-image.nix {
               systemd = cfg.package;
+              env = lib.recursiveUpdate cfg.env mkfsEnv;
               inherit (config.image) baseName;
               inherit (cfg)
                 name
@@ -391,7 +399,7 @@ in
                 sectorSize
                 finalPartitions
                 ;
-              inherit fileSystems definitionsDirectory mkfsEnv;
+              inherit fileSystems definitionsDirectory;
             };
           in
           lib.asserts.checkAssertWarn cfg.assertions cfg.warnings val;
