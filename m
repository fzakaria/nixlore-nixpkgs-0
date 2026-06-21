From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildLinux: Forward buildDTBs and target arguments
Date: Sun, 21 Jun 2026 15:37:18 +0000
Message-ID: <533947.patch.226f8c7618c5@nixpkgs.nixlore.dev>
In-Reply-To: <533947@nixpkgs.nixlore.dev>
References: <533947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533947/commits/226f8c7618c5d3f7f00cb21af3ad29a50ee1ec29
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #533937
---
 pkgs/os-specific/linux/kernel/build.nix   |  2 -
 pkgs/os-specific/linux/kernel/generic.nix | 49 ++++++++++++++---------
 2 files changed, 30 insertions(+), 21 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 8d727aa521fb..ad2523797aa8 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -152,8 +152,6 @@ lib.makeOverridable (
     isModular = config.isYes "MODULES";
     withRust = config.isYes "RUST";
 
-    inherit buildDTBs target;
-
     # Dependencies that are required to build kernel modules
     moduleBuildDependencies = [
       pahole
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 30c356823ddc..284f3f1e1820 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -79,6 +79,9 @@ lib.makeOverridable (
     extraMeta ? { },
     extraPassthru ? { },
 
+    target ? null,
+    buildDTBs ? null,
+
     isLTS ? false,
     isZen ? false,
 
@@ -284,26 +287,34 @@ lib.makeOverridable (
       };
     }; # end of configfile derivation
 
-    kernel = (callPackage ./build.nix { inherit lib stdenv buildPackages; }) {
-      inherit
-        pname
-        version
-        src
-        kernelPatches
-        randstructSeed
-        extraMakeFlags
-        extraMeta
-        configfile
-        modDirVersion
-        ;
-      pos = builtins.unsafeGetAttrPos "version" args;
+    kernel = (callPackage ./build.nix { inherit lib stdenv buildPackages; }) (
+      {
+        inherit
+          pname
+          version
+          src
+          kernelPatches
+          randstructSeed
+          extraMakeFlags
+          extraMeta
+          configfile
+          modDirVersion
+          ;
+        pos = builtins.unsafeGetAttrPos "version" args;
 
-      config = {
-        CONFIG_MODULES = "y";
-        CONFIG_FW_LOADER = "y";
-        CONFIG_RUST = if withRust then "y" else "n";
-      };
-    };
+        config = {
+          CONFIG_MODULES = "y";
+          CONFIG_FW_LOADER = "y";
+          CONFIG_RUST = if withRust then "y" else "n";
+        };
+      }
+      // lib.optionalAttrs (target != null) {
+        inherit target;
+      }
+      // lib.optionalAttrs (buildDTBs != null) {
+        inherit buildDTBs;
+      }
+    );
 
   in
   kernel.overrideAttrs (
