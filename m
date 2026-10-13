From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/54] swiftPackages.sourcekit-lsp: switch build to CMake
Date: Tue, 13 Oct 2026 03:50:39 +0000
Message-ID: <573476.patch.4f51ee41a9c6@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/4f51ee41a9c6bfe6ae77e5c249aea9d367a743ef
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/so/sourcekit-lsp/package.nix      | 102 ++++++++++--------
 ...sing-swift-corelibs-xctest-on-Darwin.patch |   4 +-
 .../0002-Load-IndexStore-from-the-store.patch |  48 ---------
 .../patches/0002-add-missing-libraries.patch  |  27 +++++
 4 files changed, 88 insertions(+), 93 deletions(-)
 delete mode 100644 pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/patches/0002-Load-IndexStore-from-the-store.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/patches/0002-add-missing-libraries.patch

diff --git a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix
index 3ceac0465b0a..21b596145b85 100644
--- a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix
+++ b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix
@@ -1,20 +1,37 @@
 {
   lib,
+  cmake,
   fetchFromGitHub,
-  fetchSwiftPMDeps,
-  llvmPackages,
-  ncurses,
-  pkg-config,
-  replaceVars,
-  sqlite,
+  indexstore-db,
+  ninja,
   stdenv,
   swift,
+  swift-argument-parser,
+  swift-asn1,
+  swift-collections,
+  swift-corelibs-foundation,
   swift-corelibs-libdispatch,
+  swift-crypto,
+  swift-foundation,
+  swift-foundation-icu,
+  swift-llbuild,
+  swift-lmdb,
+  swift-syntax,
+  swift-tools-protocols,
+  swift-tools-support-core,
   swiftpm,
   swift_release,
   swift_sources,
 }:
 
+let
+  swift-syntax-no-toolchain = swift-syntax.override { useToolchainLibraries = false; };
+
+  swift' = swift.override {
+    enableRepl = false;
+  };
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "sourcekit-lsp";
   version = swift_release;
@@ -30,55 +47,54 @@ stdenv.mkDerivation (finalAttrs: {
     # We can’t use the XCTest framework on Darwin and have to use swift-corelibs-xctest. Patch the `PerfTestCase`
     # base class to build with it on Darwin.
     ./patches/0001-Fix-for-using-swift-corelibs-xctest-on-Darwin.patch
-    # SourceKit-LSP tries to load IndexStore from the toolchain, but we want to load it from the store directly instead.
-    (replaceVars ./patches/0002-Load-IndexStore-from-the-store.patch {
-      libclang = lib.getLib llvmPackages.libclang;
-    })
+    # A couple of required libraries are missing from the `CMakeLists.txt` files.
+    ./patches/0002-add-missing-libraries.patch
   ];
 
-  # The SwiftPM patches can’t be included in the swiftpmDeps FOD because they reference store paths.
-  swiftpmPatches = swiftpm.patches;
-
-  postPatch = ''
-    packagesPath=$(readlink -f Packages)
-
-    rm Packages
-    cp -r "$packagesPath" Packages
-    chmod -R u+w Packages/swift-package-manager
-
-    for p in "''${swiftpmPatches[@]}"; do
-      # Don’t apply the backdeploy patch because it creates a link to the Swift toolchain,
-      # which bloats up the SourceKit-LSP closure quite significantly.
-      if ! [[ $p =~ fix-backdeploy-rpath\.patch ]]; then
-        echo "applying patch $p"
-        patch -d Packages/swift-package-manager -p1 < "$p"
-      fi
-    done
-  '';
-
-  swiftpmDeps = fetchSwiftPMDeps {
-    inherit (finalAttrs) pname version src;
-    inherit (swift_sources.sourcekit-lsp.swiftpmDeps) hash;
+  postPatch =
+    # Make the build complain loudly when a dependency is not available.
+    ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail QUIET REQUIRED \
 
-    # Upstream doesn’t provide `Package.resolved`.
-    postPatch = ''
-      ln -s ${./Package.resolved} Package.resolved
+      # Except for dispatch and Foundation, which are part of the SDK on Darwin.
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'dispatch REQUIRED' 'dispatch QUIET' \
+        --replace-fail 'Foundation REQUIRED' 'Foundation QUIET'
     '';
-  };
 
   strictDeps = true;
 
+  preConfigure = ''
+    appendToVar cmakeFlags -DCMAKE_Swift_COMPILER_TARGET=${stdenv.hostPlatform.swift.triple}
+    appendToVar cmakeFlags -DCMAKE_Swift_FLAGS=-module-cache-path\ "$NIX_BUILD_TOP/module-cache"
+  '';
+
   nativeBuildInputs = [
-    pkg-config
-    swift
-    swiftpm
+    cmake
+    ninja
+    swift'
   ];
 
   buildInputs = [
-    ncurses
-    sqlite
+    indexstore-db
+    swift-argument-parser
+    swift-asn1
+    swift-collections
+    swift-crypto
+    swift-llbuild
+    swift-lmdb
+    swift-syntax-no-toolchain
+    swift-tools-protocols
+    swift-tools-support-core
+    swiftpm
   ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ swift-corelibs-libdispatch ];
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    swift-corelibs-foundation
+    swift-corelibs-libdispatch
+    swift-foundation
+    swift-foundation-icu
+  ];
 
   # Tests crash with `*** bit out of range 0 - FD_SETSIZE on fd_set ***: terminated`
   doCheck = false; # !stdenv.hostPlatform.isDarwin;
