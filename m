From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/82] swift: only build the final compiler and stdlib with LTO
Date: Wed, 14 Oct 2026 12:57:11 +0000
Message-ID: <574002.patch.9a126c7c4122@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/9a126c7c412255742b1aa74cb2215612038dfb72
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LTO can be slow. It’s not worth building the bootstrap compiler and
stdlib with LTO when they will only be used to build the stage 1
bootstrap compiler for the final version.
---
 .../swift/by-name/st/stdlib/package.nix       |  6 ++--
 .../swift/by-name/sw/swiftc/package.nix       | 31 ++++++++++++-------
 2 files changed, 23 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix b/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
index e25b0241e6c7..9d86e3a0e733 100644
--- a/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
+++ b/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
@@ -11,6 +11,8 @@ let
   swiftPlatform = stdenv.hostPlatform.swift.platform;
   libraryExtension = stdenv.hostPlatform.extensions.library;
 
+  # Swift 6.2 is used as a bootstrap compiler. Disable LTO for its stdlib to improve build time.
+  enableLTO = lib.versions.majorMinor swift_release != "6.2";
   toolLTO = lib.cmakeFeature "SWIFT_TOOLS_ENABLE_LTO" "thin";
 in
 (swiftc.override {
@@ -36,7 +38,7 @@ in
       # Only enable LTO for the stdlib. Remove it if it’s enabled for the tools.
       (lib.filter (flag: flag != toolLTO) (old.cmakeFlags or [ ]))
       # LTO is slow (and pointless due to using system libraries) on Darwin, so only enable it for other platforms.
-      ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      ++ lib.optionals (enableLTO && !stdenv.hostPlatform.isDarwin) [
         (lib.cmakeFeature "SWIFT_STDLIB_ENABLE_LTO" "thin")
       ];
 
@@ -73,7 +75,7 @@ in
     ''
     # Convert LLVM bitcode files into native code to avoid requiring LTO for C++ interop.
     # Note: This could be done with llc, but it crashes when converting object files from the Swift 6.3.3 stdlib.
-    + lib.optionalString stdenv.hostPlatform.isElf ''
+    + lib.optionalString (enableLTO && stdenv.hostPlatform.isElf) ''
       LLVM_DIS=${lib.escapeShellArg (lib.getExe' llvmPackages.llvm "llvm-dis")}
       CLANG=${lib.escapeShellArg (lib.getExe' llvmPackages.clang.cc "clang")}
       "$LLVM_DIS" stdlib/public/Cxx/${lib.toUpper stdenv.hostPlatform.swift.platform}/${stdenv.hostPlatform.swift.arch}/Cxx.o -o Cxx.ll
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
index a145143c88af..38ad4216e247 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
@@ -61,6 +61,9 @@
 }:
 
 let
+  # Swift 6.2.4 requires different settings and disables LTO to improve build times.
+  isBootstrapToolchain62 = lib.versions.majorMinor swift_release == "6.2";
+
   # SDK versions past 14.x don’t work with the c++-based bootstrap compiler due to unconditionally exposing macros.
   build-sdk = if bootstrapStage == 2 then apple-sdk_26 else apple-sdk_14;
 
@@ -272,8 +275,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (bootstrapStage >= 2) (
     [
-      # Build Swift with LTO for better performance. Only enable it for tools. The stdlib will enable it separately.
-      (lib.cmakeFeature "SWIFT_TOOLS_ENABLE_LTO" "thin")
       # Enable the remaining features.
       (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_CXX_INTEROP" true)
       (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_DIFFERENTIABLE_PROGRAMMING" true)
@@ -285,16 +286,22 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "SWIFT_ENABLE_RUNTIME_MODULE" true)
       (lib.cmakeBool "SWIFT_STDLIB_ENABLE_STRICT_AVAILABILITY" true)
     ]
-    ++ lib.optionals stdenv.cc.bintools.isGNU [
-      # Use `llvm-ar` and `llvm-ranlib` when LTO is enabled, or builds will fail due missing symbol tables in archives.
-      # e.g., `error: lib/libswiftDemangling.a: no archive symbol table (run ranlib)`.
-      (lib.cmakeFeature "CMAKE_AR" (lib.getExe' llvm "llvm-ar"))
-      (lib.cmakeFeature "CMAKE_RANLIB" (lib.getExe' llvm "llvm-ranlib"))
-      # Make sure Swift is built with a consistent toolchain version. This doesn’t matter for non-LTO builds, but it causes
-      # LTO builds to fail when objects built with a newer Clang are processed by the Swift Clang’s libLTO.
-      (lib.cmakeFeature "CMAKE_C_COMPILER" (lib.getExe' clang "clang"))
-      (lib.cmakeFeature "CMAKE_CXX_COMPILER" (lib.getExe' clang "clang++"))
-    ]
+    ++ lib.optionals (!isBootstrapToolchain62) (
+      [
+        # Build Swift with LTO for better performance. Only enable it for tools. The stdlib will enable it separately.
+        (lib.cmakeFeature "SWIFT_TOOLS_ENABLE_LTO" "thin")
+      ]
+      ++ lib.optionals stdenv.cc.bintools.isGNU [
+        # Use `llvm-ar` and `llvm-ranlib` when LTO is enabled, or builds will fail due missing symbol tables in archives.
+        # e.g., `error: lib/libswiftDemangling.a: no archive symbol table (run ranlib)`.
+        (lib.cmakeFeature "CMAKE_AR" (lib.getExe' llvm "llvm-ar"))
+        (lib.cmakeFeature "CMAKE_RANLIB" (lib.getExe' llvm "llvm-ranlib"))
+        # Make sure Swift is built with a consistent toolchain version. This doesn’t matter for non-LTO builds, but it causes
+        # LTO builds to fail when objects built with a newer Clang are processed by the Swift Clang’s libLTO.
+        (lib.cmakeFeature "CMAKE_C_COMPILER" (lib.getExe' clang "clang"))
+        (lib.cmakeFeature "CMAKE_CXX_COMPILER" (lib.getExe' clang "clang++"))
+      ]
+    )
   );
 
   env = {
