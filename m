From: "Friedrich Altheide" <friedrich.altheide@w34you.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] depmod: add override option
Date: Fri, 18 Jul 2025 05:44:40 +0000
Message-ID: <426290.patch.faad99d91c9d@nixpkgs.nixlore.dev>
In-Reply-To: <426290@nixpkgs.nixlore.dev>
References: <426290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426290/commits/faad99d91c9d48a451cc2284feff4a8a4945e367
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-multi-disk-zfs-image.nix    | 11 ++---
 nixos/lib/make-single-disk-zfs-image.nix   | 11 ++---
 nixos/modules/system/boot/kernel.nix       | 44 +++++++++++++++++++-
 pkgs/os-specific/linux/kmod/aggregator.nix | 48 +++++++++++++++++++++-
 pkgs/top-level/all-packages.nix            |  4 +-
 5 files changed, 100 insertions(+), 18 deletions(-)

diff --git a/nixos/lib/make-multi-disk-zfs-image.nix b/nixos/lib/make-multi-disk-zfs-image.nix
index cbb2fdf7b6c5..8c5b93014a50 100644
--- a/nixos/lib/make-multi-disk-zfs-image.nix
+++ b/nixos/lib/make-multi-disk-zfs-image.nix
@@ -122,13 +122,10 @@ let
     rootPaths = [ config.system.build.toplevel ] ++ (lib.optional includeChannel channelSources);
   };
 
-  modulesTree = pkgs.aggregateModules (
-    with config.boot;
-    [
-      kernelPackages.kernel
-      kernelPackages.${pkgs.zfs.kernelModuleAttribute}
-    ]
-  );
+  modulesTree = pkgs.aggregateModules (with config.boot; [
+    kernelPackages.kernel
+    kernelPackages.${pkgs.zfs.kernelModuleAttribute}
+  ]) config.boot.kernelPackages.kernel.version null;
 
   tools = lib.makeBinPath (
     with pkgs;
diff --git a/nixos/lib/make-single-disk-zfs-image.nix b/nixos/lib/make-single-disk-zfs-image.nix
index 74cbaaa7edfe..d7c8c718a4bf 100644
--- a/nixos/lib/make-single-disk-zfs-image.nix
+++ b/nixos/lib/make-single-disk-zfs-image.nix
@@ -110,13 +110,10 @@ let
     rootPaths = [ config.system.build.toplevel ] ++ (lib.optional includeChannel channelSources);
   };
 
-  modulesTree = pkgs.aggregateModules (
-    with config.boot;
-    [
-      kernelPackages.kernel
-      kernelPackages.${pkgs.zfs.kernelModuleAttribute}
-    ]
-  );
+  modulesTree = pkgs.aggregateModules (with config.boot; [
+    kernelPackages.kernel
+    kernelPackages.${pkgs.zfs.kernelModuleAttribute}
+  ]) config.boot.kernelPackages.kernel.version null;
 
   tools = lib.makeBinPath (
     with pkgs;
diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 9a3138ff37eb..25559fd1a7c1 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -282,6 +282,45 @@ in
       '';
     };
 
