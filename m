From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] swiftPackages_ng.sourcekit-lsp: init at 6.2.4
Date: Sun, 30 Aug 2026 03:43:11 +0000
Message-ID: <557896.patch.f7277f257282@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/f7277f257282b82bfecb12424f2324df82b430f7
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/so/sourcekit-lsp/Package.resolved | 195 ++++++++++++++++++
 .../by-name/so/sourcekit-lsp/package.nix      |  96 +++++++++
 ...sing-swift-corelibs-xctest-on-Darwin.patch |  27 +++
 .../0002-Load-IndexStore-from-the-store.patch |  48 +++++
 .../compilers/swift_ng/sources-6.2.json       |   6 +
 5 files changed, 372 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/so/sourcekit-lsp/Package.resolved
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/so/sourcekit-lsp/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/so/sourcekit-lsp/patches/0001-Fix-for-using-swift-corelibs-xctest-on-Darwin.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/so/sourcekit-lsp/patches/0002-Load-IndexStore-from-the-store.patch

diff --git a/pkgs/development/compilers/swift_ng/by-name/so/sourcekit-lsp/Package.resolved b/pkgs/development/compilers/swift_ng/by-name/so/sourcekit-lsp/Package.resolved
new file mode 100644
index 000000000000..f084392f4564
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/so/sourcekit-lsp/Package.resolved
@@ -0,0 +1,195 @@
+{
+  "originHash" : "5f567b0c0cf4b1a211e9fb649f0b00e14f04b8ea55a3c96cc77462e3b6f933be",
+  "pins" : [
+    {
+      "identity" : "indexstore-db",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/swiftlang/indexstore-db.git",
+      "state" : {
+        "branch" : "release/6.2",
+        "revision" : "cf29ef4e5e5243a3b6f518d72c6e527b5290375a"
+      }
+    },
+    {
+      "identity" : "swift-argument-parser",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/apple/swift-argument-parser.git",
+      "state" : {
+        "revision" : "6a52f3251125d74daf04fcbd5e6f08a75d074382",
+        "version" : "1.8.2"
+      }
+    },
+    {
+      "identity" : "swift-asn1",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/apple/swift-asn1.git",
+      "state" : {
+        "revision" : "a9a5efd40eaf558a2bcd48d64b1d1646be686008",
+        "version" : "1.7.1"
+      }
+    },
+    {
+      "identity" : "swift-atomics",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/apple/swift-atomics.git",
+      "state" : {
+        "revision" : "0442cb5a3f98ab802acb777929fdb446bda11a34",
+        "version" : "1.3.1"
+      }
+    },
+    {
+      "identity" : "swift-certificates",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/apple/swift-certificates.git",
+      "state" : {
+        "revision" : "2f797305c1b5b982acaa6005d8a9f970cc4e97ff",
+        "version" : "1.5.0"
+      }
+    },
+    {
+      "identity" : "swift-cmark",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/swiftlang/swift-cmark.git",
+      "state" : {
+        "branch" : "release/6.2",
+        "revision" : "5d9bdaa4228b381639fff09403e39a04926e2dbe"
+      }
+    },
+    {
+      "identity" : "swift-collections",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/apple/swift-collections.git",
+      "state" : {
+        "revision" : "c11818f3cae0780656baa430b49e7f163f08dffd",
+        "version" : "1.1.6"
+      }
+    },
+    {
+      "identity" : "swift-crypto",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/apple/swift-crypto.git",
+      "state" : {
+        "revision" : "629f0b679d0fd0a6ae823d7f750b9ab032c00b80",
+        "version" : "3.0.0"
+      }
+    },
+    {
+      "identity" : "swift-docc",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/swiftlang/swift-docc.git",
+      "state" : {
+        "branch" : "release/6.2",
+        "revision" : "4be8229cd268c2e4d036a848376b290ecbbc4d64"
+      }
+    },
+    {
+      "identity" : "swift-docc-symbolkit",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/swiftlang/swift-docc-symbolkit.git",
+      "state" : {
+        "branch" : "release/6.2",
+        "revision" : "467084cd380d352abcd128b27927ecdc8cb5bae8"
+      }
+    },
+    {
+      "identity" : "swift-driver",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/swiftlang/swift-driver.git",
+      "state" : {
+        "branch" : "release/6.2",
+        "revision" : "aedacc6c1583db4f2989a367e3c41968558a5b8e"
+      }
+    },
+    {
+      "identity" : "swift-format",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/swiftlang/swift-format.git",
+      "state" : {
+        "branch" : "release/6.2",
+        "revision" : "63687c7f450abe1fc96765e2caf173e82ebe780d"
+      }
+    },
+    {
+      "identity" : "swift-llbuild",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/swiftlang/swift-llbuild.git",
+      "state" : {
+        "branch" : "release/6.2",
+        "revision" : "073dff55529d7c4ecbd615ab5f5ac52ae5b380da"
+      }
+    },
+    {
+      "identity" : "swift-lmdb",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/swiftlang/swift-lmdb.git",
+      "state" : {
+        "branch" : "release/6.2",
+        "revision" : "1ad9a2d80b6fcde498c2242f509bd1be7d667ff8"
+      }
+    },
+    {
+      "identity" : "swift-markdown",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/swiftlang/swift-markdown.git",
+      "state" : {
+        "branch" : "release/6.2",
+        "revision" : "9063d10a2ac546227a0f08f3f7b4c6029d2757b1"
+      }
+    },
+    {
+      "identity" : "swift-nio",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/apple/swift-nio.git",
+      "state" : {
+        "revision" : "cd3e1152083706d77b223fb29110e590efcc70c0",
+        "version" : "2.101.2"
+      }
+    },
+    {
+      "identity" : "swift-package-manager",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/swiftlang/swift-package-manager.git",
+      "state" : {
+        "branch" : "release/6.2",
+        "revision" : "215e9f91823d7e44c379fa17bf1eef189438fc24"
+      }
+    },
+    {
+      "identity" : "swift-syntax",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/swiftlang/swift-syntax.git",
+      "state" : {
+        "branch" : "release/6.2",
+        "revision" : "5a87516fc3dddbd23cb76358eb489915ee86b444"
+      }
+    },
+    {
+      "identity" : "swift-system",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/apple/swift-system.git",
+      "state" : {
+        "revision" : "7502b711c92a17741fa625d722b0ccbd595d8ed1",
+        "version" : "1.7.2"
+      }
+    },
+    {
+      "identity" : "swift-toolchain-sqlite",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/swiftlang/swift-toolchain-sqlite",
+      "state" : {
+        "revision" : "05c9f4d17fae1eb586e716e11e5aa52bac464d00",
+        "version" : "1.0.10"
+      }
+    },
+    {
+      "identity" : "swift-tools-support-core",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/swiftlang/swift-tools-support-core.git",
+      "state" : {
+        "branch" : "release/6.2",
+        "revision" : "5a993c8848487c934d53ffceef8e1cad0a241dc1"
+      }
+    }
+  ],
+  "version" : 3
+}
diff --git a/pkgs/development/compilers/swift_ng/by-name/so/sourcekit-lsp/package.nix b/pkgs/development/compilers/swift_ng/by-name/so/sourcekit-lsp/package.nix
new file mode 100644
index 000000000000..3ceac0465b0a
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/so/sourcekit-lsp/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchSwiftPMDeps,
+  llvmPackages,
+  ncurses,
+  pkg-config,
+  replaceVars,
+  sqlite,
+  stdenv,
+  swift,
+  swift-corelibs-libdispatch,
+  swiftpm,
+  swift_release,
+  swift_sources,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sourcekit-lsp";
+  version = swift_release;
+
+  src = fetchFromGitHub {
+    owner = "swiftlang";
+    repo = "sourcekit-lsp";
+    tag = "swift-${finalAttrs.version}-RELEASE";
+    inherit (swift_sources.sourcekit-lsp) hash;
+  };
+
+  patches = [
+    # We can’t use the XCTest framework on Darwin and have to use swift-corelibs-xctest. Patch the `PerfTestCase`
+    # base class to build with it on Darwin.
+    ./patches/0001-Fix-for-using-swift-corelibs-xctest-on-Darwin.patch
+    # SourceKit-LSP tries to load IndexStore from the toolchain, but we want to load it from the store directly instead.
+    (replaceVars ./patches/0002-Load-IndexStore-from-the-store.patch {
+      libclang = lib.getLib llvmPackages.libclang;
+    })
+  ];
+
+  # The SwiftPM patches can’t be included in the swiftpmDeps FOD because they reference store paths.
+  swiftpmPatches = swiftpm.patches;
+
+  postPatch = ''
+    packagesPath=$(readlink -f Packages)
+
+    rm Packages
+    cp -r "$packagesPath" Packages
+    chmod -R u+w Packages/swift-package-manager
+
+    for p in "''${swiftpmPatches[@]}"; do
+      # Don’t apply the backdeploy patch because it creates a link to the Swift toolchain,
+      # which bloats up the SourceKit-LSP closure quite significantly.
+      if ! [[ $p =~ fix-backdeploy-rpath\.patch ]]; then
+        echo "applying patch $p"
+        patch -d Packages/swift-package-manager -p1 < "$p"
+      fi
+    done
+  '';
+
+  swiftpmDeps = fetchSwiftPMDeps {
+    inherit (finalAttrs) pname version src;
+    inherit (swift_sources.sourcekit-lsp.swiftpmDeps) hash;
+
+    # Upstream doesn’t provide `Package.resolved`.
+    postPatch = ''
+      ln -s ${./Package.resolved} Package.resolved
+    '';
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    swift
+    swiftpm
+  ];
+
+  buildInputs = [
+    ncurses
+    sqlite
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ swift-corelibs-libdispatch ];
+
+  # Tests crash with `*** bit out of range 0 - FD_SETSIZE on fd_set ***: terminated`
+  doCheck = false; # !stdenv.hostPlatform.isDarwin;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Language Server Protocol implementation for Swift and C-based languages";
+    mainProgram = "sourcekit-lsp";
+    homepage = "https://github.com/apple/sourcekit-lsp";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.swift ];
+  };
+})
diff --git a/pkgs/development/compilers/swift_ng/by-name/so/sourcekit-lsp/patches/0001-Fix-for-using-swift-corelibs-xctest-on-Darwin.patch b/pkgs/development/compilers/swift_ng/by-name/so/sourcekit-lsp/patches/0001-Fix-for-using-swift-corelibs-xctest-on-Darwin.patch
new file mode 100644
index 000000000000..c137baa63833
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/so/sourcekit-lsp/patches/0001-Fix-for-using-swift-corelibs-xctest-on-Darwin.patch
@@ -0,0 +1,27 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sat, 11 Jul 2026 15:55:24 -0400
+Subject: [PATCH 1/2] Fix for using swift-corelibs-xctest on Darwin
+
+Darwin in Nixpkgs also uses swift-corelibs-xctest, so we need to use the
+logic as other platforms to define the base class for performance tests.
+---
+ Sources/SKTestSupport/PerfTestCase.swift | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/Sources/SKTestSupport/PerfTestCase.swift b/Sources/SKTestSupport/PerfTestCase.swift
+index ba716c49..5b5cfccc 100644
+--- a/Sources/SKTestSupport/PerfTestCase.swift
++++ b/Sources/SKTestSupport/PerfTestCase.swift
+@@ -23,7 +23,7 @@ open class PerfTestCase: XCTestCase {
+ 
+   #if !ENABLE_PERF_TESTS
+ 
+-  #if os(macOS)
++  #if false
+   open override func startMeasuring() {}
+   open override func stopMeasuring() {}
+   open override func measureMetrics(
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/so/sourcekit-lsp/patches/0002-Load-IndexStore-from-the-store.patch b/pkgs/development/compilers/swift_ng/by-name/so/sourcekit-lsp/patches/0002-Load-IndexStore-from-the-store.patch
new file mode 100644
index 000000000000..657f3e2b5d18
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/so/sourcekit-lsp/patches/0002-Load-IndexStore-from-the-store.patch
@@ -0,0 +1,48 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sat, 11 Jul 2026 16:07:13 -0400
+Subject: [PATCH 2/2] Load IndexStore from the store
+
+---
+ Sources/ToolchainRegistry/Toolchain.swift                 | 7 ++-----
+ Tests/ToolchainRegistryTests/ToolchainRegistryTests.swift | 7 +------
+ 2 files changed, 3 insertions(+), 11 deletions(-)
+
+diff --git a/Sources/ToolchainRegistry/Toolchain.swift b/Sources/ToolchainRegistry/Toolchain.swift
+index 41d697bd..008a77af 100644
+--- a/Sources/ToolchainRegistry/Toolchain.swift
++++ b/Sources/ToolchainRegistry/Toolchain.swift
+@@ -330,11 +330,8 @@ public final class Toolchain: Sendable {
+         foundAny = true
+       }
+ 
+-      #if os(Windows)
+-      let libIndexStorePath = binPath.appendingPathComponent("libIndexStore\(dylibExtension)")
+-      #else
+-      let libIndexStorePath = libPath.appendingPathComponent("libIndexStore\(dylibExtension)")
+-      #endif
++      let libIndexStorePath = URL(filePath: "@libclang@").appending(components: "lib", "libIndexStore\(dylibExtension)")
++
+       if FileManager.default.isFile(at: libIndexStorePath) {
+         libIndexStore = libIndexStorePath
+         foundAny = true
+diff --git a/Tests/ToolchainRegistryTests/ToolchainRegistryTests.swift b/Tests/ToolchainRegistryTests/ToolchainRegistryTests.swift
+index 60c4bf10..c8582c7a 100644
+--- a/Tests/ToolchainRegistryTests/ToolchainRegistryTests.swift
++++ b/Tests/ToolchainRegistryTests/ToolchainRegistryTests.swift
+@@ -758,11 +758,6 @@ private func makeToolchain(
+     #endif
+   }
+   if libIndexStore {
+-    #if os(Windows)
+-    // Windows has a prefix of `lib` on this particular library ...
+-    try Data().write(to: binPath.appendingPathComponent("libIndexStore\(dylibSuffix)"))
+-    #else
+-    try Data().write(to: libPath.appendingPathComponent("libIndexStore\(dylibSuffix)"))
+-    #endif
++    try Data().write(to: URL(filePath: "@libclang@").appending(components: "lib", "libIndexStore\(dylibSuffix)"))
+   }
+ }
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/sources-6.2.json b/pkgs/development/compilers/swift_ng/sources-6.2.json
index 3bf0499947c8..9c84185e21fe 100644
--- a/pkgs/development/compilers/swift_ng/sources-6.2.json
+++ b/pkgs/development/compilers/swift_ng/sources-6.2.json
@@ -2,6 +2,12 @@
   "llvm-project": {
     "hash": "sha256-5Nb8rQmk6onrc4wKW/kT38FsYsWTqMBWtsHYZLA/0Po="
   },
+  "sourcekit-lsp": {
+    "hash": "sha256-vDMZJSIeM+oIheeJCEfP0+FAJn+RyNYDDdWrHJDRcyE=",
+    "swiftpmDeps": {
+      "hash": "sha256-xpvXcm2qtCd2xhClbR6BLwmaupSHg1H25uJd7Thgd/4="
+    }
+  },
   "swift": {
     "hash": "sha256-apbBe/TMzq0+1XLkaTOj5NaYzLQ81i+vU+O7VSEJrKo="
   },
