From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] swiftPackages.llvmPackages: work around the Darwin stdenv bootstrap
Date: Tue, 22 Sep 2026 02:26:15 +0000
Message-ID: <565702.patch.ba5337ab12e3@nixpkgs.nixlore.dev>
In-Reply-To: <565702@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702/commits/ba5337ab12e33614aa476db32771f177ecedee33
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin overlays LLVM in the last stage of its stdenv bootstrap. It tries
to do this in a way that works with overrides, but it’s not perfect.

To make sure it uses the correct version of compiler-rt and libclang
with the Clang wrapper in the Swift bootstrap, replace the old versions
from the stdenv with those from the Swift LLVM fork’s package set.

This is ugly, but we can’t use `wrapCCWith` because it would require
duplicating a bunch of the logic of the LLVM derivation. This seems like
a less bad solution to doing that.
---
 .../swift/by-name/ll/llvmPackages/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
index 0bab45a0b06d..488cd90cb21c 100644
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
@@ -10,6 +10,7 @@
   generateSplicesForMkScope,
   libuuid,
   lld,
+  llvmPackages,
   llvmPackages_19, # Needs to match the `llvmVersion` of the fork.
   python3,
   stdenv,
@@ -79,7 +80,8 @@ let
       patchesFn = patches: patches // patchOverrides;
     }).overrideScope
       (
-        final: prev: {
+        final: prev:
+        {
           version = swiftLlvmVersion;
           release_version = llvmVersion;
 
@@ -196,6 +198,21 @@ let
             # The stdenv passed in from the package set arguments is the Clang-based stdenv from `swift-packages.nix`.
             final.callPackage swiftLLDB.override { inherit stdenv; };
         }
+        // lib.optionalAttrs (lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) {
+          # Darwin overlays `systemLibcxxClang` when not cross-compiling, which captures compiler-rt from the bootstrap.
+          # That’s expected and necessary, but it makes replacing the compiler-rt used in the wrapper messy.
+          systemLibcxxClang = prev.systemLibcxxClang.override (old: {
+            extraPackages = [ final.compiler-rt-libc ];
+            extraBuildCommands =
+              let
+                darwinCompilerRt = lib.head old.extraPackages;
+              in
+              lib.replaceStrings
+                [ "${lib.getLib llvmPackages.libclang}" darwinCompilerRt.out.outPath ]
+                [ "${lib.getLib final.libclang}" "${final.compiler-rt-libc}" ]
+                old.extraBuildCommands;
+          });
+        }
       );
 in
 llvmPackages_swift
