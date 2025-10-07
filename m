From: "Fiona Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] kernel: Fix common-flags for clang builds
Date: Tue, 07 Oct 2025 14:07:35 +0000
Message-ID: <449516.patch.a66ecadd7a20@nixpkgs.nixlore.dev>
In-Reply-To: <449516@nixpkgs.nixlore.dev>
References: <449516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449516/commits/a66ecadd7a203e74520a962cc394344f500c108d
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix kernel makeFlags to use clang for HOSTCC when
stdenv.cc.isClang. This previously used gcc which generated a config
beliving CC is gcc and not clang.

Co-authored-by: ma27 <maximilian@mbosch.me>
---
 pkgs/os-specific/linux/kernel/build.nix        |  7 +++++--
 pkgs/os-specific/linux/kernel/common-flags.nix | 11 +++++------
 pkgs/os-specific/linux/kernel/generic.nix      |  7 +++++--
 3 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 018fab153e71..498c0000e8ec 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -87,6 +87,9 @@ lib.makeOverridable (
   }:
 
   let
+    # Get stdenv for hostPlatform from __spliced which also works for llvmPackages.stdenv
+    buildStdenv = stdenv.__spliced.buildBuild or stdenv;
+
     # Provide defaults. Note that we support `null` so that callers don't need to use optionalAttrs,
     # which can lead to unnecessary strictness and infinite recursions.
     modDirVersion_ = if modDirVersion == null then lib.versions.pad 3 version else modDirVersion;
@@ -109,7 +112,7 @@ lib.makeOverridable (
       inherit
         lib
         stdenv
-        buildPackages
+        buildStdenv
         extraMakeFlags
         ;
     };
@@ -247,7 +250,7 @@ lib.makeOverridable (
       "INSTALL_DTBS_PATH=${placeholder "out"}/dtbs"
     ];
 
-    depsBuildBuild = [ buildPackages.stdenv.cc ];
+    depsBuildBuild = [ buildStdenv.cc ];
     nativeBuildInputs = [
       bison
       flex
diff --git a/pkgs/os-specific/linux/kernel/common-flags.nix b/pkgs/os-specific/linux/kernel/common-flags.nix
index 410a112825ee..7b1be6aad329 100644
--- a/pkgs/os-specific/linux/kernel/common-flags.nix
+++ b/pkgs/os-specific/linux/kernel/common-flags.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  buildPackages,
+  buildStdenv,
   extraMakeFlags ? [ ],
 }:
 # Absolute paths for compilers avoid any PATH-clobbering issues.
@@ -18,10 +18,10 @@
   "OBJCOPY=${lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}objcopy"}"
   "OBJDUMP=${lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}objdump"}"
   "READELF=${lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}readelf"}"
-  "HOSTCC=${lib.getExe' buildPackages.stdenv.cc "${buildPackages.stdenv.cc.targetPrefix}cc"}"
-  "HOSTCXX=${lib.getExe' buildPackages.stdenv.cc "${buildPackages.stdenv.cc.targetPrefix}c++"}"
-  "HOSTAR=${lib.getExe' buildPackages.stdenv.cc.bintools "${buildPackages.stdenv.cc.targetPrefix}ar"}"
-  "HOSTLD=${lib.getExe' buildPackages.stdenv.cc.bintools "${buildPackages.stdenv.cc.targetPrefix}ld"}"
+  "HOSTCC=${lib.getExe' buildStdenv.cc "${buildStdenv.cc.targetPrefix}cc"}"
+  "HOSTCXX=${lib.getExe' buildStdenv.cc "${buildStdenv.cc.targetPrefix}c++"}"
+  "HOSTAR=${lib.getExe' buildStdenv.cc.bintools "${buildStdenv.cc.targetPrefix}ar"}"
+  "HOSTLD=${lib.getExe' buildStdenv.cc.bintools "${buildStdenv.cc.targetPrefix}ld"}"
   "ARCH=${stdenv.hostPlatform.linuxArch}"
   "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
 ]
@@ -36,5 +36,4 @@
     "CFLAGS_KERNEL=-I${clangLib}/lib/clang/${majorVer}/include"
   ]
 )
-++ (stdenv.hostPlatform.linux-kernel.makeFlags or [ ])
 ++ extraMakeFlags
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 8407dc81cc9d..8f181955683c 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -98,6 +98,9 @@ let
     # files.
 
     let
+      # Get stdenv for hostPlatform from __spliced which also works for llvmPackages.stdenv
+      buildStdenv = stdenv.__spliced.buildBuild or stdenv;
+
       # Combine the `features' attribute sets of all the kernel patches.
       kernelFeatures = lib.foldr (x: y: (x.features or { }) // y) (
         {
@@ -171,7 +174,7 @@ let
         kernelConfig = kernelConfigFun intermediateNixConfig;
         passAsFile = [ "kernelConfig" ];
 
-        depsBuildBuild = [ buildPackages.stdenv.cc ];
+        depsBuildBuild = [ buildStdenv.cc ];
         nativeBuildInputs = [
           perl
           gmp
@@ -197,7 +200,7 @@ let
           inherit
             lib
             stdenv
-            buildPackages
+            buildStdenv
             extraMakeFlags
             ;
         };
