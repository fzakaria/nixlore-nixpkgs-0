From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/82] swiftPackages.swift: add SourceKit-LSP to the toolchain
Date: Wed, 14 Oct 2026 12:58:10 +0000
Message-ID: <574002.patch.b38407baee18@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/b38407baee18a1239440c27a68491d34eae87266
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/so/sourcekit-lsp/package.nix      |  1 +
 .../swift/by-name/sw/swift-asn1/package.nix   |  1 +
 .../swift/by-name/sw/swift-build/package.nix  |  1 +
 .../by-name/sw/swift-certificates/package.nix |  1 +
 .../swift/by-name/sw/swift-crypto/package.nix |  1 +
 .../swift/by-name/sw/swift-syntax/package.nix |  1 +
 .../swift/by-name/sw/swift-system/package.nix |  1 +
 .../by-name/sw/swift-testing/package.nix      |  1 +
 .../sw/swift-tools-protocols/package.nix      |  1 +
 .../swift/by-name/sw/swift/package.nix        | 10 ++++++
 .../swift/by-name/sw/swiftpm/package.nix      |  6 +---
 .../0010-Load-IndexStore-from-the-store.patch | 35 -------------------
 pkgs/top-level/swift-packages.nix             |  2 ++
 13 files changed, 22 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0010-Load-IndexStore-from-the-store.patch

diff --git a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix
index 1818323108c0..ddbb430cab82 100644
--- a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix
+++ b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix
@@ -50,6 +50,7 @@ let
 
   swift' = swift.override {
     enableRepl = false;
+    enableSourceKitLSP = false;
   };
 in
 
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
index fc36b2615b6f..760251262105 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
@@ -11,6 +11,7 @@
 let
   swift' = swift.override {
     enableRepl = false;
+    enableSourceKitLSP = false;
   };
 in
 
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
index 185ebef7bc97..710f9e2fcab4 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
@@ -36,6 +36,7 @@ let
 
   swift' = swift.override {
     enableRepl = false;
+    enableSourceKitLSP = false;
   };
 
   # FIXME: Drop once `darwin.sigtool` has a new release.
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix
index ba22beed5140..64b814593557 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix
@@ -13,6 +13,7 @@
 let
   swift' = swift.override {
     enableRepl = false;
+    enableSourceKitLSP = false;
   };
 in
 
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
index 977ddd8df55d..54cd51175a68 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
@@ -14,6 +14,7 @@ let
 
   swift' = swift.override {
     enableRepl = false;
+    enableSourceKitLSP = false;
   };
 in
 
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-syntax/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-syntax/package.nix
index 977284fcd748..395af877bb9c 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-syntax/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-syntax/package.nix
@@ -33,6 +33,7 @@ let
 
   swift' = swift.override {
     enableRepl = false;
+    enableSourceKitLSP = false;
   };
 in
 
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix
index a36da4ca0a2d..5241fcfddf70 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix
@@ -12,6 +12,7 @@
 let
   swift' = swift.override {
     enableRepl = false;
+    enableSourceKitLSP = false;
   };
 in
 
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix
index fe19823ad681..85fb7f529958 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix
@@ -21,6 +21,7 @@ let
   swift' = swift.override {
     swift-testing = null;
     enableRepl = false;
+    enableSourceKitLSP = false;
   };
 in
 
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/package.nix
index aa5590f94ddb..d9bbc7a0a874 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/package.nix
@@ -16,6 +16,7 @@ let
 
   swift' = swift.override {
     enableRepl = false;
+    enableSourceKitLSP = false;
   };
 in
 
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
index 05ad8cfc87c3..936f730c5d7f 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
@@ -5,9 +5,11 @@
   apple-sdk_26,
   apple-sdk_27,
   callPackage,
+  indexstore-db,
   llvmPackages,
   llvmPackages_upstream,
   patchelf,
+  sourcekit-lsp,
   stdenv,
   stdlib,
   swift-corelibs-foundation,
@@ -21,6 +23,7 @@
   symlinkJoin,
   swift_release,
   enableRepl ? true, # Whether to build and include LLDB for the Swift REPL.
+  enableSourceKitLSP ? true, # Whether to include sourcekit-lsp, which is expected to be in the toolchain.
 }:
 
 let
@@ -48,6 +51,10 @@ let
       # LLDB is used by `swift repl` to provide the REPL.
       llvmPackages.lldb.out
     ]
