From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] iosSdkPkgs: make useiOSPrebuilt work against host Xcode
Date: Tue, 21 Apr 2026 14:27:36 +0000
Message-ID: <512100.patch.fb964eb4a361@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/fb964eb4a361d409a4edb341ff3718c46a880586
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolve xcode via targetPackages xcodeVer, fix splices, bake the
deployment target into the clang triple, force wrapped ld via -fuse-ld.
---
 lib/systems/examples.nix                      |  2 -
 .../darwin/by-name/io/iosSdkPkgs/package.nix  | 62 +++++++++++++------
 .../by-name/io/iosSdkPkgs/setup-hook.sh       | 14 +++++
 3 files changed, 56 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/setup-hook.sh

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 45df616fe9d4..64eaead5a991 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -295,14 +295,12 @@ rec {
     config = "arm64-apple-ios";
     darwinSdkVersion = "14.3";
     darwinMinVersion = "14";
-    xcodeVer = "12.3";
     # useiOSPrebuilt = true;
   };
 
   iphone64-simulator = {
     config = "aarch64-apple-ios-simulator";
     darwinSdkVersion = "14.3";
-    xcodeVer = "12.3";
     # useiOSPrebuilt = true;
   };
 
diff --git a/pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/package.nix b/pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/package.nix
index 4e675d91d22f..a46654ae5bcf 100644
--- a/pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/package.nix
+++ b/pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/package.nix
@@ -2,55 +2,80 @@
   lib,
   binutils-unwrapped,
   clang-unwrapped,
-  iosSdkPkgs,
   runCommand,
   stdenv,
   wrapBintoolsWith,
   wrapCCWith,
-  xcode,
 
   buildPackages,
-  targetPackages,
-
-  buildIosSdk ? buildPackages.darwin.iosSdkPkgs.sdk,
-  targetIosSdkPkgs ? targetPackages.darwin.iosSdkPkgs or iosSdkPkgs,
 }:
 
 let
-
-  minSdkVersion = stdenv.targetPlatform.minSdkVersion or "9.0";
-
+  xcode = buildPackages.darwin.xcode;
 in
-
 rec {
   sdk = rec {
     name = "ios-sdk";
     type = "derivation";
+    # iPhoneOS.sdk path is portable across minor Xcode version bumps.
     outPath =
-      xcode
-      + "/Contents/Developer/Platforms/${platform}.platform/Developer/SDKs/${platform}${version}.sdk";
+      xcode + "/Contents/Developer/Platforms/${platform}.platform/Developer/SDKs/${platform}.sdk";
 
     platform = stdenv.targetPlatform.xcodePlatform or "";
-    version = stdenv.targetPlatform.sdkVer or "";
+    version = stdenv.targetPlatform.darwinSdkVersion or stdenv.targetPlatform.sdkVer or "";
   };
 
   binutils = wrapBintoolsWith {
-    libc = targetIosSdkPkgs.libraries;
+    libc = libraries;
     bintools = binutils-unwrapped;
   };
 
   clang =
+    let
+      # set deployment version into clang triple to avoid clang default.
+      isSimulator = stdenv.targetPlatform.isiOSSimulator or false;
+      baseTriple =
+        if isSimulator then
+          lib.removeSuffix "-simulator" stdenv.targetPlatform.config
+        else
+          stdenv.targetPlatform.config;
+      clangTarget =
+        baseTriple
+        + (stdenv.targetPlatform.darwinMinVersion or "")
+        + (lib.optionalString isSimulator "-simulator");
+
+      # make SDKs subtrees into derivations for cc-wrapper
+      sdkSystem = runCommand "ios-sdk-system" { } ''
+        ln -s ${sdk}/System $out
+      '';
+
+      # Export SDKROOT / DEVELOPER_DIR for `xcrun --show-sdk-path` inside sandbox (see cc-rs)
+      sdkHook = runCommand "ios-sdk-hook" { } ''
+        mkdir -p $out/nix-support
+        substitute ${./setup-hook.sh} $out/nix-support/setup-hook \
+          --subst-var-by sdk "${sdk}" \
+          --subst-var-by developerDir "${xcode}/Contents/Developer"
+      '';
+    in
     (wrapCCWith {
       cc = clang-unwrapped;
       bintools = binutils;
-      libc = targetIosSdkPkgs.libraries;
-      extraPackages = [ "${sdk}/System" ];
+      libc = libraries;
+      extraPackages = [
+        sdkSystem
+        sdkHook
+      ];
       extraBuildCommands = ''
         tr '\n' ' ' < $out/nix-support/cc-cflags > cc-cflags.tmp
         mv cc-cflags.tmp $out/nix-support/cc-cflags
-        echo "-target ${stdenv.targetPlatform.config}" >> $out/nix-support/cc-cflags
+        echo "-target ${clangTarget}" >> $out/nix-support/cc-cflags
+        echo "-isysroot ${sdk}" >> $out/nix-support/cc-cflags
         echo "-isystem ${sdk}/usr/include${lib.optionalString (lib.versionAtLeast "10" sdk.version) " -isystem ${sdk}/usr/include/c++/4.2.1/ -stdlib=libstdc++"}" >> $out/nix-support/cc-cflags
         ${lib.optionalString (lib.versionAtLeast sdk.version "14") "echo -isystem ${xcode}/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/include/c++/v1 >> $out/nix-support/cc-cflags"}
+        # hangs without a full-path -fuse-ld
+        echo "-fuse-ld=${binutils}/bin/${stdenv.targetPlatform.config}-ld" >> $out/nix-support/cc-cflags
+        echo "-Wno-unused-command-line-argument" >> $out/nix-support/cc-cflags
+        echo "-L${sdk}/usr/lib" >> $out/nix-support/cc-cflags
       '';
     })
     // {
@@ -58,9 +83,6 @@ rec {
     };
 
   libraries =
-    let
-      sdk = buildIosSdk;
-    in
     runCommand "libSystem-prebuilt"
       {
         passthru = {
diff --git a/pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/setup-hook.sh b/pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/setup-hook.sh
new file mode 100644
index 000000000000..c9d47b4d79b3
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/setup-hook.sh
@@ -0,0 +1,14 @@
+# Export SDKROOT / DEVELOPER_DIR for tools that probe `xcrun
+# --show-sdk-path` — xcrun isn't on PATH in the sandbox.
+local role_post
+getHostRole
+
+local developerDirVar=DEVELOPER_DIR${role_post}
+local sdkRootVar=SDKROOT${role_post}
+
+if [ -z "${!sdkRootVar-}" ]; then
+    export "$developerDirVar"='@developerDir@'
+    export "$sdkRootVar"='@sdk@'
+fi
+
+unset -v role_post developerDirVar sdkRootVar
