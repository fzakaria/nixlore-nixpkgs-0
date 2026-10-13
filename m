From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/54] swiftPackages: add `createToolchainStubsHook`
Date: Tue, 13 Oct 2026 03:49:59 +0000
Message-ID: <573476.patch.fa1c0525d429@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/fa1c0525d429f1116b05c06e511b9406bd24e93d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Swift 6.4 update will create stubs and symlinks in the expected
locations for dynamic libraries to make supporting Swift Build easier.
Since this process is the same for each toolchain package, it can go in
a hook. On Darwin, it creates text-based stubs. On Linux, it just
symlinks because there’s no real equivalent.
---
 pkgs/top-level/swift-packages.nix | 51 ++++++++++++++++++++++++++++++-
 1 file changed, 50 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index 5bfebf059d07..6b1571fa1919 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -61,8 +61,10 @@ in
   generateSplicesForMkScope,
   llvmPackages,
   makeScopeWithSplicing',
+  makeSetupHook,
   stdenvNoCC,
   swiftPackages,
+  writeShellScript,
   otherSplices ? generateSplicesForMkScope "swiftPackages",
 }:
 
@@ -117,6 +119,47 @@ makeScopeWithSplicing' {
         '';
       };
 
+      llvm_readtapi = stdenvNoCC.mkDerivation {
+        pname = "llvm-readtapi";
+        version = lib.getVersion llvmPackages.llvm;
+
+        buildCommand = ''
+          mkdir -p "$out/bin"
+          ln -s ${lib.getExe' llvmPackages.llvm "llvm-readtapi"} "$out/bin/llvm-readtapi"
+        '';
+      };
+
+      createToolchainStubsHook =
+        makeSetupHook
+          {
+            name = "create-toolchain-stubs-hook";
+            substitutions = {
+              swiftPlatform = stdenvNoCC.hostPlatform.swift.platform;
+            };
+          }
+          (
+            # The Swift toolchain expects shared libraries to be found in `lib/swift/<platform>`, but we want them in
+            # just `lib`. Trying to patch them out is difficult, so we create text-based stubs on Darwin and use linker
+            # scripts on Linux to forward to the real sharded libraries.
+            writeShellScript "create-toolchain-stubs-hook" ''
+              function createToolchainStubsHook() {
+                local dylib
+                for dylib in "''${!outputLib}/lib"/*; do
+                  if isMachO "$dylib"; then
+                    echo "generating text-based stubs for $dylib"
+                    ${lib.getExe' llvm_readtapi "llvm-readtapi"} --filetype=tbd-v4 \
+                      "$dylib" -o "''${!outputDev}/lib/swift/@swiftPlatform@/$(basename "$dylib" .dylib).tbd"
+                  elif isELF "$dylib"; then
+                    echo "symlinking $dylib into the standard location"
+                    ln -s "$dylib" "''${!outputDev}/lib/swift/@swiftPlatform@/$(basename "$dylib")"
+                  fi
+                done
+              }
+
+              postInstallHooks+=(createToolchainStubsHook)
+            ''
+          );
+
       /**
         Provides a list of patches for the specified major.minor version.
 
@@ -174,7 +217,13 @@ makeScopeWithSplicing' {
 
       buildSwiftPackages = bootstrapStage1SwiftPackages;
 
-      inherit llvm_libtool patchesForVersion swift_sources;
+      inherit
+        llvm_libtool
+        patchesForVersion
+        swift_sources
+        # Hooks to make it easier to deal with Swift packaging
+        createToolchainStubsHook
+        ;
 
       llvmPackages_upstream = llvmPackages;
 