+    ++ lib.optionals enableSourceKitLSP [
+      sourcekit-lsp.out
+      indexstore-db.out
+    ]
     ++ lib.optionals includeTesting [
       swift-corelibs-xctest.dev
       swift-testing.dev
@@ -172,6 +179,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Swift Build expects to find and load libclang from the toolchain.
     ln -s ${lib.escapeShellArg (lib.getLib llvmPackages.libclang)}/lib/libclang${stdenv.hostPlatform.extensions.sharedLibrary} "$out/lib/libclang${stdenv.hostPlatform.extensions.sharedLibrary}"
 
+    # Swift Build and SwiftPM need to load IndexStoreDB for Swift Testing support to work.
+    ln -s ${lib.escapeShellArg (lib.getLib llvmPackages.libclang)}/lib/libIndexStore${stdenv.hostPlatform.extensions.sharedLibrary} "$out/lib/libIndexStore${stdenv.hostPlatform.extensions.sharedLibrary}"
+
     # Propagated inputs in `$dev/nix-support` have to be substituted to use this derivation instead of swiftc.
     for f in "$out/nix-support/"*; do
       orig=$(readlink "$f")
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
index e3f78b7d15e4..4e8b8e7ff757 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
@@ -3,7 +3,6 @@
   callPackage,
   cmake,
   fetchFromGitHub,
-  llvmPackages,
   ninja,
   replaceVars,
   sqlite,
@@ -49,6 +48,7 @@ let
 
   swift' = swift.override {
     enableRepl = false;
+    enableSourceKitLSP = false;
   };
 in
 
@@ -84,10 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./patches/0008-set-compiler-vendor.patch
     # A couple of required libraries are missing from the `CMakeLists.txt` files.
     ./patches/0009-add-missing-libraries.patch
-    # SwiftPM tries to load IndexStoreDB from the toolchain, but load it from the store instead.
-    (replaceVars ./patches/0010-Load-IndexStore-from-the-store.patch {
-      libclang = lib.getLib llvmPackages.libclang;
-    })
     # SwiftPM tries to find Clang via `CC`, but that can be GCC on Linux, which doesn’t actually work with SwiftPM.
     ./patches/0011-Always-find-Clang-in-the-toolchain.patch
     # Include the Darwin testing helper in the CMake-built package.
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0010-Load-IndexStore-from-the-store.patch b/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0010-Load-IndexStore-from-the-store.patch
deleted file mode 100644
index 0e3d66be1e65..000000000000
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0010-Load-IndexStore-from-the-store.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Sat, 11 Jul 2026 14:43:47 -0400
-Subject: [PATCH 10/11] Load IndexStore from the store
-
----
- Sources/Build/LLBuildProgressTracker.swift | 9 +++------
- 1 file changed, 3 insertions(+), 6 deletions(-)
-
-diff --git a/Sources/Build/LLBuildProgressTracker.swift b/Sources/Build/LLBuildProgressTracker.swift
-index ec5d85fb0..39a2a426b 100644
---- a/Sources/Build/LLBuildProgressTracker.swift
-+++ b/Sources/Build/LLBuildProgressTracker.swift
-@@ -114,15 +114,12 @@ public final class BuildExecutionContext {
-                 // library is currently installed as `libIndexStore.dll` rather than
-                 // `IndexStore.dll`.  In the future, this may require a fallback
-                 // search, preferring `IndexStore.dll` over `libIndexStore.dll`.
--                let indexStoreLib = self.toolsBuildParameters.toolchain.swiftCompilerPath
--                    .parentDirectory
--                    .appending("libIndexStore.dll")
-+                let indexStoreLib = TSCAbsolutePath("@libclang@").appending(components: "lib", "libIndexStore.dll")
-                 #else
-                 let ext = self.toolsBuildParameters.triple.dynamicLibraryExtension
--                let indexStoreLib = try toolsBuildParameters.toolchain.toolchainLibDir
--                    .appending("libIndexStore" + ext)
-+                let indexStoreLib = TSCAbsolutePath("@libclang@").appending(components: "lib", "libIndexStore" + ext)
-                 #endif
--                return try .success(IndexStoreAPI(dylib: TSCAbsolutePath(indexStoreLib)))
-+                return try .success(IndexStoreAPI(dylib: indexStoreLib))
-             } catch {
-                 return .failure(error)
-             }
--- 
-2.54.0
-
diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index 69a9b70957de..74c5a6f275aa 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -35,6 +35,7 @@ let
             swift-foundation = null;
             swift-testing = null;
             enableRepl = false;
+            enableSourceKitLSP = false;
           }
           # Swift Driver is required when building the compiler’s Swift Syntax in the final toolchain.
           # Otherwise, symbols are stripped from it that are needed to build Swift Testing.
@@ -255,6 +256,7 @@ makeScopeWithSplicing' {
         swift-foundation = null;
         swift-testing = null;
         enableRepl = false;
+        enableSourceKitLSP = false;
       };
     };
   f = lib.extends autoCalledPackages (
