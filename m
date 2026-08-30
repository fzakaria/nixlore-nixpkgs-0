From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] swiftPackages_ng.swiftc: init stage 2 at 6.2.4
Date: Sun, 30 Aug 2026 03:42:52 +0000
Message-ID: <557896.patch.e904858c8d4f@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/e904858c8d4f933d14866035ea5c02a15b1b54a0
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stage 2 compiler is the full compiler with LTO optimizations and all
features enabled. It is linked against the separate stdlib.
---
 .../swift_ng/by-name/sw/swiftc/package.nix    | 84 ++++++++++++++++++-
 pkgs/top-level/swift-packages.nix             | 11 ++-
 2 files changed, 89 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
index d661cf71fa64..6791d4a5a96d 100644
--- a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   apple-sdk_14,
+  apple-sdk_26,
   bootstrapStage,
   buildSwiftPackages,
   cmake,
@@ -48,6 +49,8 @@
     "toolchain-dev-tools"
     "toolchain-tools"
     #    "tools"
+  ]
+  ++ lib.optionals (stdlib == null) [
     "back-deployment"
     "sdk-overlay"
     "static-mirror-lib"
@@ -58,9 +61,19 @@
 }:
 
 let
-  build-sdk = apple-sdk_14;
+  # SDK versions past 14.x don’t work with the c++-based bootstrap compiler due to unconditionally exposing macros.
+  build-sdk = if bootstrapStage == 2 then apple-sdk_26 else apple-sdk_14;
+
+  # `buildSwiftPackages` is always the previous stage. Building the stage 2 compiler requires linking against the
+  # separately built stdlib because it does not build its own. Override the stage 1 compiler to use it.
+  # Otherwise, packages with macros will fail to build with missing symbols in Swift Syntax.
+  swift =
+    if bootstrapStage == 2 then
+      buildSwiftPackages.swift.override { inherit stdlib; }
+    else
+      buildSwiftPackages.swift;
 
-  swift = buildSwiftPackages.swift;
+  swift-driver = swift.swift-driver or null;
 
   inherit (llvmPackages)
     clang
@@ -73,12 +86,16 @@ let
 
   inherit (darwin) sigtool;
 
+  doCheck = false; # TODO: Implement tests per https://github.com/swiftlang/swift/blob/main/docs/Testing.md.
+
   dylibExt = stdenv.hostPlatform.extensions.sharedLibrary;
 
   isNotSwiftSyntax = if bootstrapStage == 0 then c: !lib.hasInfix "swift-syntax" c else _: true;
 
   swiftComponents' = lib.filter isNotSwiftSyntax swiftComponents;
 
