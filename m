From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/24] swiftPackages.*: swap from replace to replace-fail
Date: Mon, 29 Sep 2025 20:19:53 +0000
Message-ID: <447292.patch.8e4a9909973d@nixpkgs.nixlore.dev>
In-Reply-To: <447292@nixpkgs.nixlore.dev>
References: <447292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447292/commits/8e4a9909973deb3b443fb8937b8508eceb459bc1
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/compiler/default.nix           | 10 +++++-----
 .../compilers/swift/sourcekit-lsp/default.nix      |  2 +-
 .../compilers/swift/swiftpm/default.nix            | 14 +++++++-------
 .../development/compilers/swift/xctest/default.nix |  2 +-
 4 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index ab08b36f0d51..530106713479 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -382,11 +382,11 @@ stdenv.mkDerivation {
 
      ${lib.optionalString stdenv.hostPlatform.isLinux ''
        substituteInPlace llvm-project/clang/lib/Driver/ToolChains/Linux.cpp \
-         --replace 'SysRoot + "/lib' '"${glibc}/lib" "' \
-         --replace 'SysRoot + "/usr/lib' '"${glibc}/lib" "' \
-         --replace 'LibDir = "lib";' 'LibDir = "${glibc}/lib";' \
-         --replace 'LibDir = "lib64";' 'LibDir = "${glibc}/lib";' \
-         --replace 'LibDir = X32 ? "libx32" : "lib64";' 'LibDir = "${glibc}/lib";'
+         --replace-fail 'SysRoot + "/lib' '"${glibc}/lib" "' \
+         --replace-fail 'SysRoot + "/usr/lib' '"${glibc}/lib" "' \
+         --replace-fail 'LibDir = "lib";' 'LibDir = "${glibc}/lib";' \
+         --replace-fail 'LibDir = "lib64";' 'LibDir = "${glibc}/lib";' \
+         --replace-fail 'LibDir = X32 ? "libx32" : "lib64";' 'LibDir = "${glibc}/lib";'
 
        # uuid.h is not part of glibc, but of libuuid.
        sed -i 's|''${GLIBC_INCLUDE_PATH}/uuid/uuid.h|${libuuid.dev}/include/uuid/uuid.h|' \
diff --git a/pkgs/development/compilers/swift/sourcekit-lsp/default.nix b/pkgs/development/compilers/swift/sourcekit-lsp/default.nix
index d2e0ae6fbc0e..1af79dfef9c9 100644
--- a/pkgs/development/compilers/swift/sourcekit-lsp/default.nix
+++ b/pkgs/development/compilers/swift/sourcekit-lsp/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation {
     # This toggles a section specific to Xcode XCTest, which doesn't work on
     # Darwin, where we also use swift-corelibs-xctest.
     substituteInPlace Sources/LSPTestSupport/PerfTestCase.swift \
-      --replace '#if os(macOS)' '#if false'
+      --replace-fail '#if os(macOS)' '#if false'
 
     # Required to link with swift-corelibs-xctest on Darwin.
     export SWIFTTSC_MACOS_DEPLOYMENT_TARGET=10.12
diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
index f43f04f491d0..0c4a36460ca4 100644
--- a/pkgs/development/compilers/swift/swiftpm/default.nix
+++ b/pkgs/development/compilers/swift/swiftpm/default.nix
@@ -56,7 +56,7 @@ let
 
       # Patch the location where swiftpm looks for its API modules.
       substituteInPlace Sources/PackageModel/UserToolchain.swift \
-        --replace \
+        --replace-fail \
           'librariesPath = applicationPath.parentDirectory' \
           "librariesPath = AbsolutePath(\"$out\")"
 
@@ -293,12 +293,12 @@ let
       substituteInPlace \
         products/libllbuild/CMakeLists.txt \
         products/llbuildSwift/CMakeLists.txt \
-        --replace '@rpath' "$out/lib"
+        --replace-fail '@rpath' "$out/lib"
 
       # This subdirectory is enabled for Darwin only, but requires ObjC XCTest
       # (and only Swift XCTest is open source).
       substituteInPlace perftests/CMakeLists.txt \
-        --replace 'add_subdirectory(Xcode/' '#add_subdirectory(Xcode/'
+        --replace-fail 'add_subdirectory(Xcode/' '#add_subdirectory(Xcode/'
     '';
 
     cmakeFlags = [
@@ -330,7 +330,7 @@ let
     postPatch = ''
       # Tries to link against CYaml, but that's private.
       substituteInPlace Sources/SwiftDriver/CMakeLists.txt \
-        --replace CYaml ""
+        --replace-fail CYaml ""
     '';
 
     postInstall = cmakeGlue.SwiftDriver + ''
@@ -347,9 +347,9 @@ let
     postPatch = ''
       # Fix use of hardcoded tool paths on Darwin.
       substituteInPlace CMakeLists.txt \
-        --replace /usr/bin/ar $NIX_CC/bin/ar
+        --replace-fail /usr/bin/ar $NIX_CC/bin/ar
       substituteInPlace CMakeLists.txt \
-        --replace /usr/bin/ranlib $NIX_CC/bin/ranlib
+        --replace-fail /usr/bin/ranlib $NIX_CC/bin/ranlib
     '';
 
     postInstall = cmakeGlue.SwiftCrypto + ''
@@ -413,7 +413,7 @@ stdenv.mkDerivation (
       # swift-corelibs-xctest.
       swiftpmMakeMutable swift-tools-support-core
       substituteInPlace .build/checkouts/swift-tools-support-core/Sources/TSCTestSupport/XCTestCasePerf.swift \
-        --replace 'canImport(Darwin)' 'false'
+        --replace-fail 'canImport(Darwin)' 'false'
       patch -p1 -d .build/checkouts/swift-tools-support-core -i ${swift-tools-support-core-glibc-fix}
 
       # Prevent a warning about SDK directories we don't have.
diff --git a/pkgs/development/compilers/swift/xctest/default.nix b/pkgs/development/compilers/swift/xctest/default.nix
index 8aab616b0ae0..8b8128c206a6 100644
--- a/pkgs/development/compilers/swift/xctest/default.nix
+++ b/pkgs/development/compilers/swift/xctest/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # On Darwin only, Swift uses arm64 as cpu arch.
     substituteInPlace cmake/modules/SwiftSupport.cmake \
-      --replace '"aarch64" PARENT_SCOPE' '"arm64" PARENT_SCOPE'
+      --replace-fail '"aarch64" PARENT_SCOPE' '"arm64" PARENT_SCOPE'
   '';
 
   preConfigure = ''