+    boot.depmod.overrides =
+      let
+        overrides = types.submodule {
+          options = {
+            moduleName = mkOption {
+              type = types.strMatching "[A-Za-z0-9_-]+";
+              example = "vboxguest";
+              description = ''
+                Name of the kernel module that should be overriden
+              '';
+            };
+
+            modulePackage = mkOption {
+              type = types.package;
+              example = lib.literalExpression "\${config.boot.kernelPackages.virtualboxGuestAdditions.kernelModules}";
+              description = ''
+                Package containing the desired kernel module.
+                Note, the package has to be added to `boot.extraModulePackages` as well.
+              '';
+            };
+
+            modulePath = mkOption {
+              type = types.str;
+              example = lib.literalExpression "misc";
+              description = ''
+                Relative path to the desired folder containing the target module. The Path is relative to `<modulePackage>/lib/modules/<kernelVersion>/`.
+              '';
+            };
+          };
+        };
+      in
+      mkOption {
+        type = types.listOf overrides;
+        default = [ ];
+        description = ''
+          List of kernel modules that should be overridden.
+        '';
+      };
+
     system.modulesTree = mkOption {
       type = types.listOf types.path;
       internal = true;
@@ -296,7 +335,10 @@ in
         let
           kernel-name = config.boot.kernelPackages.kernel.name or "kernel";
         in
-        modules: (pkgs.aggregateModules modules).override { name = kernel-name + "-modules"; };
+        modules:
+        (pkgs.aggregateModules modules config.boot.kernelPackages.kernel.version config.boot.depmod)
+        .override
+          { name = kernel-name + "-modules"; };
     };
 
     system.requiredKernelConfig = mkOption {
diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
index 153eda3a7eef..6b7ed6d2eca6 100644
--- a/pkgs/os-specific/linux/kmod/aggregator.nix
+++ b/pkgs/os-specific/linux/kmod/aggregator.nix
@@ -1,11 +1,55 @@
 {
   stdenvNoCC,
+  lib,
   kmod,
   modules,
   buildEnv,
+  writeTextFile,
+  kernelVersion,
   name ? "kernel-modules",
+  depmodConfig ? null,
 }:
+let
+  getRelativeOverridePath =
+    entry:
+    let
+      # check if the modulePath is inside the aggregator environmnet. If not, throw an error
+      checkModuleExists =
+        x:
+        lib.throwIf
+          (
+            (lib.lists.findFirst (
+              a:
+              lib.path.hasPrefix (/. + builtins.unsafeDiscardStringContext a.outPath) (
+                /. + builtins.unsafeDiscardStringContext x.modulePackage
+              )
+            ) null modules) == null
+          )
+          "The modulePath for your ${x.moduleName} depmod override is not available. Add ${x.modulePackage} to `boot.extraModulePackages`."
+          (checkModuleRelativePathIsInStore x);
 
+      checkModuleRelativePathIsInStore =
+        x:
+        let
+          moduleStorePath = "${x.modulePackage}" + "/lib/modules/${kernelVersion}" + "/${x.modulePath}";
+        in
+        lib.throwIfNot (builtins.pathExists moduleStorePath) "${moduleStorePath} does not exist in store" x;
+    in
+    (checkModuleExists entry).modulePath;
+
+  genDepmodConfOverridesList = builtins.map (
+    x: "override ${x.moduleName} * ${getRelativeOverridePath x}"
+  ) depmodConfig.overrides;
+
+  depmodConfFile = writeTextFile {
+    name = "depmod.conf";
+    text = lib.optionalString (!(builtins.isNull depmodConfig)) (
+      builtins.concatStringsSep "\n" genDepmodConfOverridesList
+    );
+
+    preferLocalBuild = true;
+  };
+in
 buildEnv {
   inherit name;
 
@@ -30,11 +74,13 @@ buildEnv {
 
     shopt -s extglob
 
+    cp ${depmodConfFile} $out/lib/modules/$kernelVersion/depmod.conf
+
     # Regenerate the depmod map files.  Be sure to pass an explicit
     # kernel version number, otherwise depmod will use `uname -r'.
     if test -w $out/lib/modules/$kernelVersion; then
         rm -f $out/lib/modules/$kernelVersion/modules.!(builtin*|order*)
-        ${kmod}/bin/depmod -b $out -C $out/etc/depmod.d -a $kernelVersion
+        ${kmod}/bin/depmod --config ${depmodConfFile} -b $out -a $kernelVersion
     fi
   '';
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8773f0c6547c..59be45413d76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10644,10 +10644,10 @@ with pkgs;
       };
 
   aggregateModules =
-    modules:
+    modules: kernelVersion: depmodConfig:
     callPackage ../os-specific/linux/kmod/aggregator.nix {
       inherit (buildPackages) kmod;
-      inherit modules;
+      inherit modules kernelVersion depmodConfig;
     };
 
   nushell = callPackage ../shells/nushell { };
