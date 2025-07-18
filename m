From: "Friedrich Altheide" <friedrich.altheide@w34you.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] move depmod config to separate file
Date: Fri, 18 Jul 2025 05:44:41 +0000
Message-ID: <426290.patch.9c649a40078c@nixpkgs.nixlore.dev>
In-Reply-To: <426290@nixpkgs.nixlore.dev>
References: <426290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426290/commits/9c649a40078ce8db15bc4fbb7b3be57198042cc5
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kmod/aggregator.nix    | 43 ++-------------
 .../linux/kmod/depmod-config-generator.nix    | 53 +++++++++++++++++++
 2 files changed, 56 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/os-specific/linux/kmod/depmod-config-generator.nix

diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
index 6b7ed6d2eca6..267f105c67c0 100644
--- a/pkgs/os-specific/linux/kmod/aggregator.nix
+++ b/pkgs/os-specific/linux/kmod/aggregator.nix
@@ -1,53 +1,16 @@
 {
   stdenvNoCC,
-  lib,
   kmod,
   modules,
   buildEnv,
-  writeTextFile,
+  callPackage,
   kernelVersion,
   name ? "kernel-modules",
   depmodConfig ? null,
 }:
 let
-  getRelativeOverridePath =
-    entry:
-    let
-      # check if the modulePath is inside the aggregator environmnet. If not, throw an error
-      checkModuleExists =
-        x:
-        lib.throwIf
-          (
-            (lib.lists.findFirst (
-              a:
-              lib.path.hasPrefix (/. + builtins.unsafeDiscardStringContext a.outPath) (
-                /. + builtins.unsafeDiscardStringContext x.modulePackage
-              )
-            ) null modules) == null
-          )
-          "The modulePath for your ${x.moduleName} depmod override is not available. Add ${x.modulePackage} to `boot.extraModulePackages`."
-          (checkModuleRelativePathIsInStore x);
-
-      checkModuleRelativePathIsInStore =
-        x:
-        let
-          moduleStorePath = "${x.modulePackage}" + "/lib/modules/${kernelVersion}" + "/${x.modulePath}";
-        in
-        lib.throwIfNot (builtins.pathExists moduleStorePath) "${moduleStorePath} does not exist in store" x;
-    in
-    (checkModuleExists entry).modulePath;
-
-  genDepmodConfOverridesList = builtins.map (
-    x: "override ${x.moduleName} * ${getRelativeOverridePath x}"
-  ) depmodConfig.overrides;
-
-  depmodConfFile = writeTextFile {
-    name = "depmod.conf";
-    text = lib.optionalString (!(builtins.isNull depmodConfig)) (
-      builtins.concatStringsSep "\n" genDepmodConfOverridesList
-    );
-
-    preferLocalBuild = true;
+  depmodConfFile = callPackage ./depmod-config-generator.nix {
+    inherit modules kernelVersion depmodConfig;
   };
 in
 buildEnv {
diff --git a/pkgs/os-specific/linux/kmod/depmod-config-generator.nix b/pkgs/os-specific/linux/kmod/depmod-config-generator.nix
new file mode 100644
index 000000000000..5fe580bce925
--- /dev/null
+++ b/pkgs/os-specific/linux/kmod/depmod-config-generator.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  modules,
+  writeTextFile,
+  kernelVersion,
+  depmodConfig ? null,
+}:
+#####
+# Create a depmod config file.
+# During the creation check if the entries are valid. If not throw an error
+#####
+let
+  getRelativeOverridePath =
+    entry:
+    let
+      # check if the modulePath is inside the aggregator environment (`modules`). If not, throw an error as the depmod reference is not possible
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
+
+      # check if the set modulePath of an entry exists in the aggregator environment (`modules`). If not, throw an error
+      checkModuleRelativePathIsInStore =
+        x:
+        let
+          moduleStorePath = "${x.modulePackage}" + "/lib/modules/${kernelVersion}" + "/${x.modulePath}";
+        in
+        lib.throwIfNot (builtins.pathExists moduleStorePath) "${moduleStorePath} does not exist in store" x;
+    in
+    (checkModuleExists entry).modulePath;
+
+  # create a list of depmod override config lines
+  genDepmodConfOverridesList = builtins.map (
+    x: "override ${x.moduleName} * ${getRelativeOverridePath x}"
+  ) depmodConfig.overrides;
+in
+writeTextFile {
+  name = "depmod.conf";
+  text = lib.optionalString (!(builtins.isNull depmodConfig)) (
+    builtins.concatStringsSep "\n" genDepmodConfOverridesList
+  );
+
+  preferLocalBuild = true;
+}