+  swiftPlatform = stdenv.hostPlatform.swift.platform;
+
   srcs = {
     swift-experimental-string-processing = fetchFromGitHub {
       owner = "swiftlang";
@@ -230,7 +247,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "SWIFT_DARWIN_DEPLOYMENT_VERSION_OSX" stdenv.hostPlatform.darwinMinVersion)
     (lib.cmakeFeature "SWIFT_HOST_TRIPLE" stdenv.hostPlatform.swift.triple)
     # Tests should only be built when building a regular compiler. The bootstrap compiler is not functional enough.
-    (lib.cmakeBool "SWIFT_INCLUDE_TESTS" false)
+    (lib.cmakeBool "SWIFT_INCLUDE_TESTS" doCheck)
     # Swift Concurrency is needed to build the stage 1 compiler on Linux.
     (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_CONCURRENCY" true)
   ]
@@ -246,7 +263,36 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_STRING_PROCESSING" true)
     # Synchronization is required to build Foundation.
     (lib.cmakeBool "SWIFT_ENABLE_SYNCHRONIZATION" true)
-  ];
+  ]
+  ++ lib.optionals (bootstrapStage >= 2) (
+    [
+      # Build Swift with LTO for better performance. Only enable it for tools. The stdlib will enable it separately.
+      (lib.cmakeFeature "SWIFT_TOOLS_ENABLE_LTO" "thin")
+      # LTO is slow with ld64. Only use it for targets that benefit from LTO.
+      (lib.cmakeBool "SWIFT_TOOLS_LD64_LTO_CODEGEN_ONLY_FOR_SUPPORTING_TARGETS" stdenv.hostPlatform.isDarwin)
+      # Enable the remaining features.
+      (lib.cmakeBool "SWIFT_ENABLE_BACKTRACING" true)
+      (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_CXX_INTEROP" true)
+      (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_DIFFERENTIABLE_PROGRAMMING" true)
+      (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_DISTRIBUTED" true)
+      (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_PARSER_VALIDATION" true)
+      (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_POINTER_BOUNDS" true)
+      (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_RUNTIME_MODULE" true)
+      (lib.cmakeBool "SWIFT_ENABLE_VOLATILE" true)
+      (lib.cmakeBool "SWIFT_ENABLE_RUNTIME_MODULE" true)
+      (lib.cmakeBool "SWIFT_STDLIB_ENABLE_STRICT_AVAILABILITY" true)
+    ]
+    ++ lib.optionals stdenv.cc.bintools.isGNU [
+      # Use `llvm-ar` and `llvm-ranlib` when LTO is enabled, or builds will fail due missing symbol tables in archives.
+      # e.g., `error: lib/libswiftDemangling.a: no archive symbol table (run ranlib)`.
+      (lib.cmakeFeature "CMAKE_AR" (lib.getExe' llvm "llvm-ar"))
+      (lib.cmakeFeature "CMAKE_RANLIB" (lib.getExe' llvm "llvm-ranlib"))
+      # Make sure Swift is built with a consistent toolchan version. This doesn’t matter for non-LTO builds, but it causes
+      # LTO builds to fail when objects built with a newer Clang are processed by the Swift Clang’s libLTO.
+      (lib.cmakeFeature "CMAKE_C_COMPILER" (lib.getExe' clang "clang"))
+      (lib.cmakeFeature "CMAKE_CXX_COMPILER" (lib.getExe' clang "clang++"))
+    ]
+  );
 
   env = {
     # Swift uses `<arch>-apple.macosx` triples instead of `<arch>-apple-darwin`, which causes tons of warnings.
@@ -254,6 +300,9 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_CFLAGS_COMPILE = toString (
       # Swift compiles some of its stdlib for older deployment targets without using availability checks.
       [ "-Wno-error=unguarded-availability" ]
+      # Enable fat LTO (ELF only). This allows the compiler and stdlib to built with LTO while not requiring
+      # dependent packages to require a linker plugin to read the LLVM bitcode.
+      ++ lib.optionals (bootstrapStage == 2 && stdenv.hostPlatform.isElf) [ "-ffat-lto-objects" ]
     );
   };
 
@@ -265,6 +314,9 @@ stdenv.mkDerivation (finalAttrs: {
         NIX_LDFLAGS+=" -undefined dynamic_lookup"
       fi
     ''
+    + lib.optionalString (swift-driver != null) ''
+      appendToVar cmakeFlags "-DSWIFT_EARLY_SWIFT_DRIVER_BUILD:PATH=${lib.escapeShellArg (lib.getBin swift-driver)}/bin"
+    ''
     + lib.optionalString (bootstrapStage >= 1) ''
       appendToVar cmakeFlags "-DSWIFT_PATH_TO_STRING_PROCESSING_SOURCE:PATH=$NIX_BUILD_TOP/swift-experimental-string-processing"
       appendToVar cmakeFlags "-DSWIFT_PATH_TO_SWIFT_SYNTAX_SOURCE:PATH=$NIX_BUILD_TOP/swift-syntax"
@@ -307,6 +359,8 @@ stdenv.mkDerivation (finalAttrs: {
     (swift-corelibs-libdispatch.override { useSwift = false; })
   ];
 
+  inherit doCheck;
+
   postInstall =
     # Swift 6 installs private Swift Syntax dylibs to $lib/lib/swift/host/compiler, which `CMAKE_INSTALL_NAME_DIR`
     # mangles to the wrong paths.
@@ -327,6 +381,28 @@ stdenv.mkDerivation (finalAttrs: {
           if [[ "$res" =~ invalidate ]]; then codesign -s - -f "$exe"; fi
         fi
       done < <(find "$out" -type f -print0)
+    ''
+    # Swift installs some back-deployment and stdlib components as part of the compiler component. Delete them.
+    + lib.optionalString (stdlib != null) ''
+      rm -rf "''${!outputLib}/lib/swift/${swiftPlatform}"
+      rm -rf "''${!outputLib}/lib/swift-6.2"
+      rm -rf "''${!outputLib}/lib/swift_static"
+    ''
+    # Remove early Swift Driver from `$out/bin`. It will be supplied by the `swift` derivation.
+    + lib.optionalString (swift-driver != null) ''
+      declare -a swiftDriverFiles=(
+        swift
+        swift-driver
+        swift-help
+        swift-legacy-driver
+        swiftc
+        swiftc-legacy-driver
+      )
+      for file in "''${swiftDriverFiles[@]}"; do
+        rm "''${!outputBin}/bin/$file"
+      done
+      ln -s swift-frontend "''${!outputBin}/bin/swift"
+      ln -s swift-frontend "''${!outputBin}/bin/swiftc"
     '';
 
   passthru.supportsMacros = bootstrapStage >= 1;
diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index 6a52a8b5fa7c..dcb87adbced3 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -63,6 +63,13 @@ let
     bootstrapStage = 0;
     buildSwiftPackages = swiftPackages_ng.overrideScope (_: _: { swift = null; });
   };
+
+  bootstrapStage1SwiftPackages = mkBootstrapSwiftPackages {
+    inherit lib;
+    swiftPackages = swiftPackages_ng;
+    bootstrapStage = 1;
+    buildSwiftPackages = bootstrapStage0SwiftPackages;
+  };
 in
 
 makeScopeWithSplicing' {
@@ -81,9 +88,9 @@ makeScopeWithSplicing' {
       };
     in
     {
-      bootstrapStage = 1;
+      bootstrapStage = 2;
 
-      buildSwiftPackages = bootstrapStage0SwiftPackages;
+      buildSwiftPackages = bootstrapStage1SwiftPackages;
 
       inherit llvm_libtool;
 
