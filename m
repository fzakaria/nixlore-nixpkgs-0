From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/82] swiftPackages.sourcekit-lsp: switch build to CMake
Date: Wed, 14 Oct 2026 12:58:08 +0000
Message-ID: <574002.patch.42aba9228feb@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/42aba9228febdf9a852c81db02cf724cfaaaebce
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/so/sourcekit-lsp/Package.resolved | 204 ------------------
 .../by-name/so/sourcekit-lsp/package.nix      | 134 ++++++++----
 ...sing-swift-corelibs-xctest-on-Darwin.patch |   4 +-
 .../0002-Load-IndexStore-from-the-store.patch |  48 -----
 .../patches/0002-add-missing-libraries.patch  |  27 +++
 pkgs/development/compilers/swift/sources.json |   5 +-
 6 files changed, 121 insertions(+), 301 deletions(-)
 delete mode 100644 pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/Package.resolved
 delete mode 100644 pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/patches/0002-Load-IndexStore-from-the-store.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/patches/0002-add-missing-libraries.patch

diff --git a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/Package.resolved b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/Package.resolved
deleted file mode 100644
index e2e4a73f5e71..000000000000
--- a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/Package.resolved
+++ /dev/null
@@ -1,204 +0,0 @@
-{
-  "originHash" : "fadbd797aec82d3b12c29aec8ad2f63e85f0e7f1fb12b73d79a2ae3351bda3a7",
-  "pins" : [
-    {
-      "identity" : "indexstore-db",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/swiftlang/indexstore-db.git",
-      "state" : {
-        "branch" : "release/6.4.x",
-        "revision" : "64aa0b26913249c4e7c21d351a215fba02702003"
-      }
-    },
-    {
-      "identity" : "swift-argument-parser",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/apple/swift-argument-parser.git",
-      "state" : {
-        "revision" : "6a52f3251125d74daf04fcbd5e6f08a75d074382",
-        "version" : "1.8.2"
-      }
-    },
-    {
-      "identity" : "swift-asn1",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/apple/swift-asn1.git",
-      "state" : {
-        "revision" : "3b6410f7dee09eb33cdd26260c5fd47fda19b0e2",
-        "version" : "1.7.3"
-      }
-    },
-    {
-      "identity" : "swift-atomics",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/apple/swift-atomics.git",
-      "state" : {
-        "revision" : "0442cb5a3f98ab802acb777929fdb446bda11a34",
-        "version" : "1.3.1"
-      }
-    },
-    {
-      "identity" : "swift-certificates",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/apple/swift-certificates.git",
-      "state" : {
-        "branch" : "1.10.1",
-        "revision" : "386001a92200c70fd06217b3ccad58d7226edb84"
-      }
-    },
-    {
-      "identity" : "swift-cmark",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/swiftlang/swift-cmark.git",
-      "state" : {
-        "branch" : "release/6.4.x",
-        "revision" : "08ddb528923cc1a6527e02b7a1aee9e516ca749a"
-      }
-    },
-    {
-      "identity" : "swift-collections",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/apple/swift-collections.git",
-      "state" : {
-        "branch" : "1.1.6",
-        "revision" : "c11818f3cae0780656baa430b49e7f163f08dffd"
-      }
-    },
-    {
-      "identity" : "swift-crypto",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/apple/swift-crypto.git",
-      "state" : {
-        "branch" : "3.12.5",
-        "revision" : "d79c573e1b400d670ed12c0cb29d33f2c0f5ab70"
-      }
-    },
-    {
-      "identity" : "swift-docc",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/swiftlang/swift-docc.git",
-      "state" : {
-        "branch" : "release/6.4.x",
-        "revision" : "01838b69867dc86756977e806641f72b4a2b2777"
-      }
-    },
-    {
-      "identity" : "swift-docc-symbolkit",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/swiftlang/swift-docc-symbolkit.git",
-      "state" : {
-        "branch" : "release/6.4.x",
-        "revision" : "247b6cb036de3eefac9b4715799cd87f49dff20a"
-      }
-    },
-    {
-      "identity" : "swift-driver",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/swiftlang/swift-driver.git",
-      "state" : {
-        "branch" : "release/6.4.x",
-        "revision" : "174567a5681a9a949bcd52f821deb8fa65105434"
-      }
-    },
-    {
-      "identity" : "swift-format",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/swiftlang/swift-format.git",
-      "state" : {
-        "branch" : "release/6.4.x",
-        "revision" : "8b3b1365e8691e233146bda57e5100eb50eb53ea"
-      }
-    },
-    {
-      "identity" : "swift-llbuild",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/swiftlang/swift-llbuild.git",
-      "state" : {
-        "branch" : "release/6.4.x",
-        "revision" : "ab6421207b9e4971c94e97c5832a3d8a4cae9092"
-      }
-    },
-    {
-      "identity" : "swift-lmdb",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/swiftlang/swift-lmdb.git",
-      "state" : {
-        "branch" : "release/6.4.x",
-        "revision" : "a4bc87807721c1fd114bf35464457e2db0d0e6c0"
-      }
-    },
-    {
-      "identity" : "swift-markdown",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/swiftlang/swift-markdown.git",
-      "state" : {
-        "branch" : "release/6.4.x",
-        "revision" : "bc55d614bc8608d74cdc18d3aa6413bd8661e444"
-      }
-    },
-    {
-      "identity" : "swift-nio",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/apple/swift-nio.git",
-      "state" : {
-        "revision" : "6db9d9abd92ad7399b8a564cafbb87d3507245fa",
-        "version" : "2.104.0"
-      }
-    },
-    {
-      "identity" : "swift-package-manager",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/swiftlang/swift-package-manager.git",
-      "state" : {
-        "branch" : "release/6.4.x",
-        "revision" : "34946f99d3b71771c8ceb53d214ca3579d4daa5c"
-      }
-    },
-    {
-      "identity" : "swift-syntax",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/swiftlang/swift-syntax.git",
-      "state" : {
-        "branch" : "release/6.4.x",
-        "revision" : "050f1a346fbbac0ca2cfb15a95274f7bd1cf0ccf"
-      }
-    },
-    {
-      "identity" : "swift-system",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/apple/swift-system.git",
-      "state" : {
-        "branch" : "1.5.0",
-        "revision" : "61e4ca4b81b9e09e2ec863b00c340eb13497dac6"
-      }
-    },
-    {
-      "identity" : "swift-toolchain-sqlite",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/swiftlang/swift-toolchain-sqlite.git",
-      "state" : {
-        "branch" : "1.0.9",
-        "revision" : "c0ecc1e0fd1b4fbc38db1efa6113bc12c2a4e559"
-      }
-    },
-    {
-      "identity" : "swift-tools-protocols",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/swiftlang/swift-tools-protocols.git",
-      "state" : {
-        "branch" : "release/6.4.x",
-        "revision" : "4345e69c5572ec3d1f737fba90bca024b32da5cf"
-      }
-    },
-    {
-      "identity" : "swift-tools-support-core",
-      "kind" : "remoteSourceControl",
-      "location" : "https://github.com/swiftlang/swift-tools-support-core.git",
-      "state" : {
-        "branch" : "release/6.4.x",
-        "revision" : "d45c8b38d2824498b7863d3d5f0227937a53c177"
-      }
-    }
-  ],
-  "version" : 3
-}
diff --git a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix
index 3ceac0465b0a..002f231f1707 100644
--- a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix
+++ b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix
@@ -1,20 +1,57 @@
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
+  rpaths = [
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
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    swift-corelibs-foundation
+    swift-corelibs-libdispatch
+    swift-foundation
+    swift-foundation-icu
+  ];
+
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
@@ -30,59 +67,70 @@ stdenv.mkDerivation (finalAttrs: {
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
+        --replace-fail QUIET REQUIRED
 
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
 
+  postInstall =
+    # Add missing rpaths.
+    lib.optionalString stdenv.hostPlatform.isElf ''
+      for output in "''${outputs[@]}"; do
+        while IFS= read -d "" f; do
+          if isELF "$f"; then
+            patchelf --add-rpath ${lib.escapeShellArg (lib.makeLibraryPath rpaths)} "$f"
+          fi
+        done < <(find "$output" -type f -print0)
+      done
+    '';
+
   __structuredAttrs = true;
 
   meta = {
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
diff --git a/pkgs/development/compilers/swift/sources.json b/pkgs/development/compilers/swift/sources.json
index d1e4fd8847e8..5ae4313c39e2 100644
--- a/pkgs/development/compilers/swift/sources.json
+++ b/pkgs/development/compilers/swift/sources.json
@@ -6,10 +6,7 @@
     "hash": "sha256-EzSgVCdEYtrrC9fjqUVu4ALp8FmtwgLfLzL/pMQKb/4="
   },
   "sourcekit-lsp": {
-    "hash": "sha256-/uAkOzNRRFkUC+qYntBytcEcWWBEpH5hsko0LR3Skhs=",
-    "swiftpmDeps": {
-      "hash": "sha256-p12/b/OR+etd7W22ERxkyxCuSEKTifRrYzPEKhj2BN8="
-    }
+    "hash": "sha256-/uAkOzNRRFkUC+qYntBytcEcWWBEpH5hsko0LR3Skhs="
   },
   "swift": {
     "hash": "sha256-X3jFUJiASISZmqVR1aiHF0nDL15fiIupsIUMjOTtBCM="