diff --git a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/patches/0001-Fix-for-using-swift-corelibs-xctest-on-Darwin.patch b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/patches/0001-Fix-for-using-swift-corelibs-xctest-on-Darwin.patch
index c137baa63833..4b06a82e1634 100644
--- a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/patches/0001-Fix-for-using-swift-corelibs-xctest-on-Darwin.patch
+++ b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/patches/0001-Fix-for-using-swift-corelibs-xctest-on-Darwin.patch
@@ -10,10 +10,10 @@ logic as other platforms to define the base class for performance tests.
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/Sources/SKTestSupport/PerfTestCase.swift b/Sources/SKTestSupport/PerfTestCase.swift
-index ba716c49..5b5cfccc 100644
+index ad08c346..256dea1b 100644
 --- a/Sources/SKTestSupport/PerfTestCase.swift
 +++ b/Sources/SKTestSupport/PerfTestCase.swift
-@@ -23,7 +23,7 @@ open class PerfTestCase: XCTestCase {
+@@ -23,7 +23,7 @@ open class PerfTestCase: SourceKitLSPTestCase {
  
    #if !ENABLE_PERF_TESTS
  
diff --git a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/patches/0002-Load-IndexStore-from-the-store.patch b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/patches/0002-Load-IndexStore-from-the-store.patch
deleted file mode 100644
index 6db9a823c638..000000000000
--- a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/patches/0002-Load-IndexStore-from-the-store.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Sat, 11 Jul 2026 16:07:13 -0400
-Subject: [PATCH 2/2] Load IndexStore from the store
-
----
- Sources/ToolchainRegistry/Toolchain.swift                 | 7 ++-----
- Tests/ToolchainRegistryTests/ToolchainRegistryTests.swift | 7 +------
- 2 files changed, 3 insertions(+), 11 deletions(-)
-
-diff --git a/Sources/ToolchainRegistry/Toolchain.swift b/Sources/ToolchainRegistry/Toolchain.swift
-index f726ebfe..a3a6fb44 100644
---- a/Sources/ToolchainRegistry/Toolchain.swift
-+++ b/Sources/ToolchainRegistry/Toolchain.swift
-@@ -395,11 +395,8 @@ public final class Toolchain: Sendable {
-         foundAny = true
-       }
- 
--      #if os(Windows)
--      let libIndexStorePath = binPath.appending(component: "libIndexStore\(dylibExtension)")
--      #else
--      let libIndexStorePath = libPath.appending(component: "libIndexStore\(dylibExtension)")
--      #endif
-+      let libIndexStorePath = URL(filePath: "@libclang@").appending(components: "lib", "libIndexStore\(dylibExtension)")
-+
-       if FileManager.default.isFile(at: libIndexStorePath) {
-         libIndexStore = libIndexStorePath
-         foundAny = true
-diff --git a/Tests/ToolchainRegistryTests/ToolchainRegistryTests.swift b/Tests/ToolchainRegistryTests/ToolchainRegistryTests.swift
-index 25e07743..b240b53a 100644
---- a/Tests/ToolchainRegistryTests/ToolchainRegistryTests.swift
-+++ b/Tests/ToolchainRegistryTests/ToolchainRegistryTests.swift
-@@ -747,11 +747,6 @@ private func makeToolchain(
-     #endif
-   }
-   if libIndexStore {
--    #if os(Windows)
--    // Windows has a prefix of `lib` on this particular library ...
--    try Data().write(to: binPath.appending(component: "libIndexStore\(dylibSuffix)"))
--    #else
--    try Data().write(to: libPath.appending(component: "libIndexStore\(dylibSuffix)"))
--    #endif
-+    try Data().write(to: URL(filePath: "@libclang@").appending(components: "lib", "libIndexStore\(dylibSuffix)"))
-   }
- }
--- 
-2.54.0
-
diff --git a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/patches/0002-add-missing-libraries.patch b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/patches/0002-add-missing-libraries.patch
new file mode 100644
index 000000000000..7271b3817118
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/patches/0002-add-missing-libraries.patch
@@ -0,0 +1,27 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Fri, 9 Oct 2026 16:15:54 -0400
+Subject: [PATCH 2/2] add-missing-libraries
+
+---
+ Sources/BuildServerIntegration/CMakeLists.txt | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/Sources/BuildServerIntegration/CMakeLists.txt b/Sources/BuildServerIntegration/CMakeLists.txt
+index b3ab347d..4cac13f1 100644
+--- a/Sources/BuildServerIntegration/CMakeLists.txt
++++ b/Sources/BuildServerIntegration/CMakeLists.txt
+@@ -29,6 +29,10 @@ target_link_libraries(BuildServerIntegration PUBLIC
+   SwiftToolsProtocols::LanguageServerProtocol
+   SwiftToolsProtocols::LanguageServerProtocolTransport
+   SwiftToolsProtocols::SKLogging
++  SwiftCollections::DequeModule
++  SwiftCollections::OrderedCollections
++  llbuild
++  llbuildSwift
+   SKOptions
+   LanguageServerProtocolExtensions
+   SourceKitD
+-- 
+2.54.0
+
