From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/82] swift: link using LLD instead of the default linker
Date: Wed, 14 Oct 2026 12:57:09 +0000
Message-ID: <574002.patch.dbaf0aac05fe@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/dbaf0aac05feac326878a25d2211c26ee7c8ab7a
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, this speeds up the build. On Linux, it also fixes a problem
where linking the Swift stdlib with GNU ld causes problems when trying
to link binaries against it using LLD.

Fixes https://github.com/NixOS/nixpkgs/issues/570491.
---
 .../swift/by-name/ll/llvmPackages/package.nix | 10 +++++++
 ...le-ability-to-link-Mach-O-for-Darwin.patch | 30 +++++++++++++++++++
 .../swift/tests/cxx-interop-lld/package.nix   | 29 ++++++++++++++++++
 .../tests/cxx-interop-lld/src/Package.swift   | 13 ++++++++
 .../cxx-interop-lld/src/Sources/main.swift    |  4 +++
 .../swift/by-name/sw/swiftc/package.nix       | 27 +++++++++++++++--
 6 files changed, 110 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/lld/0001-Revert-lld-Disable-ability-to-link-Mach-O-for-Darwin.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift/tests/cxx-interop-lld/package.nix
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift/tests/cxx-interop-lld/src/Package.swift
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift/tests/cxx-interop-lld/src/Sources/main.swift

diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
index 261169c3086f..1690c7846acd 100644
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
@@ -143,6 +143,16 @@ let
               }
             );
 
+          lld = prev.lld.overrideAttrs (old: {
+            patches =
+              (old.patches or [ ])
+              # Don’t apply the patch to upstream LLVM. It doesn’t apply.
+              ++ lib.optionals (old.version != lib.getVersion llvmPackages.lld) [
+                # This was disabled for apparently political reasons. LLD works fine on Darwin.
+                ./patches/lld/0001-Revert-lld-Disable-ability-to-link-Mach-O-for-Darwin.patch
+              ];
+          });
+
           lldb =
             let
               python3-with-distutils = python3.withPackages (pkgs: [ pkgs.distutils ]);
diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/lld/0001-Revert-lld-Disable-ability-to-link-Mach-O-for-Darwin.patch b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/lld/0001-Revert-lld-Disable-ability-to-link-Mach-O-for-Darwin.patch
new file mode 100644
index 000000000000..bda71d44ea10
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/lld/0001-Revert-lld-Disable-ability-to-link-Mach-O-for-Darwin.patch
@@ -0,0 +1,30 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Thu, 8 Oct 2026 06:59:52 -0400
+Subject: [PATCH] Revert "[lld] Disable ability to link Mach-O for Darwin
+ platforms (but not non-Darwin firmware) in Swift LLVM fork"
+
+This reverts commit 79631f818de615b6ea6655f2f6ccf592fef8cf1b.
+---
+ MachO/InputFiles.cpp | 5 -----
+ 1 file changed, 5 deletions(-)
+
+diff --git a/MachO/InputFiles.cpp b/MachO/InputFiles.cpp
+index 4e61064afeef..3b3023a94166 100644
+--- a/MachO/InputFiles.cpp
++++ b/MachO/InputFiles.cpp
+@@ -155,11 +155,6 @@ static bool checkCompatibility(const InputFile *input) {
+   if (platformInfos.empty())
+     return true;
+ 
+-  // Swift LLVM fork downstream change start
+-  error("This version of lld does not support linking for platform " + getPlatformName(platformInfos.front().target.Platform));
+-  return false;
+-  // Swift LLVM fork downstream change end
+-
+   auto it = find_if(platformInfos, [&](const PlatformInfo &info) {
+     return removeSimulator(info.target.Platform) ==
+            removeSimulator(config->platform());
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/tests/cxx-interop-lld/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/tests/cxx-interop-lld/package.nix
new file mode 100644
index 000000000000..ab3fe7f20f60
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/tests/cxx-interop-lld/package.nix
@@ -0,0 +1,29 @@
+{
+  llvmPackages,
+  stdenv,
+  swift,
+  swiftpm,
+}:
+
+stdenv.mkDerivation {
+  name = "swift-test-cxx-interop-lld";
+
+  src = ./src;
+
+  strictDeps = true;
+
+  env.NIX_CFLAGS_LINK = "-fuse-ld=lld";
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+    llvmPackages.lld
+  ];
+
+  installPhase = ''
+    swift run -c release Repro | grep 11
+    touch "$out"
+  '';
+
+  __structuredAttrs = true;
+}
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/tests/cxx-interop-lld/src/Package.swift b/pkgs/development/compilers/swift/by-name/sw/swift/tests/cxx-interop-lld/src/Package.swift
new file mode 100644
index 000000000000..241cf8f288f0
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/tests/cxx-interop-lld/src/Package.swift
@@ -0,0 +1,13 @@
+// swift-tools-version: 6.2
+
+import PackageDescription
+
+let package = Package(
+  name: "Repro",
+  targets: [
+    .executableTarget(
+      name: "Repro",
+      swiftSettings: [.interoperabilityMode(.Cxx)]
+    )
+  ]
+)
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/tests/cxx-interop-lld/src/Sources/main.swift b/pkgs/development/compilers/swift/by-name/sw/swift/tests/cxx-interop-lld/src/Sources/main.swift
new file mode 100644
index 000000000000..7b1409463124
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/tests/cxx-interop-lld/src/Sources/main.swift
@@ -0,0 +1,4 @@
+import CxxStdlib
+
+let hello = std.string("Hello, C++!")
+print(Array(hello).count)
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
index 748861b54bdd..a44e39aaabf7 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
@@ -19,6 +19,7 @@
   python3,
   srcOnly,
   stdenv,
+  stdenvNoCC,
   stdlib,
   swift-cmark,
   swift-corelibs-libdispatch,
@@ -86,6 +87,24 @@ let
     libllvm
     ;
 
+  lld =
+    if stdenv.hostPlatform.isDarwin then
+      # Darwin can use LLD unwrapped because install names ensure it can find the linked dylibs.
+      # The wrapped version also doesn’t seem to work on Darwin.
+      llvmPackages.lld
+    else
+      stdenvNoCC.mkDerivation {
+        # The linker in `llvmPackages.lld` isn’t wrapped, which causes the build to fail due to missing rpaths.
+        pname = "lld-wrapper";
+        version = lib.getVersion llvmPackages.lld;
+
+        buildCommand = ''
+          mkdir -p "$out/bin"
+          ln -s ${lib.getExe' llvmPackages.bintools "ld"} "$out/bin/ld"
+          ln -s ${lib.getExe' llvmPackages.bintools "ld.lld"} "$out/bin/ld.lld"
+        '';
+      };
+
   inherit (darwin) sigtool;
 
   # https://github.com/NixOS/nixpkgs/issues/327836
@@ -225,6 +244,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "SWIFT_INCLUDE_TESTS" doCheck)
     # Swift Concurrency is needed to build the stage 1 compiler on Linux.
     (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_CONCURRENCY" true)
+    # Linking with LLD is more compatible. The resulting shared libraries can be linked by either LLD or GNU ld.
+    # The same is not true when linking with GNU ld. It’s also faster.
+    (lib.cmakeFeature "CMAKE_LINKER_TYPE" "LLD")
   ]
   ++ lib.optionals (bootstrapStage == 1) [
     # Work around crashes in ownership verifier in the bootstrap compiler.
@@ -252,8 +274,6 @@ stdenv.mkDerivation (finalAttrs: {
     [
       # Build Swift with LTO for better performance. Only enable it for tools. The stdlib will enable it separately.
       (lib.cmakeFeature "SWIFT_TOOLS_ENABLE_LTO" "thin")
-      # LTO is slow with ld64. Only use it for targets that benefit from LTO.
-      (lib.cmakeBool "SWIFT_TOOLS_LD64_LTO_CODEGEN_ONLY_FOR_SUPPORTING_TARGETS" stdenv.hostPlatform.isDarwin)
       # Enable the remaining features.
       (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_CXX_INTEROP" true)
       (lib.cmakeBool "SWIFT_ENABLE_EXPERIMENTAL_DIFFERENTIABLE_PROGRAMMING" true)
@@ -270,7 +290,7 @@ stdenv.mkDerivation (finalAttrs: {
       # e.g., `error: lib/libswiftDemangling.a: no archive symbol table (run ranlib)`.
       (lib.cmakeFeature "CMAKE_AR" (lib.getExe' llvm "llvm-ar"))
       (lib.cmakeFeature "CMAKE_RANLIB" (lib.getExe' llvm "llvm-ranlib"))
-      # Make sure Swift is built with a consistent toolchan version. This doesn’t matter for non-LTO builds, but it causes
+      # Make sure Swift is built with a consistent toolchain version. This doesn’t matter for non-LTO builds, but it causes
       # LTO builds to fail when objects built with a newer Clang are processed by the Swift Clang’s libLTO.
       (lib.cmakeFeature "CMAKE_C_COMPILER" (lib.getExe' clang "clang"))
       (lib.cmakeFeature "CMAKE_CXX_COMPILER" (lib.getExe' clang "clang++"))
@@ -317,6 +337,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    lld
     ninja
     perl # For pod2man
     python3
