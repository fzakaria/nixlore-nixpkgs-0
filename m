From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/82] swift: 6.3.3 -> 6.4.0
Date: Wed, 14 Oct 2026 12:57:58 +0000
Message-ID: <574002.patch.28ab7fcc850c@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/28ab7fcc850c655702c89da569858aa6a9707c11
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.swift.org/blog/swift-6.4-released/
---
 .../swift/by-name/ll/llvmPackages/package.nix |  16 ++-
 .../llvm/backport-darwin-triple-parsing.patch |  19 +++
 .../llvm/backport-darwin-triple-parsing.patch |   0
 ...correct-std-template-specializations.patch |   0
 .../llvm/backport-darwin-triple-parsing.patch |  19 ---
 .../by-name/so/sourcekit-lsp/Package.resolved |  62 ++++-----
 .../swift/by-name/sw/swift-build/package.nix  |  15 ++
 .../patches/0001-replace-impure-paths.patch   | 122 ++++++++++------
 .../0002-treat-nixpkgs-sdk-as-xcode.patch     |  37 +++--
 .../patches/0003-find-bundles-in-store.patch  |   2 +-
 ...Swift-Build-find-things-in-the-store.patch |  57 ++++++++
 ...ting-macros-in-the-Nixpkgs-toolchain.patch |  39 ++++++
 ...est-from-swift-corelibs-xctest-even-.patch |  37 +++++
 .../patches/6.3/0001-gnu-install-dirs.patch   |  55 --------
 .../patches/6.3/default.nix                   |   7 -
 .../patches/6.4/0001-gnu-install-dirs.patch   |  55 ++++++++
 .../patches/6.4/default.nix                   |   7 +
 .../patches/disable-DocCHTMLTests.patch       |  10 +-
 .../by-name/sw/swift-format/Package.resolved  |  14 +-
 .../files/SwiftFoundationICUConfig.cmake      |   5 -
 .../files/_FoundationICUConfig.cmake          |   7 +
 .../sw/swift-foundation-icu/package.nix       |   4 +-
 .../0002-Devendor-SwiftFoundationICU.patch    |   2 +-
 .../0002-Devendor-SwiftFoundationICU.patch    |  48 -------
 .../swift-foundation/patches/6.3/default.nix  |   8 --
 .../0002-Devendor-SwiftFoundationICU.patch    |  48 +++++++
 .../6.4/0003-Add-missing-imports.patch        |  82 +++++++++++
 .../swift-foundation/patches/6.4/default.nix  |   8 ++
 .../patches/6.3/0001-gnu-install-dirs.patch   |  61 --------
 .../sw/swift-llbuild/patches/6.3/default.nix  |   3 -
 .../patches/6.4/0001-gnu-install-dirs.patch   |  61 ++++++++
 .../sw/swift-llbuild/patches/6.4/default.nix  |   3 +
 .../by-name/sw/swift-testing/package.nix      |   9 ++
 .../patches/0001-gnu-install-dirs.patch       |   2 +-
 .../sw/swift-tools-protocols/package.nix      |   8 +-
 .../swift/by-name/sw/swift/package.nix        |   7 +-
 .../swift/by-name/sw/swiftc/package.nix       |   7 +-
 .../by-name/sw/swiftc/patches/6.2/default.nix |   4 -
 .../by-name/sw/swiftc/patches/6.3/default.nix |  36 -----
 ...dlib-flags-from-the-wrapped-compiler.patch | 131 ++++++++++++++++++
 .../6.4/0006-use-nixpkgs-libdispatch.patch    |  83 +++++++++++
 ...lity-checking-when-building-the-Runt.patch |  31 +++++
 ...fferentiation-module-build-on-Darwin.patch |  41 ++++++
 .../by-name/sw/swiftc/patches/6.4/default.nix |  38 +++++
 .../swift/by-name/sw/swiftpm/package.nix      |  12 +-
 .../0002-darwin-swift-corelibs-xctest.patch   | 102 --------------
 .../patches/0004-fix-backdeploy-rpath.patch   |  56 --------
 .../patches/0009-add-missing-libraries.patch  |  10 +-
 ...ftPM-find-the-toolchain-in-the-store.patch |  57 ++++++++
 pkgs/development/compilers/swift/sources.json |  49 ++++---
 .../development/compilers/swift/swift-version |   2 +-
 51 files changed, 1037 insertions(+), 561 deletions(-)
 create mode 100644 pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/19/llvm/backport-darwin-triple-parsing.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/llvm/backport-darwin-triple-parsing.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/llvm/get-rid-of-incorrect-std-template-specializations.patch
 delete mode 100644 pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/llvm/backport-darwin-triple-parsing.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0004-Help-Swift-Build-find-things-in-the-store.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0005-Locate-Swift-Testing-macros-in-the-Nixpkgs-toolchain.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0006-Link-against-XCTest-from-swift-corelibs-xctest-even-.patch
 delete mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.3/0001-gnu-install-dirs.patch
 delete mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.3/default.nix
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.4/0001-gnu-install-dirs.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.4/default.nix
 delete mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-foundation-icu/files/SwiftFoundationICUConfig.cmake
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-foundation-icu/files/_FoundationICUConfig.cmake
 delete mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.3/0002-Devendor-SwiftFoundationICU.patch
 delete mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.3/default.nix
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.4/0002-Devendor-SwiftFoundationICU.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.4/0003-Add-missing-imports.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.4/default.nix
 delete mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-llbuild/patches/6.3/0001-gnu-install-dirs.patch
 delete mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-llbuild/patches/6.3/default.nix
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-llbuild/patches/6.4/0001-gnu-install-dirs.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-llbuild/patches/6.4/default.nix
 delete mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.3/default.nix
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0006-use-nixpkgs-libdispatch.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0008-Disable-availability-checking-when-building-the-Runt.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0009-Fix-_Differentiation-module-build-on-Darwin.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/default.nix
 delete mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0002-darwin-swift-corelibs-xctest.patch
 delete mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0004-fix-backdeploy-rpath.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0013-Help-SwiftPM-find-the-toolchain-in-the-store.patch

diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
index d3f633ac7222..9e7f80e4b4c2 100644
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
@@ -29,7 +29,17 @@ let
     # The patch needs slightly tweaked to apply to Swift’s LLDB fork.
     "lldb/backport-ParseTrieEntries-fixes.patch" = [ { path = ./patches; } ];
     # Update backport of the Darwin triple changes for macOS 27.
-    "llvm/backport-darwin-triple-parsing.patch" = [ { path = ./patches; } ];
+    "llvm/backport-darwin-triple-parsing.patch" = [
+      {
+        before = "21";
+        path = ./patches/19;
+      }
+      # This is an empty patch because Swift’s LLVM 21 fork already has this change.
+      {
+        after = "21";
+        path = ./patches/21;
+      }
+    ];
     # Backport support for arm64e.x1, the new cpu subtype for A20 and M6
     "llvm/backport-minimal-arm64e_x1-support.patch" = [
       {
@@ -52,11 +62,13 @@ let
           llvmPackages = llvmPackages_19;
           patchOverrides = basePatchOverrides;
         };
-        "6.3.3" = {
+        "6.4.0" = {
           swiftLlvmVersion = "21.0.0"; # From https://github.com/swiftlang/swift/blob/swift-$swiftVersion-RELEASE/utils/build_swift/build_swift/defaults.py#L51
           llvmVersion = "21.1.6"; # From https://github.com/swiftlang/llvm-project/blob/swift-$swiftVersion-RELEASE/cmake/Modules/LLVMVersion.cmake
           llvmPackages = llvmPackages_21;
           patchOverrides = basePatchOverrides // {
+            # This is an empty patch because Swift’s LLVM fork already has this change.
+            "llvm/get-rid-of-incorrect-std-template-specializations.patch" = [ { path = ./patches/21; } ];
             # Swift’s LLVM fork needs to use `sys::path::make_absolute` instead of `sys::fs::make_absolute`.
             "llvm/gnu-install-dirs.patch" = [ { path = ./patches/21; } ];
             # This is an empty patch because Swift’s LLVM fork already has this change.
diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/19/llvm/backport-darwin-triple-parsing.patch b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/19/llvm/backport-darwin-triple-parsing.patch
new file mode 100644
index 000000000000..e8965369cc56
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/19/llvm/backport-darwin-triple-parsing.patch
@@ -0,0 +1,19 @@
+diff --git a/lib/TargetParser/Triple.cpp b/lib/TargetParser/Triple.cpp
+index 53922e7586..665e1e1d62 100644
+--- a/lib/TargetParser/Triple.cpp
++++ b/lib/TargetParser/Triple.cpp
+@@ -1398,9 +1398,12 @@
+     } else if (Version.getMajor() < 25) {
+       // darwin20-24 corresponds to macOS 11-15.
+       Version = VersionTuple(11 + Version.getMajor() - 20);
+-    } else {
+-      // darwin25 corresponds with macOS26+.
++    } else if ((Version.getMajor() == 25) || (Version.getMajor() == 26)) {
++      // darwin25-26 corresponds to macOS 26-27.
+       Version = VersionTuple(Version.getMajor() + 1);
++    } else {
++      // Starting with darwin27, it naturally corresponds to the same macOS
++      // version.
+     }
+     break;
+   case MacOSX:
diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/llvm/backport-darwin-triple-parsing.patch b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/llvm/backport-darwin-triple-parsing.patch
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/llvm/get-rid-of-incorrect-std-template-specializations.patch b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/llvm/get-rid-of-incorrect-std-template-specializations.patch
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/llvm/backport-darwin-triple-parsing.patch b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/llvm/backport-darwin-triple-parsing.patch
deleted file mode 100644
index e8965369cc56..000000000000
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/llvm/backport-darwin-triple-parsing.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/lib/TargetParser/Triple.cpp b/lib/TargetParser/Triple.cpp
-index 53922e7586..665e1e1d62 100644
---- a/lib/TargetParser/Triple.cpp
-+++ b/lib/TargetParser/Triple.cpp
-@@ -1398,9 +1398,12 @@
-     } else if (Version.getMajor() < 25) {
-       // darwin20-24 corresponds to macOS 11-15.
-       Version = VersionTuple(11 + Version.getMajor() - 20);
--    } else {
--      // darwin25 corresponds with macOS26+.
-+    } else if ((Version.getMajor() == 25) || (Version.getMajor() == 26)) {
-+      // darwin25-26 corresponds to macOS 26-27.
-       Version = VersionTuple(Version.getMajor() + 1);
-+    } else {
-+      // Starting with darwin27, it naturally corresponds to the same macOS
-+      // version.
-     }
-     break;
-   case MacOSX:
diff --git a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/Package.resolved b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/Package.resolved
index bb5e1a2fa584..e2e4a73f5e71 100644
--- a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/Package.resolved
+++ b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/Package.resolved
@@ -1,13 +1,13 @@
 {
-  "originHash" : "b58ae896243a3a46da20f874853ae8db67bfc6fbd93d54c9607f4ffa3ff1d020",
+  "originHash" : "fadbd797aec82d3b12c29aec8ad2f63e85f0e7f1fb12b73d79a2ae3351bda3a7",
   "pins" : [
     {
       "identity" : "indexstore-db",
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/swiftlang/indexstore-db.git",
       "state" : {
-        "branch" : "release/6.3",
-        "revision" : "003ac41513ba291f10ff1a0147ae68588914668d"
+        "branch" : "release/6.4.x",
+        "revision" : "64aa0b26913249c4e7c21d351a215fba02702003"
       }
     },
     {
@@ -51,8 +51,8 @@
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/swiftlang/swift-cmark.git",
       "state" : {
-        "branch" : "gfm",
-        "revision" : "0c8947bbd58c491c54aae114aca40621cddc8357"
+        "branch" : "release/6.4.x",
+        "revision" : "08ddb528923cc1a6527e02b7a1aee9e516ca749a"
       }
     },
     {
@@ -78,8 +78,8 @@
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/swiftlang/swift-docc.git",
       "state" : {
-        "branch" : "release/6.3",
-        "revision" : "4c926bd9bd9038212a63f85978dab7825accb16d"
+        "branch" : "release/6.4.x",
+        "revision" : "01838b69867dc86756977e806641f72b4a2b2777"
       }
     },
     {
@@ -87,8 +87,8 @@
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/swiftlang/swift-docc-symbolkit.git",
       "state" : {
-        "branch" : "release/6.3",
-        "revision" : "89e737aca30bd42a9f7e114e609884267ea6aabe"
+        "branch" : "release/6.4.x",
+        "revision" : "247b6cb036de3eefac9b4715799cd87f49dff20a"
       }
     },
     {
@@ -96,8 +96,8 @@
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/swiftlang/swift-driver.git",
       "state" : {
-        "branch" : "release/6.3",
-        "revision" : "7d6b844f0c2497a997770a11536598b187066be9"
+        "branch" : "release/6.4.x",
+        "revision" : "174567a5681a9a949bcd52f821deb8fa65105434"
       }
     },
     {
@@ -105,8 +105,8 @@
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/swiftlang/swift-format.git",
       "state" : {
-        "branch" : "release/6.3",
-        "revision" : "2e80d506509d17bec8d459752a57bb05039e100d"
+        "branch" : "release/6.4.x",
+        "revision" : "8b3b1365e8691e233146bda57e5100eb50eb53ea"
       }
     },
     {
@@ -114,8 +114,8 @@
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/swiftlang/swift-llbuild.git",
       "state" : {
-        "branch" : "release/6.3",
-        "revision" : "e38525ae3519021f014ad91e7bf86e7ae86044f5"
+        "branch" : "release/6.4.x",
+        "revision" : "ab6421207b9e4971c94e97c5832a3d8a4cae9092"
       }
     },
     {
@@ -123,8 +123,8 @@
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/swiftlang/swift-lmdb.git",
       "state" : {
-        "branch" : "release/6.3",
-        "revision" : "1ad9a2d80b6fcde498c2242f509bd1be7d667ff8"
+        "branch" : "release/6.4.x",
+        "revision" : "a4bc87807721c1fd114bf35464457e2db0d0e6c0"
       }
     },
     {
@@ -132,8 +132,8 @@
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/swiftlang/swift-markdown.git",
       "state" : {
-        "branch" : "release/6.3",
-        "revision" : "de3e245b6044386b623ecce11d1ccb5fe766e3db"
+        "branch" : "release/6.4.x",
+        "revision" : "bc55d614bc8608d74cdc18d3aa6413bd8661e444"
       }
     },
     {
@@ -141,8 +141,8 @@
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/apple/swift-nio.git",
       "state" : {
-        "revision" : "21de5f08c1a166a6dd293d0e587ad977bf8dac5d",
-        "version" : "2.103.0"
+        "revision" : "6db9d9abd92ad7399b8a564cafbb87d3507245fa",
+        "version" : "2.104.0"
       }
     },
     {
@@ -150,8 +150,8 @@
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/swiftlang/swift-package-manager.git",
       "state" : {
-        "branch" : "release/6.3",
-        "revision" : "f096e728bff0aa5449b0fcf7ab4619472d968e1c"
+        "branch" : "release/6.4.x",
+        "revision" : "34946f99d3b71771c8ceb53d214ca3579d4daa5c"
       }
     },
     {
@@ -159,8 +159,8 @@
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/swiftlang/swift-syntax.git",
       "state" : {
-        "branch" : "release/6.3",
-        "revision" : "79e4b74a295b6eb74a8b585e3a39d29e70c1dbd1"
+        "branch" : "release/6.4.x",
+        "revision" : "050f1a346fbbac0ca2cfb15a95274f7bd1cf0ccf"
       }
     },
     {
@@ -177,8 +177,8 @@
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/swiftlang/swift-toolchain-sqlite.git",
       "state" : {
-        "branch" : "1.0.7",
-        "revision" : "b45b80b943e88db3cb8ddea798fa3fa9912375ff"
+        "branch" : "1.0.9",
+        "revision" : "c0ecc1e0fd1b4fbc38db1efa6113bc12c2a4e559"
       }
     },
     {
@@ -186,8 +186,8 @@
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/swiftlang/swift-tools-protocols.git",
       "state" : {
-        "revision" : "f86b413a803761408e5e718912c46d75a340801b",
-        "version" : "0.0.9"
+        "branch" : "release/6.4.x",
+        "revision" : "4345e69c5572ec3d1f737fba90bca024b32da5cf"
       }
     },
     {
@@ -195,8 +195,8 @@
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/swiftlang/swift-tools-support-core.git",
       "state" : {
-        "branch" : "release/6.3",
-        "revision" : "44be92e627f754f593ca99f1b0c982e389e9bb20"
+        "branch" : "release/6.4.x",
+        "revision" : "d45c8b38d2824498b7863d3d5f0227937a53c177"
       }
     }
   ],
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
index 3f29008aa839..64a59472a503 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
@@ -9,6 +9,7 @@
   gnumake,
   gnused,
   iconv,
+  libtapi,
   llvmPackages,
   ninja,
   replaceVars,
@@ -16,6 +17,7 @@
   stdenv,
   swift,
   swift-argument-parser,
+  swift-corelibs-xctest,
   swift-driver,
   swift-llbuild,
   swift-system,
@@ -66,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
       inherit gnused;
       inherit iconv;
       inherit what;
+      tapi = lib.getBin libtapi;
     })
     # Swift Build checks whether the SDK is Xcode by looking at the `DEVELOPER_DIR` path for Xcode.
     # Have it treat store paths as being Xcode SDKs so that the nixpkgs SDK is treated as a Darwin platform.
@@ -74,6 +77,18 @@ stdenv.mkDerivation (finalAttrs: {
     })
     # Don’t look in the build directory for bundles. Look only in the store.
     ./patches/0003-find-bundles-in-store.patch
+    # Swift Build makes assumptions about the layout of the toolchain (e.g., that paths begin with `usr`) that
+    # are not true for the toolchain Nixpkgs.
+    (replaceVars ./patches/0004-Help-Swift-Build-find-things-in-the-store.patch {
+      store-dir = builtins.storeDir;
+    })
+    # Swift Build expects to find the testing macros in the toolchain path starting at `usr/lib/swift/host/testing`,
+    # but the Nixpkgs toolchain installs them to `lib/swift/host/testing`.
+    ./patches/0005-Locate-Swift-Testing-macros-in-the-Nixpkgs-toolchain.patch
+    # We don’t have the XCTest frameworks from Xcode on Darwin, so link against what we do have.
+    (replaceVars ./patches/0006-Link-against-XCTest-from-swift-corelibs-xctest-even-.patch {
+      inherit swift-corelibs-xctest;
+    })
   ];
 
   # FIXME: Make this a patch
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch
index 731638480524..e00742367af3 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch
@@ -1,7 +1,7 @@
 From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
 From: Randy Eckenrode <randy@largeandhighquality.com>
 Date: Tue, 9 Dec 2025 20:57:45 -0500
-Subject: [PATCH 1/3] replace-impure-paths
+Subject: [PATCH 1/6] replace-impure-paths
 
 ---
  Plugins/run-xcodebuild/run-xcodebuild.swift          |  2 +-
@@ -11,7 +11,9 @@ Subject: [PATCH 1/3] replace-impure-paths
  .../SpecImplementations/CommandLineToolSpec.swift    |  2 +-
  .../SWBCore/SpecImplementations/Tools/CodeSign.swift |  2 +-
  .../SpecImplementations/Tools/MkdirTool.swift        |  2 +-
+ .../SpecImplementations/Tools/SwiftStdLibTool.swift  |  2 +-
  .../SpecImplementations/Tools/SymlinkTool.swift      |  2 +-
+ .../SpecImplementations/Tools/TAPITools.swift        |  2 +-
  .../SpecImplementations/Tools/TouchTool.swift        |  2 +-
  Sources/SWBCore/Specs/CoreBuildSystem.xcspec         |  2 +-
  Sources/SWBCore/Specs/NativeBuildSystem.xcspec       | 12 ++++++------
@@ -21,7 +23,7 @@ Subject: [PATCH 1/3] replace-impure-paths
  Sources/SWBTaskExecution/BuildDescription.swift      |  4 ++--
  .../TaskActions/CopyTiffTaskAction.swift             |  2 +-
  .../TaskActions/EmbedSwiftStdLibTaskAction.swift     |  2 +-
- Sources/SWBTestSupport/CoreBasedTests.swift          |  6 +++---
+ Sources/SWBTestSupport/CoreBasedTests.swift          | 10 ++++++----
  Sources/SWBTestSupport/FSUtilities.swift             |  4 ++--
  Sources/SWBTestSupport/LibraryGeneration.swift       |  8 ++++----
  Sources/SWBTestSupport/TestWorkspaces.swift          |  4 ++--
@@ -30,7 +32,7 @@ Subject: [PATCH 1/3] replace-impure-paths
  Sources/SWBUtil/PbxCp.swift                          | 12 ++++++------
  Sources/SWBUtil/Signatures.swift                     |  2 +-
  .../CoreQualificationTester.swift                    |  2 +-
- 26 files changed, 45 insertions(+), 45 deletions(-)
+ 28 files changed, 50 insertions(+), 48 deletions(-)
 
 diff --git a/Plugins/run-xcodebuild/run-xcodebuild.swift b/Plugins/run-xcodebuild/run-xcodebuild.swift
 index 710a84a2..c83982de 100644
@@ -46,10 +48,10 @@ index 710a84a2..c83982de 100644
          process.environment = ProcessInfo.processInfo.environment.merging(["XCBBUILDSERVICE_PATH": buildServiceURL.path()]) { _, new in new }
          try await process.run()
 diff --git a/Sources/SWBBuildService/Messages.swift b/Sources/SWBBuildService/Messages.swift
-index 4f2e6ad2..4861cd88 100644
+index 95e12252..2dc30804 100644
 --- a/Sources/SWBBuildService/Messages.swift
 +++ b/Sources/SWBBuildService/Messages.swift
-@@ -190,7 +190,7 @@ extension SetSessionWorkspaceContainerPathRequest: PIFProvidingRequest {
+@@ -209,7 +209,7 @@ extension SetSessionWorkspaceContainerPathRequest: PIFProvidingRequest {
              try fs.createDirectory(dir, recursive: true)
              let pifPath = dir.join(Foundation.UUID().description + ".json")
              let argument = isProject ? "-project" : "-workspace"
@@ -59,7 +61,7 @@ index 4f2e6ad2..4861cd88 100644
                  throw StubError.error("Could not dump PIF for '\(path.str)': \(String(decoding: result.stderr, as: UTF8.self))")
              }
 diff --git a/Sources/SWBCore/BuildRuleSet.swift b/Sources/SWBCore/BuildRuleSet.swift
-index a9aef7c2..329f5c5f 100644
+index a9aef7c2..aaccb69f 100644
 --- a/Sources/SWBCore/BuildRuleSet.swift
 +++ b/Sources/SWBCore/BuildRuleSet.swift
 @@ -160,7 +160,7 @@ extension Core {
@@ -72,23 +74,23 @@ index a9aef7c2..329f5c5f 100644
          let condition: any BuildRuleCondition
          switch inputSpecifier {
 diff --git a/Sources/SWBCore/SDKRegistry.swift b/Sources/SWBCore/SDKRegistry.swift
-index 5fb5a318..2abebfbe 100644
+index 8cdff643..b4c7688a 100644
 --- a/Sources/SWBCore/SDKRegistry.swift
 +++ b/Sources/SWBCore/SDKRegistry.swift
-@@ -1099,7 +1099,7 @@ public final class SDKRegistry: SDKRegistryLookup, CustomStringConvertible, Send
-                 "GENERATE_TEXT_BASED_STUBS": "NO",
-                 "GENERATE_INTERMEDIATE_TEXT_BASED_STUBS": "NO",
+@@ -1108,7 +1108,7 @@ public final class SDKRegistry: SDKRegistryLookup, CustomStringConvertible, Send
+             "GENERATE_TEXT_BASED_STUBS": "NO",
+             "GENERATE_INTERMEDIATE_TEXT_BASED_STUBS": "NO",
  
--                "CHOWN": "/usr/bin/chown",
-+                "CHOWN": "@coreutils@/bin/chown",
+-            "CHOWN": "/usr/bin/chown",
++            "CHOWN": "@coreutils@/bin/chown",
  
-                 // TODO are these going to be appropriate for all kinds of SDK's?
-                 // SwiftSDK _could_ have tool entries for these, so use them if they are available
+             // TODO are these going to be appropriate for all kinds of SDK's?
+             // SwiftSDK _could_ have tool entries for these, so use them if they are available
 diff --git a/Sources/SWBCore/SpecImplementations/CommandLineToolSpec.swift b/Sources/SWBCore/SpecImplementations/CommandLineToolSpec.swift
-index cee454e4..23050d4e 100644
+index e0a588af..21c35be7 100644
 --- a/Sources/SWBCore/SpecImplementations/CommandLineToolSpec.swift
 +++ b/Sources/SWBCore/SpecImplementations/CommandLineToolSpec.swift
-@@ -246,7 +246,7 @@ extension DiscoveredCommandLineToolSpecInfo {
+@@ -253,7 +253,7 @@ extension DiscoveredCommandLineToolSpecInfo {
          if !toolPath.isAbsolute {
              throw StubError.error("\(toolPath.str) is not absolute")
          }
@@ -96,7 +98,7 @@ index cee454e4..23050d4e 100644
 +        return try await producer.discoveredCommandLineToolSpecInfo(delegate, toolPath.basename, ["@what@/bin/what", "-q", toolPath.str]) { executionResult in
              let outputString = String(decoding: executionResult.stdout, as: UTF8.self).trimmingCharacters(in: .whitespacesAndNewlines)
              let lines = Set(outputString.split(separator: "\n").map(String.init)) // version info is printed once per architecture slice, but we never expect them to differ
-             return try construct(AppleGenericVersionInfo(string: lines.only ?? outputString))
+             let versionInfo: AppleGenericVersionInfo
 diff --git a/Sources/SWBCore/SpecImplementations/Tools/CodeSign.swift b/Sources/SWBCore/SpecImplementations/Tools/CodeSign.swift
 index 8f0dd409..c80d1899 100644
 --- a/Sources/SWBCore/SpecImplementations/Tools/CodeSign.swift
@@ -123,6 +125,19 @@ index 78feb6d3..8f4a1914 100644
              environment: EnvironmentBindings(),
              workingDirectory: cbc.producer.defaultWorkingDirectory,
              inputs: [], outputs: outputs, action: nil,
+diff --git a/Sources/SWBCore/SpecImplementations/Tools/SwiftStdLibTool.swift b/Sources/SWBCore/SpecImplementations/Tools/SwiftStdLibTool.swift
+index 985a6988..f6e674a8 100644
+--- a/Sources/SWBCore/SpecImplementations/Tools/SwiftStdLibTool.swift
++++ b/Sources/SWBCore/SpecImplementations/Tools/SwiftStdLibTool.swift
+@@ -54,7 +54,7 @@ public final class SwiftStdLibToolSpec : GenericCommandLineToolSpec, SpecIdentif
+ 
+         // Bitcode is no longer supported, but some old libraries may contain bitcode, so we continue to strip it when directed.
+         if commandLine.contains("--strip-bitcode") {
+-            if let bitcodeStripToolPath = cbc.producer.toolchains.lazy.compactMap({ $0.executableSearchPaths.lookup(Path("bitcode_strip")) }).first {
++            if let bitcodeStripToolPath = cbc.producer.toolchains.lazy.compactMap({ $0.executableSearchPaths.lookup(Path("@llvm@/bin/llvm-bitcode-strip")) }).first {
+                 commandLine.append(contentsOf: ["--strip-bitcode-tool", bitcodeStripToolPath.str])
+             }
+         }
 diff --git a/Sources/SWBCore/SpecImplementations/Tools/SymlinkTool.swift b/Sources/SWBCore/SpecImplementations/Tools/SymlinkTool.swift
 index 0d889a54..47c0e4cb 100644
 --- a/Sources/SWBCore/SpecImplementations/Tools/SymlinkTool.swift
@@ -136,6 +151,18 @@ index 0d889a54..47c0e4cb 100644
          delegate.createTask(
              type: self, ruleInfo: ["SymLink", outputPath.str, toPath],
              commandLine: commandLine, environment: environmentFromSpec(cbc, delegate),
+diff --git a/Sources/SWBCore/SpecImplementations/Tools/TAPITools.swift b/Sources/SWBCore/SpecImplementations/Tools/TAPITools.swift
+index 2dfab03f..cbf1635d 100644
+--- a/Sources/SWBCore/SpecImplementations/Tools/TAPITools.swift
++++ b/Sources/SWBCore/SpecImplementations/Tools/TAPITools.swift
+@@ -214,6 +214,6 @@ public func discoveredTAPIToolInfo(_ producer: any CommandProducer, _ delegate:
+ 
+ extension MacroEvaluationScope {
+     func tapiExecutablePath(lookup: ((MacroDeclaration) -> MacroExpression?)? = nil) -> String {
+-        return evaluate(BuiltinMacros.TAPI_EXEC, lookup: lookup, default: "tapi").str
++        return evaluate(BuiltinMacros.TAPI_EXEC, lookup: lookup, default: "@tapi@/bin/tapi").str
+     }
+ }
 diff --git a/Sources/SWBCore/SpecImplementations/Tools/TouchTool.swift b/Sources/SWBCore/SpecImplementations/Tools/TouchTool.swift
 index 57ab5f1a..892cb46c 100644
 --- a/Sources/SWBCore/SpecImplementations/Tools/TouchTool.swift
@@ -150,10 +177,10 @@ index 57ab5f1a..892cb46c 100644
  
          delegate.createTask(type: self, ruleInfo: ["Touch", input.absolutePath.str], commandLine: commandLine, environment: EnvironmentBindings(), workingDirectory: cbc.producer.defaultWorkingDirectory, inputs: [delegate.createNode(input.absolutePath)], outputs: outputs, mustPrecede: [], action: delegate.taskActionCreationDelegate.createDeferredExecutionTaskActionIfRequested(userPreferences: cbc.producer.userPreferences), execDescription: resolveExecutionDescription(cbc, delegate, lookup: outputFileOverride), enableSandboxing: enableSandboxing)
 diff --git a/Sources/SWBCore/Specs/CoreBuildSystem.xcspec b/Sources/SWBCore/Specs/CoreBuildSystem.xcspec
-index 7593180b..4fe24daf 100644
+index 0c7824b4..4871f2f7 100644
 --- a/Sources/SWBCore/Specs/CoreBuildSystem.xcspec
 +++ b/Sources/SWBCore/Specs/CoreBuildSystem.xcspec
-@@ -3215,7 +3215,7 @@ For more information on mergeable libraries, see [Configuring your project to us
+@@ -3234,7 +3234,7 @@ For more information on mergeable libraries, see [Configuring your project to us
              {
                  Name = "JAVA_COMPILER";
                  Type = Path;
@@ -163,7 +190,7 @@ index 7593180b..4fe24daf 100644
              {
                  Name = "JAVA_ARCHIVE_CLASSES";
 diff --git a/Sources/SWBCore/Specs/NativeBuildSystem.xcspec b/Sources/SWBCore/Specs/NativeBuildSystem.xcspec
-index 65e3918c..e0bda4ba 100644
+index ad364b06..dab88e2d 100644
 --- a/Sources/SWBCore/Specs/NativeBuildSystem.xcspec
 +++ b/Sources/SWBCore/Specs/NativeBuildSystem.xcspec
 @@ -819,27 +819,27 @@ When `GENERATE_INFOPLIST_FILE` is enabled, sets the value of the [CFBundleExecut
@@ -201,20 +228,20 @@ index 65e3918c..e0bda4ba 100644
  
              // Utility settings
 diff --git a/Sources/SWBGenericUnixPlatform/Plugin.swift b/Sources/SWBGenericUnixPlatform/Plugin.swift
-index 971b24d1..9c3b1a4d 100644
+index 2658c810..48ebd3db 100644
 --- a/Sources/SWBGenericUnixPlatform/Plugin.swift
 +++ b/Sources/SWBGenericUnixPlatform/Plugin.swift
-@@ -130,7 +130,7 @@ struct GenericUnixSDKRegistryExtension: SDKRegistryExtension {
+@@ -193,7 +193,7 @@ struct GenericUnixSDKRegistryExtension: SDKRegistryExtension {
                      "GENERATE_TEXT_BASED_STUBS": "NO",
                      "GENERATE_INTERMEDIATE_TEXT_BASED_STUBS": "NO",
  
 -                    "AR": "llvm-ar",
 +                    "AR": "@llvm@/bin/llvm-ar",
                  ]
-             default:
-                 defaultProperties = [:]
+             case .openbsd:
+                 defaultProperties = [
 diff --git a/Sources/SWBProjectModel/PIFGenerationModel.swift b/Sources/SWBProjectModel/PIFGenerationModel.swift
-index 00e96dc0..426cc089 100644
+index d278669c..440e31f7 100644
 --- a/Sources/SWBProjectModel/PIFGenerationModel.swift
 +++ b/Sources/SWBProjectModel/PIFGenerationModel.swift
 @@ -356,7 +356,7 @@ public enum PIF {
@@ -236,7 +263,7 @@ index 00e96dc0..426cc089 100644
              inputPaths: [String],
              outputPaths: [String],
 diff --git a/Sources/SWBTaskConstruction/TaskProducers/BuildPhaseTaskProducers/ShellScriptTaskProducer.swift b/Sources/SWBTaskConstruction/TaskProducers/BuildPhaseTaskProducers/ShellScriptTaskProducer.swift
-index fedc42f6..df7a9f72 100644
+index fedc42f6..81bb8734 100644
 --- a/Sources/SWBTaskConstruction/TaskProducers/BuildPhaseTaskProducers/ShellScriptTaskProducer.swift
 +++ b/Sources/SWBTaskConstruction/TaskProducers/BuildPhaseTaskProducers/ShellScriptTaskProducer.swift
 @@ -201,7 +201,7 @@ final class ShellScriptTaskProducer: PhasedTaskProducer, TaskProducer, ShellBase
@@ -249,10 +276,10 @@ index fedc42f6..df7a9f72 100644
          let isSandboxingEnabled: Bool
  
 diff --git a/Sources/SWBTaskExecution/BuildDescription.swift b/Sources/SWBTaskExecution/BuildDescription.swift
-index f2279da3..ed26f903 100644
+index 081a0acd..55ccc539 100644
 --- a/Sources/SWBTaskExecution/BuildDescription.swift
 +++ b/Sources/SWBTaskExecution/BuildDescription.swift
-@@ -893,7 +893,7 @@ package final class BuildDescriptionBuilder {
+@@ -910,7 +910,7 @@ package final class BuildDescriptionBuilder {
  
          var commandLine = commandLine
          if bypassActualTasks {
@@ -261,7 +288,7 @@ index f2279da3..ed26f903 100644
          }
  
          // Add the command definition.
-@@ -973,7 +973,7 @@ package final class BuildDescriptionBuilder {
+@@ -990,7 +990,7 @@ package final class BuildDescriptionBuilder {
      func addCustomCommand(_ task: any PlannedTask, tool: String, inputs: [any PlannedNode], outputs: [any PlannedNode], deps: DependencyDataStyle? = nil, allowMissingInputs: Bool, alwaysOutOfDate: Bool, description: [String]) throws {
          // Honor `bypassActualTasks`.
          if bypassActualTasks {
@@ -284,10 +311,10 @@ index df1675af..9e4b37c2 100644
                  let processDelegate = TaskProcessDelegate(outputDelegate: outputDelegate)
                  do {
 diff --git a/Sources/SWBTaskExecution/TaskActions/EmbedSwiftStdLibTaskAction.swift b/Sources/SWBTaskExecution/TaskActions/EmbedSwiftStdLibTaskAction.swift
-index 38501d22..01b80870 100644
+index d73c8d8e..65bcf1af 100644
 --- a/Sources/SWBTaskExecution/TaskActions/EmbedSwiftStdLibTaskAction.swift
 +++ b/Sources/SWBTaskExecution/TaskActions/EmbedSwiftStdLibTaskAction.swift
-@@ -839,7 +839,7 @@ public final class EmbedSwiftStdLibTaskAction: TaskAction {
+@@ -873,7 +873,7 @@ public final class EmbedSwiftStdLibTaskAction: TaskAction {
              // Codesign the Swift libraries in $build_dir/$frameworks
              // but not the libraries in $build_dir/$unsigned_frameworks.
              if codeSignIdentity != nil && !swiftLibs.isEmpty {
@@ -297,10 +324,21 @@ index 38501d22..01b80870 100644
                  // Swift libraries that are up-to-date get codesigned anyway
                  // (in case options changed or a previous build was incomplete).
 diff --git a/Sources/SWBTestSupport/CoreBasedTests.swift b/Sources/SWBTestSupport/CoreBasedTests.swift
-index 6beda66f..58a3ec8e 100644
+index 635394d2..2dc96959 100644
 --- a/Sources/SWBTestSupport/CoreBasedTests.swift
 +++ b/Sources/SWBTestSupport/CoreBasedTests.swift
-@@ -241,8 +241,8 @@ extension CoreBasedTests {
+@@ -190,7 +190,9 @@ extension CoreBasedTests {
+     package var tapiToolPath: Path {
+         get async throws {
+             let (core, defaultToolchain) = try await coreAndToolchain()
+-            return try #require(defaultToolchain.executableSearchPaths.findExecutable(operatingSystem: core.hostOperatingSystem, basename: "tapi"), "couldn't find tapi in default toolchain")
++            let fallbacktapi = Path("@tapi@/bin/tapi")
++            return try #require(defaultToolchain.executableSearchPaths.findExecutable(operatingSystem: core.hostOperatingSystem, basename: "tapi")
++                                ?? (localFS.exists(fallbacktapi) ? fallbacktapi : nil), "couldn't find tapi in default toolchain")
+         }
+     }
+ 
+@@ -246,8 +248,8 @@ extension CoreBasedTests {
      package var libtoolPath: Path {
          get async throws {
              let (core, defaultToolchain) = try await coreAndToolchain()
@@ -311,7 +349,7 @@ index 6beda66f..58a3ec8e 100644
                                  ?? defaultToolchain.executableSearchPaths.findExecutable(operatingSystem: core.hostOperatingSystem, basename: "llvm-ar")
                                  ?? (localFS.exists(fallbacklibtool) ? fallbacklibtool : nil), "couldn't find libtool in default toolchain")
          }
-@@ -252,7 +252,7 @@ extension CoreBasedTests {
+@@ -257,7 +259,7 @@ extension CoreBasedTests {
      package var llvmlibPath: Path {
          get async throws {
              let (core, defaultToolchain) = try await coreAndToolchain()
@@ -337,7 +375,7 @@ index 75c193c9..b1a3dc42 100644
              try await writeFileContents(contents.join("_CodeSignature/CodeSignature")) { $0 <<< "signature" }
          }
 diff --git a/Sources/SWBTestSupport/LibraryGeneration.swift b/Sources/SWBTestSupport/LibraryGeneration.swift
-index 1a238077..13bf27ad 100644
+index df048a63..673ec1d9 100644
 --- a/Sources/SWBTestSupport/LibraryGeneration.swift
 +++ b/Sources/SWBTestSupport/LibraryGeneration.swift
 @@ -87,7 +87,7 @@ extension InstalledXcode {
@@ -376,10 +414,10 @@ index 1a238077..13bf27ad 100644
      }
  
 diff --git a/Sources/SWBTestSupport/TestWorkspaces.swift b/Sources/SWBTestSupport/TestWorkspaces.swift
-index 9d550ea4..1ecc026e 100644
+index dded7e58..78a2d6df 100644
 --- a/Sources/SWBTestSupport/TestWorkspaces.swift
 +++ b/Sources/SWBTestSupport/TestWorkspaces.swift
-@@ -690,7 +690,7 @@ package final class TestShellScriptBuildPhase: TestInternalBuildPhase {
+@@ -691,7 +691,7 @@ package final class TestShellScriptBuildPhase: TestInternalBuildPhase {
          return overriddenGuid ?? "\(Self.guidCode)\(guidIdentifier)"
      }
  
@@ -388,7 +426,7 @@ index 9d550ea4..1ecc026e 100644
          self.name = name
          self.overriddenGuid = guid
          self.shellPath = shellPath
-@@ -1194,7 +1194,7 @@ package final class TestExternalTarget: TestInternalTarget {
+@@ -1203,7 +1203,7 @@ package final class TestExternalTarget: TestInternalTarget {
      private let dependencies: [String]
      private let passBuildSettingsInEnvironment: Bool?
  
@@ -424,7 +462,7 @@ index 02ec3dd5..51629c96 100644
          IsUnsafeToInterrupt = YES;
          CommandOutputParser = (
 diff --git a/Sources/SWBUtil/PbxCp.swift b/Sources/SWBUtil/PbxCp.swift
-index 2d3bedd0..4d37790a 100644
+index 5b083519..8774b88d 100644
 --- a/Sources/SWBUtil/PbxCp.swift
 +++ b/Sources/SWBUtil/PbxCp.swift
 @@ -106,12 +106,12 @@ fileprivate func stripFile(_ srcPath: Path, _ dstPath: Path, _ strip_tool_path:
@@ -442,7 +480,7 @@ index 2d3bedd0..4d37790a 100644
      // Note that srcPath and dstPath could be the same, in which case the file gets stripped in-place.
      let args = [srcPath.str, bitcode_strip_flag, "-o", dstPath.str]
      try await spawnTaskAndWait(toolPath, args, nil, nil, dryRun, stream)
-@@ -511,11 +511,11 @@ struct CopyOptions: AsyncParsableCommand {
+@@ -522,11 +522,11 @@ struct CopyOptions: AsyncParsableCommand {
      @Flag(name: .customLong("strip-unsigned-binaries", withSingleDash: true), help: "strips debug symbols from any executables")
      var stripUnsignedBinaries: Bool = false
  
@@ -472,10 +510,10 @@ index eb3c1e27..180dcc62 100644
          let stderrContent = String(data: executionResult.stderr, encoding: .utf8)?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
  
 diff --git a/Sources/SwiftBuildTestSupport/CoreQualificationTester.swift b/Sources/SwiftBuildTestSupport/CoreQualificationTester.swift
-index 8495d9ff..1e4dd60e 100644
+index e6166507..c7221f9e 100644
 --- a/Sources/SwiftBuildTestSupport/CoreQualificationTester.swift
 +++ b/Sources/SwiftBuildTestSupport/CoreQualificationTester.swift
-@@ -326,7 +326,7 @@ extension FileContentsCheckingResult {
+@@ -324,7 +324,7 @@ extension FileContentsCheckingResult {
              let plist: PropertyListItem?
              switch destination {
              case .signed:
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0002-treat-nixpkgs-sdk-as-xcode.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0002-treat-nixpkgs-sdk-as-xcode.patch
index 631152211ef0..df25eaeeb6e7 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0002-treat-nixpkgs-sdk-as-xcode.patch
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0002-treat-nixpkgs-sdk-as-xcode.patch
@@ -1,47 +1,46 @@
 From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
 From: Randy Eckenrode <randy@largeandhighquality.com>
 Date: Tue, 9 Dec 2025 21:03:16 -0500
-Subject: [PATCH 2/3] treat-nixpkgs-sdk-as-xcode
+Subject: [PATCH 2/6] treat-nixpkgs-sdk-as-xcode
 
 ---
  Sources/SWBCore/Core.swift                      | 4 ++--
- Sources/SWBTestSupport/SkippedTestSupport.swift | 3 ++-
- 2 files changed, 4 insertions(+), 3 deletions(-)
+ Sources/SWBTestSupport/SkippedTestSupport.swift | 2 +-
+ 2 files changed, 3 insertions(+), 3 deletions(-)
 
 diff --git a/Sources/SWBCore/Core.swift b/Sources/SWBCore/Core.swift
-index 830d921d..e03f4b07 100644
+index 7186b5a2..792fbe3f 100644
 --- a/Sources/SWBCore/Core.swift
 +++ b/Sources/SWBCore/Core.swift
-@@ -276,7 +276,7 @@ public final class Core: Sendable {
+@@ -278,7 +278,7 @@ public final class Core: Sendable {
  
              switch developerPath {
              case .xcode(let path):
--                toolchainPaths.append(.init(path: path.join("Toolchains"), strict: path.str.hasSuffix(".app/Contents/Developer")))
-+                toolchainPaths.append(.init(path: path.join("Toolchains"), strict: path.str.hasSuffix(".app/Contents/Developer") || path.str.hasPrefix("@store-dir@")))
+-                toolchainPaths.append(.init(path: path.join("Toolchains"), strict: path.str.hasSuffix(".app/Contents/Developer"), type: .toolchainsDirectoryPath))
++                toolchainPaths.append(.init(path: path.join("Toolchains"), strict: path.str.hasSuffix(".app/Contents/Developer") || path.str.hasPrefix("@store-dir@"), type: .toolchainsDirectoryPath))
              case .swiftToolchain(let path, xcodeDeveloperPath: let xcodeDeveloperPath):
                  if hostOperatingSystem == .windows {
-                     toolchainPaths.append(.init(path: path.join("Toolchains"), strict: true, aliases: ["default"]))
-@@ -284,7 +284,7 @@ public final class Core: Sendable {
-                     toolchainPaths.append(.init(path: path, strict: true))
+                     toolchainPaths.append(.init(path: path.join("Toolchains"), strict: true, type: .toolchainsDirectoryPath, aliases: ["default"]))
+@@ -286,7 +286,7 @@ public final class Core: Sendable {
+                     toolchainPaths.append(.init(path: path, strict: false, type: .toolchainPath, aliases: ["default"]))
                  }
                  if let xcodeDeveloperPath {
--                    toolchainPaths.append(.init(path: xcodeDeveloperPath.join("Toolchains"), strict: xcodeDeveloperPath.str.hasSuffix(".app/Contents/Developer")))
-+                    toolchainPaths.append(.init(path: xcodeDeveloperPath.join("Toolchains"), strict: xcodeDeveloperPath.str.hasSuffix(".app/Contents/Developer") || path.str.hasPrefix("@store-dir@")))
+-                    toolchainPaths.append(.init(path: xcodeDeveloperPath.join("Toolchains"), strict: xcodeDeveloperPath.str.hasSuffix(".app/Contents/Developer"), type: .toolchainsDirectoryPath))
++                    toolchainPaths.append(.init(path: xcodeDeveloperPath.join("Toolchains"), strict: xcodeDeveloperPath.str.hasSuffix(".app/Contents/Developer") || path.str.hasPrefix("@store-dir@"), type: .toolchainsDirectoryPath))
                  }
              }
  
 diff --git a/Sources/SWBTestSupport/SkippedTestSupport.swift b/Sources/SWBTestSupport/SkippedTestSupport.swift
-index f1662a83..49aa98e9 100644
+index 5984e25b..d992314f 100644
 --- a/Sources/SWBTestSupport/SkippedTestSupport.swift
 +++ b/Sources/SWBTestSupport/SkippedTestSupport.swift
-@@ -148,7 +148,8 @@ extension Trait where Self == Testing.ConditionTrait {
+@@ -169,7 +169,7 @@ extension Trait where Self == Testing.ConditionTrait {
      /// Constructs a condition trait that causes a test to be disabled if the developer directory is pointing at an Xcode developer directory.
      package static var skipXcodeToolchain: Self {
-         disabled("This test is incompatible with Xcode toolchains.", {
--            try await ConditionTraitContext.shared.getCore().developerPath.path.str.contains(".app/Contents/Developer")
-+            let core = try await ConditionTraitContext.shared.getCore()
-+            return core.developerPath.path.str.contains(".app/Contents/Developer") || core.developerPath.path.str.hasPrefix("@store-dir@")
-         })
+         disabled("This test is incompatible with Xcode toolchains.") { core in
+-            core.developerPath.path.str.contains(".app/Contents/Developer")
++            core.developerPath.path.str.contains(".app/Contents/Developer") || core.developerPath.path.str.hasPrefix("@store-dir@")
+         }
      }
  
 -- 
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0003-find-bundles-in-store.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0003-find-bundles-in-store.patch
index 07682f45cb37..f674b82335bd 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0003-find-bundles-in-store.patch
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0003-find-bundles-in-store.patch
@@ -1,7 +1,7 @@
 From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
 From: Randy Eckenrode <randy@largeandhighquality.com>
 Date: Sat, 13 Dec 2025 09:40:18 -0500
-Subject: [PATCH 3/3] find-bundles-in-store
+Subject: [PATCH 3/6] find-bundles-in-store
 
 ---
  Sources/CMakeLists.txt | 11 +++++------
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0004-Help-Swift-Build-find-things-in-the-store.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0004-Help-Swift-Build-find-things-in-the-store.patch
new file mode 100644
index 000000000000..b4649ad3dedb
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0004-Help-Swift-Build-find-things-in-the-store.patch
@@ -0,0 +1,57 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Fri, 25 Sep 2026 09:17:33 -0400
+Subject: [PATCH 4/6] Help Swift Build find things in the store
+
+---
+ Sources/SWBCore/Settings/Settings.swift |  5 ++++-
+ Sources/SWBCore/ToolchainRegistry.swift | 17 +++++++++++++----
+ 2 files changed, 17 insertions(+), 5 deletions(-)
+
+diff --git a/Sources/SWBCore/Settings/Settings.swift b/Sources/SWBCore/Settings/Settings.swift
+index 5c531d00..d1deb913 100644
+--- a/Sources/SWBCore/Settings/Settings.swift
++++ b/Sources/SWBCore/Settings/Settings.swift
+@@ -1001,7 +1001,10 @@ extension Core {
+                 paths.append(path.join("usr").join("bin"))
+                 paths.append(path.join("usr").join("local").join("bin"))
+             case .swiftToolchain(let path, let xcodeDeveloperPath):
+-                if hostOperatingSystem != .windows {
++                if Path("@store-dir@").isAncestor(of: path) {
++                    // In Nixpkgs, only the “bin” folder will be present.
++                    paths.append(path.join("bin"))
++                } else if hostOperatingSystem != .windows {
+                     // On Windows the Swift toolchain's "developer dir" is mapped to %APPDATA%\Local\Programs\Swift, which doesn't have these directories
+                     paths.append(path.join("usr").join("bin"))
+                     paths.append(path.join("usr").join("local").join("bin"))
+diff --git a/Sources/SWBCore/ToolchainRegistry.swift b/Sources/SWBCore/ToolchainRegistry.swift
+index 24212280..27b6f5c2 100644
+--- a/Sources/SWBCore/ToolchainRegistry.swift
++++ b/Sources/SWBCore/ToolchainRegistry.swift
+@@ -89,10 +89,19 @@ public final class Toolchain: Hashable, Sendable {
+         self.overrideSettings = overrideSettings
+         self.defaultSettingsWhenPrimary = defaultSettingsWhenPrimary
+         self.executableSearchPaths = StackedSearchPath(paths: executableSearchPaths, fs: fs)
+-        self.librarySearchPaths = StackedSearchPath(
+-            paths: [path.join("usr/lib"), path.join("usr/local/lib")],
+-            fs: fs
+-        )
++        self.librarySearchPaths =
++            if Path("@store-dir@").isAncestor(of: path) && path.fileExtension != "xctoolchain" {
++                // Special case the toolchain in Nixpkgs, which will only have “lib”.
++                StackedSearchPath(
++                    paths: [path.join("lib")],
++                    fs: fs
++                )
++            } else {
++                StackedSearchPath(
++                    paths: [path.join("usr/lib"), path.join("usr/local/lib")],
++                    fs: fs
++                )
++            }
+         let frameworkSearchPaths = frameworkPaths.map { path.join($0) }
+         self.fallbackFrameworkSearchPaths = StackedSearchPath(
+             paths: frameworkSearchPaths,
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0005-Locate-Swift-Testing-macros-in-the-Nixpkgs-toolchain.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0005-Locate-Swift-Testing-macros-in-the-Nixpkgs-toolchain.patch
new file mode 100644
index 000000000000..0b3d25c2aeb4
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0005-Locate-Swift-Testing-macros-in-the-Nixpkgs-toolchain.patch
@@ -0,0 +1,39 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Mon, 12 Oct 2026 14:57:41 -0400
+Subject: [PATCH 5/6] Locate Swift Testing macros in the Nixpkgs toolchain
+
+---
+ Sources/SWBCore/Settings/Settings.swift | 2 +-
+ Sources/SWBCore/ToolchainRegistry.swift | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/Sources/SWBCore/Settings/Settings.swift b/Sources/SWBCore/Settings/Settings.swift
+index d1deb913..18e4525a 100644
+--- a/Sources/SWBCore/Settings/Settings.swift
++++ b/Sources/SWBCore/Settings/Settings.swift
+@@ -4742,7 +4742,7 @@ private class SettingsBuilder: ProjectMatchLookup {
+             }
+         }
+ 
+-        let testingPluginsPath = "/usr/lib/swift/host/plugins/testing"
++        let testingPluginsPath = "/lib/swift/host/plugins/testing"
+         switch (ToolchainStyle(toolchain)) {
+         case let .xcode(isDefault):
+             // This target is using a built-in Xcode toolchain, and that should
+diff --git a/Sources/SWBCore/ToolchainRegistry.swift b/Sources/SWBCore/ToolchainRegistry.swift
+index 27b6f5c2..866d1f72 100644
+--- a/Sources/SWBCore/ToolchainRegistry.swift
++++ b/Sources/SWBCore/ToolchainRegistry.swift
+@@ -403,7 +403,7 @@ public final class Toolchain: Hashable, Sendable {
+ 
+     func testingLibrarySearchPath(forPlatformNamed platformName: String) -> Path? {
+         if testingLibraryPlatformNames.contains(platformName) {
+-            path.join("usr").join("lib").join("swift").join(platformName).join("testing")
++            path.join("lib").join("swift").join(platformName).join("testing")
+         } else {
+             nil
+         }
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0006-Link-against-XCTest-from-swift-corelibs-xctest-even-.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0006-Link-against-XCTest-from-swift-corelibs-xctest-even-.patch
new file mode 100644
index 000000000000..9cddb6ff69e7
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0006-Link-against-XCTest-from-swift-corelibs-xctest-even-.patch
@@ -0,0 +1,37 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Mon, 12 Oct 2026 15:41:55 -0400
+Subject: [PATCH 6/6] Link against XCTest from swift-corelibs-xctest even on
+ Darwin
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+We don’t have access to the XCTest frameworks to Xcode. The best we can
+do is link against XCTest for compatibility and then not use it.
+---
+ Sources/SWBUniversalPlatform/Specs/ProductTypes.xcspec | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/Sources/SWBUniversalPlatform/Specs/ProductTypes.xcspec b/Sources/SWBUniversalPlatform/Specs/ProductTypes.xcspec
+index 329a91f2..4ce66db4 100644
+--- a/Sources/SWBUniversalPlatform/Specs/ProductTypes.xcspec
++++ b/Sources/SWBUniversalPlatform/Specs/ProductTypes.xcspec
+@@ -351,10 +351,10 @@
+         DefaultBuildProperties = {
+             WRAPPER_EXTENSION = "xctest";
+             ENABLE_TESTING_SEARCH_PATHS = YES;
+-            PRODUCT_SPECIFIC_LDFLAGS = "$(PRODUCT_SPECIFIC_LDFLAGS_NO_XCTEST_$(NO_XCTEST:default=NO))";
+-            PRODUCT_SPECIFIC_LDFLAGS_NO_XCTEST_NO = (-Xlinker, -needed_framework, -Xlinker, XCTest, -framework, XCTest, -Xlinker, -needed-lXCTestSwiftSupport, -lXCTestSwiftSupport);
+-            PRODUCT_TYPE_SWIFT_STDLIB_TOOL_FLAGS = "$(PRODUCT_TYPE_SWIFT_STDLIB_TOOL_FLAGS_NO_XCTEST_$(NO_XCTEST:default=NO))";
+-            PRODUCT_TYPE_SWIFT_STDLIB_TOOL_FLAGS_NO_XCTEST_NO = ("--scan-executable", "$(PLATFORM_DIR)/Developer/usr/lib/libXCTestSwiftSupport.dylib");
++            PRODUCT_SPECIFIC_LDFLAGS = "$(PRODUCT_SPECIFIC_LDFLAGS_NO_XCTEST_$(NO_XCTEST:default=YES))";
++            PRODUCT_SPECIFIC_LDFLAGS_NO_XCTEST_NO = (-Xlinker, -lXCTest);
++            PRODUCT_TYPE_SWIFT_STDLIB_TOOL_FLAGS = "$(PRODUCT_TYPE_SWIFT_STDLIB_TOOL_FLAGS_NO_XCTEST_$(NO_XCTEST:default=YES))";
++            PRODUCT_TYPE_SWIFT_STDLIB_TOOL_FLAGS_NO_XCTEST_NO = ("--scan-executable", "@swift-corelibs-xctest@/lib/libXCTest.dylib");
+             XCTRUNNER_PATH = "$(XCTRUNNER_PATH$(TEST_BUILD_STYLE))";
+             LD_RUNPATH_SEARCH_PATHS = "$(inherited) $(LD_RUNPATH_SEARCH_PATHS_SHALLOW_BUNDLE_$(SHALLOW_BUNDLE))";
+             LD_RUNPATH_SEARCH_PATHS_SHALLOW_BUNDLE_YES = "@loader_path/Frameworks";
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.3/0001-gnu-install-dirs.patch b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.3/0001-gnu-install-dirs.patch
deleted file mode 100644
index da666a9a7f53..000000000000
--- a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.3/0001-gnu-install-dirs.patch
+++ /dev/null
@@ -1,55 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Sat, 4 Jul 2026 15:19:17 -0400
-Subject: [PATCH 1/2] gnu-install-dirs
-
----
- src/BlocksRuntime/CMakeLists.txt | 4 ++--
- src/CMakeLists.txt               | 4 ++--
- src/swift/CMakeLists.txt         | 4 ++--
- 3 files changed, 6 insertions(+), 6 deletions(-)
-
-diff --git a/src/BlocksRuntime/CMakeLists.txt b/src/BlocksRuntime/CMakeLists.txt
-index 3732b0a..1c01de7 100644
---- a/src/BlocksRuntime/CMakeLists.txt
-+++ b/src/BlocksRuntime/CMakeLists.txt
-@@ -37,6 +37,6 @@ endif()
- set_property(GLOBAL APPEND PROPERTY DISPATCH_EXPORTS BlocksRuntime)
- install(TARGETS BlocksRuntime
-         EXPORT dispatchExports
--        ARCHIVE DESTINATION ${INSTALL_TARGET_DIR}
--        LIBRARY DESTINATION ${INSTALL_TARGET_DIR}
-+        ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
-+        LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
-         RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
-diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index c105830..a9db5de 100644
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -184,6 +184,6 @@ endif()
- set_property(GLOBAL APPEND PROPERTY DISPATCH_EXPORTS dispatch)
- install(TARGETS dispatch
-         EXPORT dispatchExports
--        ARCHIVE DESTINATION ${INSTALL_TARGET_DIR}
--        LIBRARY DESTINATION ${INSTALL_TARGET_DIR}
-+        ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
-+        LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
-         RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
-diff --git a/src/swift/CMakeLists.txt b/src/swift/CMakeLists.txt
-index a0082fb..4f9e88d 100644
---- a/src/swift/CMakeLists.txt
-+++ b/src/swift/CMakeLists.txt
-@@ -40,8 +40,8 @@ install_swift_module(swiftDispatch)
- set_property(GLOBAL APPEND PROPERTY DISPATCH_EXPORTS swiftDispatch)
- install(TARGETS swiftDispatch
-   EXPORT dispatchExports
--  ARCHIVE DESTINATION ${INSTALL_TARGET_DIR}
--  LIBRARY DESTINATION ${INSTALL_TARGET_DIR}
-+  ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
-+  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
-   RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
- if(HAVE_OBJC AND NOT BUILD_SHARED_LIBS)
-   set_property(GLOBAL APPEND PROPERTY DISPATCH_EXPORTS DispatchStubs)
--- 
-2.54.0
-
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.3/default.nix b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.3/default.nix
deleted file mode 100644
index 9b6c1f1a3bab..000000000000
--- a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.3/default.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ }:
-
-[
-  ./0001-gnu-install-dirs.patch
-  # Nixpkgs includes `sys/cdefs.h` from Alpine, which breaks the build due to `-Werror`.
-  ../6.2/0002-Don-t-include-sys-cdefs-on-Musl.patch
-]
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.4/0001-gnu-install-dirs.patch b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.4/0001-gnu-install-dirs.patch
new file mode 100644
index 000000000000..da666a9a7f53
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.4/0001-gnu-install-dirs.patch
@@ -0,0 +1,55 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sat, 4 Jul 2026 15:19:17 -0400
+Subject: [PATCH 1/2] gnu-install-dirs
+
+---
+ src/BlocksRuntime/CMakeLists.txt | 4 ++--
+ src/CMakeLists.txt               | 4 ++--
+ src/swift/CMakeLists.txt         | 4 ++--
+ 3 files changed, 6 insertions(+), 6 deletions(-)
+
+diff --git a/src/BlocksRuntime/CMakeLists.txt b/src/BlocksRuntime/CMakeLists.txt
+index 3732b0a..1c01de7 100644
+--- a/src/BlocksRuntime/CMakeLists.txt
++++ b/src/BlocksRuntime/CMakeLists.txt
+@@ -37,6 +37,6 @@ endif()
+ set_property(GLOBAL APPEND PROPERTY DISPATCH_EXPORTS BlocksRuntime)
+ install(TARGETS BlocksRuntime
+         EXPORT dispatchExports
+-        ARCHIVE DESTINATION ${INSTALL_TARGET_DIR}
+-        LIBRARY DESTINATION ${INSTALL_TARGET_DIR}
++        ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
++        LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
+         RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index c105830..a9db5de 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -184,6 +184,6 @@ endif()
+ set_property(GLOBAL APPEND PROPERTY DISPATCH_EXPORTS dispatch)
+ install(TARGETS dispatch
+         EXPORT dispatchExports
+-        ARCHIVE DESTINATION ${INSTALL_TARGET_DIR}
+-        LIBRARY DESTINATION ${INSTALL_TARGET_DIR}
++        ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
++        LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
+         RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
+diff --git a/src/swift/CMakeLists.txt b/src/swift/CMakeLists.txt
+index a0082fb..4f9e88d 100644
+--- a/src/swift/CMakeLists.txt
++++ b/src/swift/CMakeLists.txt
+@@ -40,8 +40,8 @@ install_swift_module(swiftDispatch)
+ set_property(GLOBAL APPEND PROPERTY DISPATCH_EXPORTS swiftDispatch)
+ install(TARGETS swiftDispatch
+   EXPORT dispatchExports
+-  ARCHIVE DESTINATION ${INSTALL_TARGET_DIR}
+-  LIBRARY DESTINATION ${INSTALL_TARGET_DIR}
++  ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
++  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
+   RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
+ if(HAVE_OBJC AND NOT BUILD_SHARED_LIBS)
+   set_property(GLOBAL APPEND PROPERTY DISPATCH_EXPORTS DispatchStubs)
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.4/default.nix b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.4/default.nix
new file mode 100644
index 000000000000..9b6c1f1a3bab
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/6.4/default.nix
@@ -0,0 +1,7 @@
+{ }:
+
+[
+  ./0001-gnu-install-dirs.patch
+  # Nixpkgs includes `sys/cdefs.h` from Alpine, which breaks the build due to `-Werror`.
+  ../6.2/0002-Don-t-include-sys-cdefs-on-Musl.patch
+]
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-docc/patches/disable-DocCHTMLTests.patch b/pkgs/development/compilers/swift/by-name/sw/swift-docc/patches/disable-DocCHTMLTests.patch
index da4168512ea1..ccda5278e785 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-docc/patches/disable-DocCHTMLTests.patch
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-docc/patches/disable-DocCHTMLTests.patch
@@ -1,10 +1,10 @@
 diff --git a/Package.swift b/Package.swift
-index 52dbba0e47..e3a1fe9c2c 100644
+index 310ead4c32..6fca3ae3de 100644
 --- a/Package.swift
 +++ b/Package.swift
-@@ -146,16 +146,16 @@
+@@ -161,16 +161,16 @@
              exclude: ["CMakeLists.txt"],
-             swiftSettings: [.swiftLanguageMode(.v6)]
+             swiftSettings: swiftSettings(.v6)
          ),
 -        .testTarget(
 -            name: "DocCHTMLTests",
@@ -14,7 +14,7 @@ index 52dbba0e47..e3a1fe9c2c 100644
 -                .product(name: "Markdown", package: "swift-markdown"),
 -                .target(name: "DocCTestUtilities"),
 -            ],
--            swiftSettings: [.swiftLanguageMode(.v6)]
+-            swiftSettings: swiftSettings(.v6)
 -        ),
 +        // .testTarget(
 +        //     name: "DocCHTMLTests",
@@ -24,7 +24,7 @@ index 52dbba0e47..e3a1fe9c2c 100644
 +        //         .product(name: "Markdown", package: "swift-markdown"),
 +        //         .target(name: "DocCTestUtilities"),
 +        //     ],
-+        //     swiftSettings: [.swiftLanguageMode(.v6)]
++        //     swiftSettings: swiftSettings(.v6)
 +        // ),
  
          // Test app for DocCCommandLine
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-format/Package.resolved b/pkgs/development/compilers/swift/by-name/sw/swift-format/Package.resolved
index 80fc79383ec6..ac0b34d38d64 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-format/Package.resolved
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-format/Package.resolved
@@ -1,5 +1,5 @@
 {
-  "originHash" : "0032058e1c61491711ce1d02ca9eb2dc4024ddc7c38bd1cb137eeed2b981fba5",
+  "originHash" : "c2e834ae20ceba284da4e391f9068096d56fc249f9c01a79efb12ee8b77327ee",
   "pins" : [
     {
       "identity" : "swift-argument-parser",
@@ -15,8 +15,8 @@
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/swiftlang/swift-cmark.git",
       "state" : {
-        "revision" : "924936d0427cb25a61169739a7660230bffa6ea6",
-        "version" : "0.8.0"
+        "revision" : "08ddb528923cc1a6527e02b7a1aee9e516ca749a",
+        "version" : "0.9.0"
       }
     },
     {
@@ -24,8 +24,8 @@
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/swiftlang/swift-markdown.git",
       "state" : {
-        "revision" : "3c6f9523da3a1ec2fd829673e472d95b8097a3b8",
-        "version" : "0.8.0"
+        "revision" : "25cb61d3482054b09ae76ca4f281b1bfe7fe5a43",
+        "version" : "0.9.0"
       }
     },
     {
@@ -33,8 +33,8 @@
       "kind" : "remoteSourceControl",
       "location" : "https://github.com/swiftlang/swift-syntax.git",
       "state" : {
-        "branch" : "release/6.3",
-        "revision" : "79e4b74a295b6eb74a8b585e3a39d29e70c1dbd1"
+        "branch" : "release/6.4.x",
+        "revision" : "050f1a346fbbac0ca2cfb15a95274f7bd1cf0ccf"
       }
     }
   ],
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation-icu/files/SwiftFoundationICUConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-foundation-icu/files/SwiftFoundationICUConfig.cmake
deleted file mode 100644
index 83eef9ba0337..000000000000
--- a/pkgs/development/compilers/swift/by-name/sw/swift-foundation-icu/files/SwiftFoundationICUConfig.cmake
+++ /dev/null
@@ -1,5 +0,0 @@
-add_library(_FoundationICU @buildType@ IMPORTED)
-set_target_properties(_FoundationICU PROPERTIES
-        IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}icucore${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-        INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift"
-)
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation-icu/files/_FoundationICUConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-foundation-icu/files/_FoundationICUConfig.cmake
new file mode 100644
index 000000000000..4164071ed36c
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-foundation-icu/files/_FoundationICUConfig.cmake
@@ -0,0 +1,7 @@
+if (NOT TARGET _FoundationICU)
+    add_library(_FoundationICU @buildType@ IMPORTED)
+    set_target_properties(_FoundationICU PROPERTIES
+            IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}icucore${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+            INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift"
+    )
+endif ()
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation-icu/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-foundation-icu/package.nix
index 5296a0e473f9..0133468b7bf7 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-foundation-icu/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-foundation-icu/package.nix
@@ -25,10 +25,10 @@ stdenvNoCC.mkDerivation {
 
     # Provide a CMake module. This is primarily used to glue together parts of the Swift toolchain.
     # Upstream provides a build that does this for us, but we want to reuse our existing ICU build.
-    mkdir -p "''${!outputDev}/lib/cmake/SwiftFoundationICU"
+    mkdir -p "''${!outputDev}/lib/cmake/_FoundationICU"
     export dylibExt="${stdenvNoCC.hostPlatform.extensions.sharedLibrary}"
 
-    substitute ${./files/SwiftFoundationICUConfig.cmake} "''${!outputDev}/lib/cmake/SwiftFoundationICU/SwiftFoundationICUConfig.cmake" \
+    substitute ${./files/_FoundationICUConfig.cmake} "''${!outputDev}/lib/cmake/_FoundationICU/_FoundationICUConfig.cmake" \
       --replace-fail '@buildType@' ${if stdenvNoCC.hostPlatform.isStatic then "STATIC" else "SHARED"} \
       --replace-fail '@lib@' ${lib.escapeShellArg (lib.getLib darwin.ICU)} \
       --replace-fail '@dev@' "''${!outputDev}"
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.2/0002-Devendor-SwiftFoundationICU.patch b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.2/0002-Devendor-SwiftFoundationICU.patch
index 07bbb665bc3d..d4e8435bb590 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.2/0002-Devendor-SwiftFoundationICU.patch
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.2/0002-Devendor-SwiftFoundationICU.patch
@@ -30,7 +30,7 @@ index 8b4f45e..f71be26 100644
 -        GIT_REPOSITORY https://github.com/apple/swift-foundation-icu.git
 -        GIT_TAG release/6.2)
 -endif()
-+find_package(SwiftFoundationICU)
++find_package(_FoundationICU)
  
  if (_SwiftCollections_SourceDIR)
      message(STATUS "_SwiftCollections_SourceDIR provided, using swift-foundation-icu checkout at ${_SwiftCollections_SourceDIR}")
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.3/0002-Devendor-SwiftFoundationICU.patch b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.3/0002-Devendor-SwiftFoundationICU.patch
deleted file mode 100644
index 333e335e23d4..000000000000
--- a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.3/0002-Devendor-SwiftFoundationICU.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Sat, 27 Jun 2026 20:50:03 -0400
-Subject: [PATCH 2/2] Devendor SwiftFoundationICU
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-Swift Collections is not devendored because its module needs to be in
-the toolchain, and we don’t want to leak Swift Collections into it.
----
- CMakeLists.txt | 13 ++-----------
- 1 file changed, 2 insertions(+), 11 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 31638c28..17fddb08 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -67,16 +67,7 @@ set(SwiftFoundation_MACRO "" CACHE STRING "Path to Foundation macro plugin")
- 
- # Make sure our dependencies exists
- include(FetchContent)
--if (_SwiftFoundationICU_SourceDIR)
--    message(STATUS "_SwiftFoundationICU_SourceDIR provided, using swift-foundation-icu checkout at ${_SwiftFoundationICU_SourceDIR}")
--    FetchContent_Declare(SwiftFoundationICU
--        SOURCE_DIR ${_SwiftFoundationICU_SourceDIR})
--else()
--    message(STATUS "_SwiftFoundationICU_SourceDIR not provided, checking out local copy of swift-foundation-icu")
--    FetchContent_Declare(SwiftFoundationICU
--        GIT_REPOSITORY https://github.com/apple/swift-foundation-icu.git
--        GIT_TAG main)
--endif()
-+find_package(SwiftFoundationICU)
- 
- if (_SwiftCollections_SourceDIR)
-     message(STATUS "_SwiftCollections_SourceDIR provided, using swift-collections checkout at ${_SwiftCollections_SourceDIR}")
-@@ -88,7 +79,7 @@ else()
-         GIT_REPOSITORY https://github.com/apple/swift-collections.git
-         GIT_TAG 1.1.6)
- endif()
--FetchContent_MakeAvailable(SwiftFoundationICU SwiftCollections)
-+FetchContent_MakeAvailable(SwiftCollections)
- 
- list(APPEND CMAKE_MODULE_PATH ${SwiftFoundation_SOURCE_DIR}/cmake/modules)
- 
--- 
-2.54.0
-
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.3/default.nix b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.3/default.nix
deleted file mode 100644
index 0906afb23227..000000000000
--- a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.3/default.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ }:
-
-[
-  ../6.2/0001-gnu-install-dirs.patch
-  ./0002-Devendor-SwiftFoundationICU.patch
-  # This is needed after the Glibc 2.44 upgrade.
-  ../6.2/0003-Add-missing-imports.patch
-]
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.4/0002-Devendor-SwiftFoundationICU.patch b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.4/0002-Devendor-SwiftFoundationICU.patch
new file mode 100644
index 000000000000..09c0acab102b
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.4/0002-Devendor-SwiftFoundationICU.patch
@@ -0,0 +1,48 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sat, 27 Jun 2026 20:50:03 -0400
+Subject: [PATCH 2/3] Devendor SwiftFoundationICU
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Swift Collections is not devendored because its module needs to be in
+the toolchain, and we don’t want to leak Swift Collections into it.
+---
+ CMakeLists.txt | 13 ++-----------
+ 1 file changed, 2 insertions(+), 11 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 367ab356..b144ec4b 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -67,16 +67,7 @@ set(SwiftFoundation_MACRO "" CACHE STRING "Path to Foundation macro plugin")
+ 
+ # Make sure our dependencies exists
+ include(FetchContent)
+-if (_SwiftFoundationICU_SourceDIR)
+-    message(STATUS "_SwiftFoundationICU_SourceDIR provided, using swift-foundation-icu checkout at ${_SwiftFoundationICU_SourceDIR}")
+-    FetchContent_Declare(SwiftFoundationICU
+-        SOURCE_DIR ${_SwiftFoundationICU_SourceDIR})
+-else()
+-    message(STATUS "_SwiftFoundationICU_SourceDIR not provided, checking out local copy of swift-foundation-icu")
+-    FetchContent_Declare(SwiftFoundationICU
+-        GIT_REPOSITORY https://github.com/apple/swift-foundation-icu.git
+-        GIT_TAG release/6.4.x)
+-endif()
++find_package(_FoundationICU)
+ 
+ if (_SwiftCollections_SourceDIR)
+     message(STATUS "_SwiftCollections_SourceDIR provided, using swift-collections checkout at ${_SwiftCollections_SourceDIR}")
+@@ -88,7 +79,7 @@ else()
+         GIT_REPOSITORY https://github.com/apple/swift-collections.git
+         GIT_TAG 1.1.6)
+ endif()
+-FetchContent_MakeAvailable(SwiftFoundationICU SwiftCollections)
++FetchContent_MakeAvailable(SwiftCollections)
+ 
+ list(APPEND CMAKE_MODULE_PATH ${SwiftFoundation_SOURCE_DIR}/cmake/modules)
+ 
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.4/0003-Add-missing-imports.patch b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.4/0003-Add-missing-imports.patch
new file mode 100644
index 000000000000..68327c61e4a2
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.4/0003-Add-missing-imports.patch
@@ -0,0 +1,82 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Thu, 24 Sep 2026 15:51:35 -0400
+Subject: [PATCH 3/3] Add missing imports
+
+This is apparently needed after updating to Glibc 2.44.
+---
+ Sources/FoundationEssentials/Date.swift                         | 2 ++
+ .../FoundationEssentials/FileManager/FileManager+Basics.swift   | 2 ++
+ Sources/FoundationEssentials/URL/URL.swift                      | 2 ++
+ Sources/FoundationEssentials/URL/URL_Impl.swift                 | 2 ++
+ Sources/FoundationEssentials/URL/URL_Swift.swift                | 2 ++
+ 5 files changed, 10 insertions(+)
+
+diff --git a/Sources/FoundationEssentials/Date.swift b/Sources/FoundationEssentials/Date.swift
+index 45b48443..82b8711e 100644
+--- a/Sources/FoundationEssentials/Date.swift
++++ b/Sources/FoundationEssentials/Date.swift
+@@ -24,6 +24,8 @@ import WinSDK
+ @preconcurrency import WASILibc
+ #endif
+ 
++internal import _FoundationCShims
++
+ #if !FOUNDATION_FRAMEWORK
+ /// A number of seconds.
+ @available(macOS 10.10, iOS 8.0, watchOS 2.0, tvOS 9.0, *)
+diff --git a/Sources/FoundationEssentials/FileManager/FileManager+Basics.swift b/Sources/FoundationEssentials/FileManager/FileManager+Basics.swift
+index 96ea0d23..c66f9393 100644
+--- a/Sources/FoundationEssentials/FileManager/FileManager+Basics.swift
++++ b/Sources/FoundationEssentials/FileManager/FileManager+Basics.swift
+@@ -25,6 +25,8 @@ import WinSDK
+ @preconcurrency import WASILibc
+ #endif
+ 
++internal import _FoundationCShims
++
+ #if FOUNDATION_FRAMEWORK
+ internal import Foundation_Private
+ #endif
+diff --git a/Sources/FoundationEssentials/URL/URL.swift b/Sources/FoundationEssentials/URL/URL.swift
+index cfc53527..de00dab5 100644
+--- a/Sources/FoundationEssentials/URL/URL.swift
++++ b/Sources/FoundationEssentials/URL/URL.swift
+@@ -13,6 +13,8 @@
+ public struct URLResourceKey {}
+ #endif
+ 
++internal import _FoundationCShims
++
+ #if FOUNDATION_FRAMEWORK
+ internal import _ForSwiftFoundation
+ internal import CoreFoundation_Private.CFURL
+diff --git a/Sources/FoundationEssentials/URL/URL_Impl.swift b/Sources/FoundationEssentials/URL/URL_Impl.swift
+index 91ed72cd..6e5321bd 100644
+--- a/Sources/FoundationEssentials/URL/URL_Impl.swift
++++ b/Sources/FoundationEssentials/URL/URL_Impl.swift
+@@ -24,6 +24,8 @@ import WinSDK
+ @preconcurrency import WASILibc
+ #endif
+ 
++internal import _FoundationCShims
++
+ #if FOUNDATION_FRAMEWORK
+ internal import _ForSwiftFoundation
+ internal import Synchronization
+diff --git a/Sources/FoundationEssentials/URL/URL_Swift.swift b/Sources/FoundationEssentials/URL/URL_Swift.swift
+index 6ab8fd5c..27e1a3d5 100644
+--- a/Sources/FoundationEssentials/URL/URL_Swift.swift
++++ b/Sources/FoundationEssentials/URL/URL_Swift.swift
+@@ -12,6 +12,8 @@
+ 
+ #if FOUNDATION_FRAMEWORK
+ 
++internal import _FoundationCShims
++
+ #if canImport(os)
+ internal import os
+ #endif
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.4/default.nix b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.4/default.nix
new file mode 100644
index 000000000000..3bd3dc806575
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/6.4/default.nix
@@ -0,0 +1,8 @@
+{ }:
+
+[
+  ../6.2/0001-gnu-install-dirs.patch
+  ./0002-Devendor-SwiftFoundationICU.patch
+  # This is needed after the Glibc 2.44 upgrade.
+  ./0003-Add-missing-imports.patch
+]
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-llbuild/patches/6.3/0001-gnu-install-dirs.patch b/pkgs/development/compilers/swift/by-name/sw/swift-llbuild/patches/6.3/0001-gnu-install-dirs.patch
deleted file mode 100644
index 9ea5521e6d84..000000000000
--- a/pkgs/development/compilers/swift/by-name/sw/swift-llbuild/patches/6.3/0001-gnu-install-dirs.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Sat, 6 Dec 2025 20:09:51 -0500
-Subject: [PATCH] gnu-install-dirs
-
----
- products/libllbuild/CMakeLists.txt   | 10 +++++-----
- products/llbuildSwift/CMakeLists.txt |  6 +++---
- 2 files changed, 8 insertions(+), 8 deletions(-)
-
-diff --git a/products/libllbuild/CMakeLists.txt b/products/libllbuild/CMakeLists.txt
-index a821478b..b2ec18bd 100644
---- a/products/libllbuild/CMakeLists.txt
-+++ b/products/libllbuild/CMakeLists.txt
-@@ -35,21 +35,21 @@ include_directories(BEFORE
-   ${CMAKE_CURRENT_SOURCE_DIR}/include)
- 
- install(DIRECTORY include/
--  DESTINATION include
-+  DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}"
-   COMPONENT llbuild
-   FILES_MATCHING
-   PATTERN "*.h")
- 
- install(DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/include/
--  DESTINATION include
-+  DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}"
-   COMPONENT llbuild
-   FILES_MATCHING
-   PATTERN "*.h")
- 
- install(TARGETS llbuild
--  ARCHIVE DESTINATION lib${LLBUILD_LIBDIR_SUFFIX}
--  LIBRARY DESTINATION lib${LLBUILD_LIBDIR_SUFFIX}
--  RUNTIME DESTINATION bin
-+  ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
-+  LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
-+  RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
-   COMPONENT llbuild)
- set_property(GLOBAL APPEND PROPERTY LLBuild_EXPORTS llbuild)
- 
-diff --git a/products/llbuildSwift/CMakeLists.txt b/products/llbuildSwift/CMakeLists.txt
-index f3cb1056..d20c5891 100644
---- a/products/llbuildSwift/CMakeLists.txt
-+++ b/products/llbuildSwift/CMakeLists.txt
-@@ -62,9 +62,9 @@ set_target_properties(llbuildSwift PROPERTIES
-   INTERFACE_INCLUDE_DIRECTORIES "${CMAKE_CURRENT_BINARY_DIR};${PROJECT_SOURCE_DIR}/products/libllbuild/include")
- 
- install(TARGETS llbuildSwift
--  ARCHIVE DESTINATION lib/swift/pm/llbuild COMPONENT libllbuildSwift
--  LIBRARY DESTINATION lib/swift/pm/llbuild COMPONENT libllbuildSwift
--  RUNTIME DESTINATION bin COMPONENT libllbuildSwift)
-+  ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}" COMPONENT libllbuildSwift
-+  LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}" COMPONENT libllbuildSwift
-+  RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}" COMPONENT libllbuildSwift)
- set_property(GLOBAL APPEND PROPERTY LLBuild_EXPORTS llbuildSwift)
- 
- # Add install target.
--- 
-2.54.0
-
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-llbuild/patches/6.3/default.nix b/pkgs/development/compilers/swift/by-name/sw/swift-llbuild/patches/6.3/default.nix
deleted file mode 100644
index 1c7a631e2e51..000000000000
--- a/pkgs/development/compilers/swift/by-name/sw/swift-llbuild/patches/6.3/default.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{ }:
-
-[ ./0001-gnu-install-dirs.patch ]
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-llbuild/patches/6.4/0001-gnu-install-dirs.patch b/pkgs/development/compilers/swift/by-name/sw/swift-llbuild/patches/6.4/0001-gnu-install-dirs.patch
new file mode 100644
index 000000000000..9ea5521e6d84
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-llbuild/patches/6.4/0001-gnu-install-dirs.patch
@@ -0,0 +1,61 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sat, 6 Dec 2025 20:09:51 -0500
+Subject: [PATCH] gnu-install-dirs
+
+---
+ products/libllbuild/CMakeLists.txt   | 10 +++++-----
+ products/llbuildSwift/CMakeLists.txt |  6 +++---
+ 2 files changed, 8 insertions(+), 8 deletions(-)
+
+diff --git a/products/libllbuild/CMakeLists.txt b/products/libllbuild/CMakeLists.txt
+index a821478b..b2ec18bd 100644
+--- a/products/libllbuild/CMakeLists.txt
++++ b/products/libllbuild/CMakeLists.txt
+@@ -35,21 +35,21 @@ include_directories(BEFORE
+   ${CMAKE_CURRENT_SOURCE_DIR}/include)
+ 
+ install(DIRECTORY include/
+-  DESTINATION include
++  DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}"
+   COMPONENT llbuild
+   FILES_MATCHING
+   PATTERN "*.h")
+ 
+ install(DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/include/
+-  DESTINATION include
++  DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}"
+   COMPONENT llbuild
+   FILES_MATCHING
+   PATTERN "*.h")
+ 
+ install(TARGETS llbuild
+-  ARCHIVE DESTINATION lib${LLBUILD_LIBDIR_SUFFIX}
+-  LIBRARY DESTINATION lib${LLBUILD_LIBDIR_SUFFIX}
+-  RUNTIME DESTINATION bin
++  ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
++  LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
++  RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
+   COMPONENT llbuild)
+ set_property(GLOBAL APPEND PROPERTY LLBuild_EXPORTS llbuild)
+ 
+diff --git a/products/llbuildSwift/CMakeLists.txt b/products/llbuildSwift/CMakeLists.txt
+index f3cb1056..d20c5891 100644
+--- a/products/llbuildSwift/CMakeLists.txt
++++ b/products/llbuildSwift/CMakeLists.txt
+@@ -62,9 +62,9 @@ set_target_properties(llbuildSwift PROPERTIES
+   INTERFACE_INCLUDE_DIRECTORIES "${CMAKE_CURRENT_BINARY_DIR};${PROJECT_SOURCE_DIR}/products/libllbuild/include")
+ 
+ install(TARGETS llbuildSwift
+-  ARCHIVE DESTINATION lib/swift/pm/llbuild COMPONENT libllbuildSwift
+-  LIBRARY DESTINATION lib/swift/pm/llbuild COMPONENT libllbuildSwift
+-  RUNTIME DESTINATION bin COMPONENT libllbuildSwift)
++  ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}" COMPONENT libllbuildSwift
++  LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}" COMPONENT libllbuildSwift
++  RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}" COMPONENT libllbuildSwift)
+ set_property(GLOBAL APPEND PROPERTY LLBuild_EXPORTS llbuildSwift)
+ 
+ # Add install target.
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-llbuild/patches/6.4/default.nix b/pkgs/development/compilers/swift/by-name/sw/swift-llbuild/patches/6.4/default.nix
new file mode 100644
index 000000000000..1c7a631e2e51
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-llbuild/patches/6.4/default.nix
@@ -0,0 +1,3 @@
+{ }:
+
+[ ./0001-gnu-install-dirs.patch ]
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix
index faa145477caa..fe19823ad681 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-testing/package.nix
@@ -75,6 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
           -id "''${!outputLib}/lib/libTesting${sharedLibrary}"
         install_name_tool "''${!outputDev}/lib/swift/host/plugins/testing/libTestingMacros${buildSharedLibrary}" \
           -id "''${!outputDev}/lib/swift/host/plugins/testing/libTestingMacros${buildSharedLibrary}"
+
+        # See below.
+        mv "''${!outputLib}/lib/lib_Testing_UIKit.dylib" lib_Testing_UIKit.dylib
       ''
     else
       ''
@@ -83,6 +86,12 @@ stdenv.mkDerivation (finalAttrs: {
       ''
   );
 
+  # Work around the following error when creating the toolchain stubs.
+  #     lib/lib_Testing_UIKit.dylib' truncated or malformed object (node is not an export node in export trie data at node: 0x0)
+  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mv lib_Testing_UIKit.dylib "''${!outputLib}/lib/lib_Testing_UIKit.dylib"
+  '';
+
   __structuredAttrs = true;
 
   meta = {
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-testing/patches/0001-gnu-install-dirs.patch b/pkgs/development/compilers/swift/by-name/sw/swift-testing/patches/0001-gnu-install-dirs.patch
index caa75758e8c8..4f773ed981a1 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-testing/patches/0001-gnu-install-dirs.patch
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-testing/patches/0001-gnu-install-dirs.patch
@@ -18,7 +18,7 @@ index 38aeda61..2499a8db 100644
 -set(SwiftTesting_INSTALL_LIBDIR "${CMAKE_INSTALL_LIBDIR}/swift$<$<NOT:$<BOOL:${BUILD_SHARED_LIBS}>>:_static>/${SwiftTesting_PLATFORM_SUBDIR}$<$<AND:$<PLATFORM_ID:Darwin>,$<NOT:$<BOOL:${SwiftTesting_INSTALL_NESTED_SUBDIR}>>>:/testing>$<$<BOOL:${SwiftTesting_INSTALL_NESTED_SUBDIR}>:/${SwiftTesting_ARCH_SUBDIR}>")
 -set(SwiftTesting_INSTALL_SWIFTMODULEDIR "${CMAKE_INSTALL_LIBDIR}/swift$<$<NOT:$<BOOL:${BUILD_SHARED_LIBS}>>:_static>/${SwiftTesting_PLATFORM_SUBDIR}$<$<AND:$<PLATFORM_ID:Darwin>,$<NOT:$<BOOL:${SwiftTesting_INSTALL_NESTED_SUBDIR}>>>:/testing>")
 +set(SwiftTesting_INSTALL_LIBDIR "${CMAKE_INSTALL_LIBDIR}")
-+set(SwiftTesting_INSTALL_SWIFTMODULEDIR "@include@/lib/swift$<$<NOT:$<BOOL:${BUILD_SHARED_LIBS}>>:_static>/${SwiftTesting_PLATFORM_SUBDIR}$<$<AND:$<PLATFORM_ID:Darwin>,$<NOT:$<BOOL:${SwiftTesting_INSTALL_NESTED_SUBDIR}>>>:/testing>")
++set(SwiftTesting_INSTALL_SWIFTMODULEDIR "@include@/lib/swift$<$<NOT:$<BOOL:${BUILD_SHARED_LIBS}>>:_static>/${SwiftTesting_PLATFORM_SUBDIR}")
  
  add_compile_options($<$<COMPILE_LANGUAGE:Swift>:-no-toolchain-stdlib-rpath>)
  
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/package.nix
index 9d0d2b5efb2e..aa5590f94ddb 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/package.nix
@@ -8,6 +8,7 @@
   stdenv,
   swift,
   swift_sources,
+  swift_release,
 }:
 
 let
@@ -18,12 +19,9 @@ let
   };
 in
 
-# The version of swift-tools-protocols comes from Swift’s `update_checkout` script. It is unfortunately not tagged
-# using the `swift-<version>-RELEASE` convention other toolchain dependencies use.
-# See: https://github.com/swiftlang/swift/blob/main/utils/update_checkout/update-checkout-config.json
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-tools-protocols";
-  inherit (swift_sources.swift-tools-protocols) version;
+  version = swift_release;
 
   outputs = [
     "out"
@@ -33,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "swiftlang";
     repo = "swift-tools-protocols";
-    tag = swift_sources.swift-tools-protocols.version;
+    tag = "swift-${finalAttrs.version}-RELEASE";
     inherit (swift_sources.swift-tools-protocols) hash;
   };
 
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
index 63c71cd97a61..05ad8cfc87c3 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
@@ -3,6 +3,7 @@
   config,
   apple-sdk_14,
   apple-sdk_26,
+  apple-sdk_27,
   callPackage,
   llvmPackages,
   llvmPackages_upstream,
@@ -26,7 +27,11 @@ let
   includeTesting = swiftc.supportsMacros && swift-testing != null;
 
   # Need to use an older SDK if `swiftc` does not support macros.
-  propagated-sdk = if swiftc.supportsMacros then apple-sdk_26 else apple-sdk_14;
+  propagated-sdk =
+    if swiftc.supportsMacros then
+      (if lib.versions.majorMinor swift_release == "6.2" then apple-sdk_26 else apple-sdk_27)
+    else
+      apple-sdk_14;
 
   # The toolchain needs to propagate libdispatch with and without the Swift overlay to make sure it propagates
   # both the non-Swift shared libraries and the Swift overlay shared library.
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
index 469e752590d9..236aca93f157 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
@@ -2,6 +2,7 @@
   lib,
   apple-sdk_14,
   apple-sdk_26,
+  apple-sdk_27,
   bootstrapStage,
   buildSwiftPackages,
   cmake,
@@ -65,7 +66,11 @@ let
   isBootstrapToolchain62 = lib.versions.majorMinor swift_release == "6.2";
 
   # SDK versions past 14.x don’t work with the c++-based bootstrap compiler due to unconditionally exposing macros.
-  build-sdk = if bootstrapStage == 2 then apple-sdk_26 else apple-sdk_14;
+  build-sdk =
+    if bootstrapStage == 2 then
+      (if isBootstrapToolchain62 then apple-sdk_26 else apple-sdk_27)
+    else
+      apple-sdk_14;
 
   # `buildSwiftPackages` is always the previous stage. Building the stage 2 compiler requires linking against the
   # separately built stdlib because it does not build its own. Override the stage 1 compiler to use it.
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.2/default.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.2/default.nix
index da8a628820c7..e87de4207b5f 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.2/default.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.2/default.nix
@@ -24,10 +24,6 @@
   })
   # Use libdispatch from nixpkgs instead of building it in-tree
   ./0006-use-nixpkgs-libdispatch.patch
-  # The Swift JIT needs help finding dylibs when they are linked into the toolchain at `$out/lib`.
-  (replaceVars ./0007-Help-Swift-JIT-find-the-separate-stdlib-and-framewor.patch {
-    swiftPlatform = stdenv.hostPlatform.swift.platform;
-  })
   # Fix missing <cstdint> when building against libstdc++ 15
   (fetchpatch2 {
     url = "https://github.com/swiftlang/swift/commit/a5c727125e952839c373fe47e9f9e359db3d4d38.patch?full_index=1";
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.3/default.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.3/default.nix
deleted file mode 100644
index 36ef8061dc5a..000000000000
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.3/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  bootstrapStage,
-  fetchpatch2,
-  libllvm,
-  replaceVars,
-  stdenv,
-}:
-
-[
-  # ClangImporter needs help finding the location of libc and libc++ (and using it).
-  ../6.2/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
-  ../6.2/0002-Use-Nixpkgs-C-and-C-stdlib-paths-in-ClangImporter.patch
-  # Backport linking against an external swift-cmark.
-  # From https://github.com/swiftlang/swift/pull/70791.
-  ../6.2/0003-cmark-build-revamp.patch
-  # Fix compilation errors when building the SIL module during bootstrap.
-  # error: field has incomplete type 'clang::DeclContext::all_lookups_iterator'
-  # error: field has incomplete type 'clang::DeclContext::ddiag_iterator'
-  ../6.2/0004-sil-missing-headers.patch
-  # Use libLTO.dylib from the LLVM built for Swift
-  (replaceVars ../6.2/0005-specify-liblto-path.patch {
-    libllvm_path = lib.getLib libllvm;
-  })
-  # Use libdispatch from nixpkgs instead of building it in-tree
-  ../6.2/0006-use-nixpkgs-libdispatch.patch
-  # The Swift JIT needs help finding dylibs when they are linked into the toolchain at `$out/lib`.
-  (replaceVars ../6.2/0007-Help-Swift-JIT-find-the-separate-stdlib-and-framewor.patch {
-    swiftPlatform = stdenv.hostPlatform.swift.platform;
-  })
-  # Fix missing null-terminator on Linux, which results in a crash in `swift repl`.
-  (fetchpatch2 {
-    url = "https://github.com/swiftlang/swift/commit/cfbe70db5d1e65bed2388f97ee52f65719c812b3.patch?full_index=1";
-    hash = "sha256-XxdP3Qs2YfT20d5E216cOQy+fUgYQpwMDWSyl77NQHw=";
-  })
-]
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
new file mode 100644
index 000000000000..952957374407
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
@@ -0,0 +1,131 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sun, 4 Jan 2026 14:37:05 -0500
+Subject: [PATCH 1/9] Read C and C++ stdlib flags from the wrapped compiler
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+On most platforms supported by Nixpkgs, the C and C++ standard libraries
+are located separately and are not part of the sysroot, but Swift’s
+ClangImporter assumes they are part of the sysroot by default.
+
+While it is possible to create a sysroot for use with Swift, this has
+negative affects on every package that wants to use Swift and compile
+C++ code. The C++ library must be removed from the standard platform
+configuration, which makes adding Swift as a dependency too disruptive.
+---
+ lib/ClangImporter/ClangImporter.cpp     |  8 ++++
+ lib/ClangImporter/ClangIncludePaths.cpp |  9 +++++
+ lib/ClangImporter/ClangIncludePaths.h   | 51 +++++++++++++++++++++++++
+ 3 files changed, 68 insertions(+)
+
+diff --git a/lib/ClangImporter/ClangImporter.cpp b/lib/ClangImporter/ClangImporter.cpp
+index 2815b8baf4c..fcc047c9a18 100644
+--- a/lib/ClangImporter/ClangImporter.cpp
++++ b/lib/ClangImporter/ClangImporter.cpp
+@@ -624,6 +624,14 @@ void importer::getNormalInvocationArguments(
+     });
+   }
+ 
++  // Ensure libc is available. The C standard library is separate from the sysroot
++  // on most platforms in Nixpkgs. (Darwin is a prominent exception.)
++  addFlagsFromNixCC(invocationArgStrs, "libc-cflags");
++  
++  // Ensure the libc++ headers are available. The C++ standard library is separate
++  // from the sysroot on most platforms in Nixpkgs.
++  addFlagsFromNixCC(invocationArgStrs, "libcxx-cxxflags");
++
+   if (LangOpts.EnableCXXInterop) {
+     if (auto path = getCxxShimModuleMapPath(searchPathOpts, LangOpts, triple)) {
+       invocationArgStrs.push_back((Twine("-fmodule-map-file=") + *path).str());
+diff --git a/lib/ClangImporter/ClangIncludePaths.cpp b/lib/ClangImporter/ClangIncludePaths.cpp
+index 5bc725811f7..875f5be1024 100644
+--- a/lib/ClangImporter/ClangIncludePaths.cpp
++++ b/lib/ClangImporter/ClangIncludePaths.cpp
+@@ -191,6 +191,15 @@ ClangImporter::createClangArgs(const ClangImporterOptions &ClangImporterOpts,
+   for (const auto &each : ClangImporterOpts.ExtraArgs) {
+     clangArgs.push_back(each.c_str());
+   }
++
++  // Ensure libc is available. The C standard library is separate from the sysroot
++  // on most platforms in Nixpkgs. (Darwin is a prominent exception.)
++  addFlagsFromNixCC(clangArgs, "libc-cflags");
++  
++  // Ensure the libc++ headers are available. The C++ standard library is separate
++  // from the sysroot on most platforms in Nixpkgs.
++  addFlagsFromNixCC(clangArgs, "libcxx-cxxflags");
++
+   llvm::opt::InputArgList clangDriverArgs =
+       parseClangDriverArgs(clangDriver, clangArgs);
+   // If a sysroot was explicitly passed to Swift, make sure to pass it to the
+diff --git a/lib/ClangImporter/ClangIncludePaths.h b/lib/ClangImporter/ClangIncludePaths.h
+index 7f08397fa7d..69be98357d9 100644
+--- a/lib/ClangImporter/ClangIncludePaths.h
++++ b/lib/ClangImporter/ClangIncludePaths.h
+@@ -14,6 +14,8 @@
+ #define SWIFT_CLANG_INCLUDE_PATHS_H
+ 
+ #include "swift/AST/ASTContext.h"
++#include "llvm/ADT/StringRef.h"
++#include "llvm/Support/CommandLine.h"
+ 
+ namespace swift {
+ 
+@@ -23,4 +25,53 @@ getCxxShimModuleMapPath(SearchPathOptions &opts, const LangOptions &langOpts,
+ 
+ } // namespace swift
+ 
++template<typename T>
++void addFlagsFromNixCC(std::vector<T> &invocationArgStrs, const char* flagFile) {
++  auto swiftPath = llvm::sys::fs::getMainExecutable(nullptr, nullptr);
++
++  if (swiftPath != "") {
++    llvm::BumpPtrAllocator allocator;
++    llvm::StringSaver saver(allocator);
++    
++    // Read `flagFile` from Clang’s `nix-support` folder by finding it relative to the store
++    // location of `clang`, which is expected to be adjacent to Swift in `$out/bin`.
++    llvm::SmallString<256> clangPath = llvm::StringRef(swiftPath);
++    llvm::sys::path::remove_filename(clangPath);
++    llvm::sys::path::append(clangPath, "clang");
++    
++    llvm::SmallString<256> path;
++   
++    // This shouldn’t happen, but if `real_path` fails to resolve `clang`, give up.
++    if (llvm::sys::fs::real_path(clangPath, path, /*expand_tilde*/ true)) { return; }
++
++    llvm::sys::path::remove_filename(path);
++    llvm::sys::path::remove_filename(path);
++    llvm::sys::path::append(path, "nix-support", flagFile);
++
++    // Treat `flagFile` as a response file for Clang. Because Clang expects response
++    // files to be expanded already at this point, it has to be expanded manually.
++    if (auto buffer = llvm::vfs::getRealFileSystem()->getBufferForFile(path)) {
++      auto contents = (*buffer)->getMemBufferRef().getBuffer();
++      llvm::SmallVector<const char*> args;
++#if _WIN32
++      llvm::cl::TokenizeWindowsCommandLineNoCopy(contents, saver, args);
++#else
++      llvm::cl::TokenizeGNUCommandLine(contents, saver, args);
++#endif
++      for (auto arg : args) {
++        auto arg_str = [&arg = arg]() constexpr {
++          if constexpr (std::is_same<T, const char *>::value) {
++            // This leaks, but there doesn’t seem to be a better way.
++            auto len = std::strlen(arg) + 1;
++            return std::strncpy(new char[len], arg, len);
++          } else {
++            return arg;
++          }
++        }();
++        invocationArgStrs.push_back(arg_str);
++      }
++    }
++  }
++}
++
+ #endif // SWIFT_CLANG_INCLUDE_PATHS_H
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0006-use-nixpkgs-libdispatch.patch b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0006-use-nixpkgs-libdispatch.patch
new file mode 100644
index 000000000000..5ccb101c90d9
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0006-use-nixpkgs-libdispatch.patch
@@ -0,0 +1,83 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Fri, 13 Feb 2026 20:51:47 -0500
+Subject: [PATCH 6/9] use-nixpkgs-libdispatch
+
+---
+ CMakeLists.txt                           | 10 ++--------
+ stdlib/cmake/modules/StdlibOptions.cmake |  3 ---
+ stdlib/public/Concurrency/CMakeLists.txt | 16 ----------------
+ 3 files changed, 2 insertions(+), 27 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index c47789bc72e..7a09d3f241e 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -909,12 +909,6 @@ if(SWIFT_ENABLE_DISPATCH AND NOT CMAKE_SYSTEM_NAME STREQUAL "Darwin")
+   if(SWIFT_INCLUDE_TOOLS AND SWIFT_BUILD_SOURCEKIT)
+     set(SWIFT_BUILD_HOST_DISPATCH TRUE)
+   endif()
+-
+-  if(SWIFT_BUILD_HOST_DISPATCH)
+-    if(NOT EXISTS "${SWIFT_PATH_TO_LIBDISPATCH_SOURCE}")
+-      message(SEND_ERROR "SourceKit requires libdispatch on non-Darwin hosts.  Please specify SWIFT_PATH_TO_LIBDISPATCH_SOURCE")
+-    endif()
+-  endif()
+ endif()
+ 
+ file(STRINGS "utils/availability-macros.def" SWIFT_STDLIB_AVAILABILITY_DEFINITIONS)
+@@ -1538,8 +1532,8 @@ if (LLVM_ENABLE_DOXYGEN)
+   message(STATUS "Doxygen: enabled")
+ endif()
+ 
+-if(SWIFT_ENABLE_DISPATCH)
+-  include(Libdispatch)
++if(SWIFT_ENABLE_DISPATCH AND NOT CMAKE_SYSTEM_NAME STREQUAL "Darwin")
++  find_package(dispatch)
+ endif()
+ 
+ # Add all of the subdirectories, where we actually do work.
+diff --git a/stdlib/cmake/modules/StdlibOptions.cmake b/stdlib/cmake/modules/StdlibOptions.cmake
+index 74be44aca6a..2f3d7b0801e 100644
+--- a/stdlib/cmake/modules/StdlibOptions.cmake
++++ b/stdlib/cmake/modules/StdlibOptions.cmake
+@@ -221,9 +221,6 @@ if (SWIFT_ENABLE_EXPERIMENTAL_CONCURRENCY)
+ 
+    if (SWIFT_ENABLE_DISPATCH)
+      set(SWIFT_CONCURRENCY_USES_DISPATCH TRUE)
+-     if (NOT CMAKE_SYSTEM_NAME STREQUAL "Darwin" AND NOT EXISTS "${SWIFT_PATH_TO_LIBDISPATCH_SOURCE}")
+-       message(SEND_ERROR "Concurrency requires libdispatch on non-Darwin hosts.  Please specify SWIFT_PATH_TO_LIBDISPATCH_SOURCE")
+-     endif()
+    endif()
+ 
+   if(SWIFT_CONCURRENCY_USES_DISPATCH)
+diff --git a/stdlib/public/Concurrency/CMakeLists.txt b/stdlib/public/Concurrency/CMakeLists.txt
+index d93b9a6382c..5b8edd68c77 100644
+--- a/stdlib/public/Concurrency/CMakeLists.txt
++++ b/stdlib/public/Concurrency/CMakeLists.txt
+@@ -25,22 +25,6 @@ set(swift_concurrency_incorporate_object_libraries_so swiftThreading)
+ 
+ if("${SWIFT_CONCURRENCY_GLOBAL_EXECUTOR}" STREQUAL "dispatch")
+   if(NOT CMAKE_SYSTEM_NAME STREQUAL "Darwin")
+-    set(swift_concurrency_dispatch_include_directories
+-      ${SWIFT_PATH_TO_LIBDISPATCH_SOURCE})
+-    if(TARGET dispatch)
+-      get_target_property(dispatch_include_directories
+-        dispatch INTERFACE_INCLUDE_DIRECTORIES)
+-      if(dispatch_include_directories)
+-        list(APPEND swift_concurrency_dispatch_include_directories
+-          ${dispatch_include_directories})
+-      endif()
+-    endif()
+-    list(REMOVE_DUPLICATES swift_concurrency_dispatch_include_directories)
+-    foreach(directory ${swift_concurrency_dispatch_include_directories})
+-      list(APPEND SWIFT_RUNTIME_CONCURRENCY_C_FLAGS
+-        "-I${directory}")
+-    endforeach()
+-
+     # FIXME: we can't rely on libdispatch having been built for the
+     # target at this point in the process.  Currently, we're relying
+     # on soft-linking.
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0008-Disable-availability-checking-when-building-the-Runt.patch b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0008-Disable-availability-checking-when-building-the-Runt.patch
new file mode 100644
index 000000000000..3a3cfada5b04
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0008-Disable-availability-checking-when-building-the-Runt.patch
@@ -0,0 +1,31 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Thu, 24 Sep 2026 20:02:54 -0400
+Subject: [PATCH 8/9] Disable availability checking when building the Runtime
+ module
+
+We want to keep strict availability enabled so that the stdlib modules
+and text-based stubs match what is deployed with the OS and shipped in
+the SDK, but we need to be able to build the stdlib to generate those
+modules and stubs. Disabling the checks lets us do that.
+---
+ stdlib/public/RuntimeModule/CMakeLists.txt | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/stdlib/public/RuntimeModule/CMakeLists.txt b/stdlib/public/RuntimeModule/CMakeLists.txt
+index 43742dbf48d..0137f07bfe0 100644
+--- a/stdlib/public/RuntimeModule/CMakeLists.txt
++++ b/stdlib/public/RuntimeModule/CMakeLists.txt
+@@ -104,7 +104,8 @@ set(runtime_compile_flags
+   "-Xcc;-I${CMAKE_BINARY_DIR}/include"
+   "-Xcc;-I${SWIFT_STDLIB_SOURCE_DIR}/public/RuntimeModule/modules"
+   "-disable-upcoming-feature;MemberImportVisibility"
+-  "-enable-experimental-feature;Reparenting")
++  "-enable-experimental-feature;Reparenting"
++  "-Xfrontend;-disable-availability-checking")
+ 
+ ###TODO: Add these when we add static linking support
+ #
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0009-Fix-_Differentiation-module-build-on-Darwin.patch b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0009-Fix-_Differentiation-module-build-on-Darwin.patch
new file mode 100644
index 000000000000..003d14edcc99
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0009-Fix-_Differentiation-module-build-on-Darwin.patch
@@ -0,0 +1,41 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Thu, 24 Sep 2026 21:46:45 -0400
+Subject: [PATCH 9/9] Fix _Differentiation module build on Darwin
+
+Without this, it can fail to find the _Builtin_float module. This
+presumably used to work due to the SDK overlay, which is no longer
+built (see: https://github.com/swiftlang/swift/pull/81726).
+---
+ stdlib/public/Differentiation/CMakeLists.txt | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/stdlib/public/Differentiation/CMakeLists.txt b/stdlib/public/Differentiation/CMakeLists.txt
+index f7149eacb0a..8f1579406b7 100644
+--- a/stdlib/public/Differentiation/CMakeLists.txt
++++ b/stdlib/public/Differentiation/CMakeLists.txt
+@@ -16,6 +16,8 @@ else()
+ set(swiftDifferentiationSIMDFiles)
+ endif()
+ 
++set(swiftDifferentiationDarwinDependencies _Builtin_float)
++
+ add_swift_target_library(swift_Differentiation ${SWIFT_STDLIB_LIBRARY_BUILD_TYPES} IS_STDLIB
+   Differentiable.swift
+   DifferentialOperators.swift
+@@ -31,6 +33,12 @@ add_swift_target_library(swift_Differentiation ${SWIFT_STDLIB_LIBRARY_BUILD_TYPE
+     TgmathDerivatives.swift.gyb
+     ${swiftDifferentiationSIMDFiles}
+ 
++  SWIFT_MODULE_DEPENDS_OSX ${swiftDifferentiationDarwinDependencies}
++  SWIFT_MODULE_DEPENDS_IOS ${swiftDifferentiationDarwinDependencies}
++  SWIFT_MODULE_DEPENDS_TVOS ${swiftDifferentiationDarwinDependencies}
++  SWIFT_MODULE_DEPENDS_WATCHOS ${swiftDifferentiationDarwinDependencies}
++  SWIFT_MODULE_DEPENDS_XROS ${swiftDifferentiationDarwinDependencies}
++
+   SWIFT_MODULE_DEPENDS_ANDROID Android
+   SWIFT_MODULE_DEPENDS_LINUX Glibc
+   SWIFT_MODULE_DEPENDS_LINUX_STATIC Musl
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/default.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/default.nix
new file mode 100644
index 000000000000..370b353ad998
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  bootstrapStage,
+  fetchpatch2,
+  libllvm,
+  replaceVars,
+  stdenv,
+}:
+
+[
+  # ClangImporter needs help finding the location of libc and libc++ (and using it).
+  ./0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
+  ../6.2/0002-Use-Nixpkgs-C-and-C-stdlib-paths-in-ClangImporter.patch
+  # Backport linking against an external swift-cmark.
+  # From https://github.com/swiftlang/swift/pull/70791.
+  ../6.2/0003-cmark-build-revamp.patch
+  # Fix compilation errors when building the SIL module during bootstrap.
+  # error: field has incomplete type 'clang::DeclContext::all_lookups_iterator'
+  # error: field has incomplete type 'clang::DeclContext::ddiag_iterator'
+  ../6.2/0004-sil-missing-headers.patch
+  # Use libLTO.dylib from the LLVM built for Swift
+  (replaceVars ../6.2/0005-specify-liblto-path.patch {
+    libllvm_path = lib.getLib libllvm;
+  })
+  # Use libdispatch from nixpkgs instead of building it in-tree
+  ./0006-use-nixpkgs-libdispatch.patch
+  # We need to be able to build the stdlib on Darwin even if we don’t use most of it because we need to be able to
+  # generate the text-based stubs and module definitions for use with the system frameworks.
+  #
+  # Swift 6.4 adds availability annotations to the Backtracing APIs. While it is possible to change the OS version used
+  # to make this build (see: https://github.com/swiftlang/swift/commit/c432e9df61858bc8372ff06a855d34c9448ff93e), we
+  # want the versions in the module interfaces to match those shipped with Xcode and the SDK.
+  #
+  # Disabling the checks while keeping the annotations lets us do that.
+  ./0008-Disable-availability-checking-when-building-the-Runt.patch
+  # Building the _Differentiation module needs _Builtin_float on Darwin.
+  ./0009-Fix-_Differentiation-module-build-on-Darwin.patch
+]
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
index b951c255c6c2..e3f78b7d15e4 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
@@ -3,7 +3,6 @@
   callPackage,
   cmake,
   fetchFromGitHub,
-  fetchpatch2,
   llvmPackages,
   ninja,
   replaceVars,
@@ -71,8 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./patches/0001-gnu-install-dirs.patch
-    # Use swift-corelibs-xctest even on Darwin (because XCTest.framework is not available in nixpkgs).
-    ./patches/0002-darwin-swift-corelibs-xctest.patch
     # SwiftPM tries to use `sandbox-exec` for sandboxing, which will fail when it is run in the Nix sandbox.
     ./patches/0003-disable-sandbox.patch
     # SwiftPM falls back to looking for manifests and plugins in the Swift compiler location. Find them in $out.
@@ -93,13 +90,12 @@ stdenv.mkDerivation (finalAttrs: {
     })
     # SwiftPM tries to find Clang via `CC`, but that can be GCC on Linux, which doesn’t actually work with SwiftPM.
     ./patches/0011-Always-find-Clang-in-the-toolchain.patch
-    # Build missing `swift-package-collection` and `swift-package-registry` binaries.
-    (fetchpatch2 {
-      url = "https://github.com/swiftlang/swift-package-manager/commit/e1910f814cc1be40c709c3987a29488b9bee2f92.patch?full_index=1";
-      hash = "sha256-4Ew/cKlk+Zn8cIQvh0jQy4Fz+xGYBYwch4+SBu1nKpI=";
-    })
     # Include the Darwin testing helper in the CMake-built package.
     ./patches/0012-Build-and-install-the-Darwin-testing-helper-for-the-.patch
+    # SwiftPM makes assumptions about where the toolchain is that don’t hold in Nixpkgs.
+    (replaceVars ./patches/0013-Help-SwiftPM-find-the-toolchain-in-the-store.patch {
+      store-dir = builtins.storeDir;
+    })
   ];
 
   postPatch = ''
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0002-darwin-swift-corelibs-xctest.patch b/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0002-darwin-swift-corelibs-xctest.patch
deleted file mode 100644
index da49de64f7fc..000000000000
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0002-darwin-swift-corelibs-xctest.patch
+++ /dev/null
@@ -1,102 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Sat, 13 Dec 2025 22:57:10 -0500
-Subject: [PATCH 02/11] darwin-swift-corelibs-xctest
-
----
- .../Commands/Utilities/TestingSupport.swift   | 65 -------------------
- 1 file changed, 65 deletions(-)
-
-diff --git a/Sources/Commands/Utilities/TestingSupport.swift b/Sources/Commands/Utilities/TestingSupport.swift
-index 2d6d12beb..e8348bd72 100644
---- a/Sources/Commands/Utilities/TestingSupport.swift
-+++ b/Sources/Commands/Utilities/TestingSupport.swift
-@@ -29,46 +29,6 @@ import func TSCBasic.withTemporaryFile
- /// Note: In the long term this should be factored into a reusable module that
- /// can run and report results on tests from both CLI and libSwiftPM API.
- enum TestingSupport {
--    /// Locates XCTestHelper tool inside the libexec directory and bin directory.
--    /// Note: It is a fatalError if we are not able to locate the tool.
--    ///
--    /// - Returns: Path to XCTestHelper tool.
--    static func xctestHelperPath(swiftCommandState: SwiftCommandState) throws -> AbsolutePath {
--        var triedPaths = [AbsolutePath]()
--
--        func findXCTestHelper(swiftBuildPath: AbsolutePath) -> AbsolutePath? {
--            // XCTestHelper tool is installed in libexec.
--            let maybePath = swiftBuildPath.parentDirectory.parentDirectory.appending(
--                components: "libexec", "swift", "pm", "swiftpm-xctest-helper"
--            )
--            if swiftCommandState.fileSystem.isFile(maybePath) {
--                return maybePath
--            } else {
--                triedPaths.append(maybePath)
--                return nil
--            }
--        }
--
--        if let firstCLIArgument = CommandLine.arguments.first {
--            let runningSwiftBuildPath = try AbsolutePath(validating: firstCLIArgument, relativeTo: swiftCommandState.originalWorkingDirectory)
--            if let xctestHelperPath = findXCTestHelper(swiftBuildPath: runningSwiftBuildPath) {
--                return xctestHelperPath
--            }
--        }
--
--        // This will be true during swiftpm development or when using swift.org toolchains.
--        let xcodePath = try AsyncProcess.checkNonZeroExit(args: "/usr/bin/xcode-select", "--print-path").spm_chomp()
--        let installedSwiftBuildPath = try AsyncProcess.checkNonZeroExit(
--            args: "/usr/bin/xcrun", "--find", "swift-build",
--            environment: ["DEVELOPER_DIR": xcodePath]
--        ).spm_chomp()
--        if let xctestHelperPath = findXCTestHelper(swiftBuildPath: try AbsolutePath(validating: installedSwiftBuildPath)) {
--            return xctestHelperPath
--        }
--
--        throw InternalError("XCTestHelper binary not found, tried \(triedPaths.map { $0.pathString }.joined(separator: ", "))")
--    }
--
-     static func getTestSuites(
-         in testProducts: [BuiltTestProduct],
-         swiftCommandState: SwiftCommandState,
-@@ -112,30 +72,6 @@ enum TestingSupport {
-     ) throws -> [TestSuite] {
-         // Run the correct tool.
-         var args = [String]()
--        #if os(macOS)
--        let data: String = try withTemporaryFile { tempFile in
--            args = [try Self.xctestHelperPath(swiftCommandState: swiftCommandState).pathString, path.pathString, tempFile.path.pathString]
--            let env = try Self.constructTestEnvironment(
--                toolchain: try swiftCommandState.getTargetToolchain(),
--                destinationBuildParameters: swiftCommandState.buildParametersForTest(
--                    enableCodeCoverage: enableCodeCoverage,
--                    shouldSkipBuilding: shouldSkipBuilding,
--                    experimentalTestOutput: experimentalTestOutput
--                ).productsBuildParameters,
--                sanitizers: sanitizers,
--                library: .xctest
--            )
--            try Self.runProcessWithExistenceCheck(
--                path: path,
--                fileSystem: swiftCommandState.fileSystem,
--                args: args,
--                env: env
--            )
--
--            // Read the temporary file's content.
--            return try swiftCommandState.fileSystem.readFileContents(AbsolutePath(tempFile.path))
--        }
--        #else
-         let env = try Self.constructTestEnvironment(
-             toolchain: try swiftCommandState.getTargetToolchain(),
-             destinationBuildParameters: swiftCommandState.buildParametersForTest(
-@@ -152,7 +88,6 @@ enum TestingSupport {
-             args: args,
-             env: env
-         )
--        #endif
-         // Parse json and return TestSuites.
-         return try TestSuite.parse(jsonString: data, context: args.joined(separator: " "))
-     }
--- 
-2.54.0
-
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0004-fix-backdeploy-rpath.patch b/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0004-fix-backdeploy-rpath.patch
deleted file mode 100644
index 8cced022a02a..000000000000
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0004-fix-backdeploy-rpath.patch
+++ /dev/null
@@ -1,56 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Sat, 13 Dec 2025 22:57:55 -0500
-Subject: [PATCH 04/11] fix-backdeploy-rpath
-
----
- Sources/Build/BuildDescription/ProductBuildDescription.swift | 5 ++---
- Sources/SPMBuildCore/Plugins/DefaultPluginScriptRunner.swift | 2 +-
- Sources/_InternalTestSupport/Toolchain.swift                 | 2 +-
- 3 files changed, 4 insertions(+), 5 deletions(-)
-
-diff --git a/Sources/Build/BuildDescription/ProductBuildDescription.swift b/Sources/Build/BuildDescription/ProductBuildDescription.swift
-index f8d80671d..9b23a8a62 100644
---- a/Sources/Build/BuildDescription/ProductBuildDescription.swift
-+++ b/Sources/Build/BuildDescription/ProductBuildDescription.swift
-@@ -324,9 +324,8 @@ public final class ProductBuildDescription: SPMBuildCore.ProductBuildDescription
-                 if macOSSupportedPlatform.version.major < 12 {
-                     // When deploying to macOS prior to macOS 12, add an rpath to the
-                     // back-deployed concurrency libraries.
--                    let backDeployedStdlib = try buildParameters.toolchain.macosSwiftStdlib
--                        .parentDirectory
--                        .parentDirectory
-+                    let backDeployedStdlib = try AbsolutePath(validating: "@swift-lib@")
-+                        .appending("lib")
-                         .appending("swift-5.5")
-                         .appending("macosx")
-                     args += ["-Xlinker", "-rpath", "-Xlinker", backDeployedStdlib.pathString]
-diff --git a/Sources/SPMBuildCore/Plugins/DefaultPluginScriptRunner.swift b/Sources/SPMBuildCore/Plugins/DefaultPluginScriptRunner.swift
-index 47854bdc6..4ebab138d 100644
---- a/Sources/SPMBuildCore/Plugins/DefaultPluginScriptRunner.swift
-+++ b/Sources/SPMBuildCore/Plugins/DefaultPluginScriptRunner.swift
-@@ -177,7 +177,7 @@ public struct DefaultPluginScriptRunner: PluginScriptRunner, Cancellable {
-         }
-         else {
-             // Add an `-rpath` so the Swift 5.5 fallback libraries can be found.
--            let swiftSupportLibPath = self.toolchain.swiftCompilerPathForManifests.parentDirectory.parentDirectory.appending(components: "lib", "swift-5.5", "macosx")
-+            let swiftSupportLibPath = try! AbsolutePath(validating: "@swift-lib@").appending(components: "lib", "swift-5.5", "macosx")
-             commandLine += ["-Xlinker", "-rpath", "-Xlinker", swiftSupportLibPath.pathString]
-         }
-         #endif
-diff --git a/Sources/_InternalTestSupport/Toolchain.swift b/Sources/_InternalTestSupport/Toolchain.swift
-index 5746ae53d..8a3916976 100644
---- a/Sources/_InternalTestSupport/Toolchain.swift
-+++ b/Sources/_InternalTestSupport/Toolchain.swift
-@@ -77,7 +77,7 @@ extension UserToolchain {
-                     try localFileSystem.writeFileContents(inputPath, string: "public func foo() async {}\nTask { await foo() }")
-                     let outputPath = tmpPath.appending("foo")
-                     let toolchainPath = self.swiftCompilerPath.parentDirectory.parentDirectory
--                    let backDeploymentLibPath = toolchainPath.appending(components: "lib", "swift-5.5", "macosx")
-+                    let backDeploymentLibPath = try! AbsolutePath(validating: "@swift-lib@").appending(components: "lib", "swift-5.5", "macosx")
-                     try AsyncProcess.checkNonZeroExit(arguments: ["/usr/bin/xcrun", "--toolchain", toolchainPath.pathString, "swiftc", inputPath.pathString, "-Xlinker", "-rpath", "-Xlinker", backDeploymentLibPath.pathString, "-o", outputPath.pathString])
-                     try AsyncProcess.checkNonZeroExit(arguments: [outputPath.pathString])
-                 }
--- 
-2.54.0
-
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0009-add-missing-libraries.patch b/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0009-add-missing-libraries.patch
index 0f4742608227..94a6a1978f6a 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0009-add-missing-libraries.patch
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0009-add-missing-libraries.patch
@@ -1,7 +1,7 @@
 From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
 From: Randy Eckenrode <randy@largeandhighquality.com>
 Date: Sat, 13 Dec 2025 22:59:57 -0500
-Subject: [PATCH 09/11] add-missing-libraries
+Subject: [PATCH 09/13] add-missing-libraries
 
 ---
  Sources/PackageSigning/CMakeLists.txt    | 1 +
@@ -21,18 +21,18 @@ index 13a7b8cd5..d00c7d01e 100644
    TSCUtility
    X509)
 diff --git a/Sources/SwiftBuildSupport/CMakeLists.txt b/Sources/SwiftBuildSupport/CMakeLists.txt
-index 8b6a335b3..27324e225 100644
+index 7f286e778..57c60664c 100644
 --- a/Sources/SwiftBuildSupport/CMakeLists.txt
 +++ b/Sources/SwiftBuildSupport/CMakeLists.txt
-@@ -22,6 +22,7 @@ add_library(SwiftBuildSupport STATIC
+@@ -24,6 +24,7 @@ add_library(SwiftBuildSupport
    SwiftBuildSystem.swift
    SwiftBuildSystemMessageHandler.swift)
  target_link_libraries(SwiftBuildSupport PUBLIC
 +  ArgumentParser
+   Basics
    Build
    DriverSupport
-   TSCBasic
-@@ -29,6 +30,11 @@ target_link_libraries(SwiftBuildSupport PUBLIC
+@@ -32,6 +33,11 @@ target_link_libraries(SwiftBuildSupport PUBLIC
    PackageGraph
    SwiftBuild::SwiftBuild
    SwiftBuild::SWBBuildService
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0013-Help-SwiftPM-find-the-toolchain-in-the-store.patch b/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0013-Help-SwiftPM-find-the-toolchain-in-the-store.patch
new file mode 100644
index 000000000000..79258770617a
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0013-Help-SwiftPM-find-the-toolchain-in-the-store.patch
@@ -0,0 +1,57 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Fri, 25 Sep 2026 20:49:51 -0400
+Subject: [PATCH 12/13] Help SwiftPM find the toolchain in the store
+
+---
+ Sources/PackageModel/Toolchain.swift | 31 +++++++++++++++++-----------
+ 1 file changed, 19 insertions(+), 12 deletions(-)
+
+diff --git a/Sources/PackageModel/Toolchain.swift b/Sources/PackageModel/Toolchain.swift
+index 93d19bf55..c2ccbe71d 100644
+--- a/Sources/PackageModel/Toolchain.swift
++++ b/Sources/PackageModel/Toolchain.swift
+@@ -112,21 +112,28 @@ extension Toolchain {
+     public var toolchainDir: AbsolutePath {
+         get throws {
+             let compilerPath = try resolveSymlinks(swiftCompilerPath)
+-            let os = ProcessInfo.hostOperatingSystem
+-            switch os {
+-            case .windows, .macOS, .linux, .android:
++            // If the compiler is in the store, assume the whole toolchain is in the store.
++            if compilerPath.isDescendant(of: try AbsolutePath(validating: "@store-dir@")) {
+                 return compilerPath
+                     .parentDirectory // bin
+-                    .parentDirectory // usr
+                     .parentDirectory // <toolchain>
+-            case .freebsd, .openbsd:
+-                return compilerPath
+-                    .parentDirectory // bin
+-                    .parentDirectory // local
+-                    .parentDirectory // usr
+-                    .parentDirectory // <toolchain>
+-            case .unknown:
+-                throw UnknownToolchainLayout(os: os)
++            } else {
++                let os = ProcessInfo.hostOperatingSystem
++                switch os {
++                case .windows, .macOS, .linux, .android:
++                        return compilerPath
++                            .parentDirectory // bin
++                            .parentDirectory // usr
++                            .parentDirectory // <toolchain>
++                case .freebsd, .openbsd:
++                    return compilerPath
++                        .parentDirectory // bin
++                        .parentDirectory // local
++                        .parentDirectory // usr
++                        .parentDirectory // <toolchain>
++                case .unknown:
++                    throw UnknownToolchainLayout(os: os)
++                }
+             }
+         }
+     }
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift/sources.json b/pkgs/development/compilers/swift/sources.json
index c77447eb547b..9c48604a0f6a 100644
--- a/pkgs/development/compilers/swift/sources.json
+++ b/pkgs/development/compilers/swift/sources.json
@@ -1,76 +1,75 @@
 {
   "llvm-project": {
-    "hash": "sha256-b+0G3b5f/i+4SgLV0nsZte5pc/tHd9fVIOPAxWInQXs="
+    "hash": "sha256-EzSgVCdEYtrrC9fjqUVu4ALp8FmtwgLfLzL/pMQKb/4="
   },
   "sourcekit-lsp": {
-    "hash": "sha256-vjVcsxFCg1s8L96HSllgGGVpOQeHAWfVnLmUcP05F/o=",
+    "hash": "sha256-/uAkOzNRRFkUC+qYntBytcEcWWBEpH5hsko0LR3Skhs=",
     "swiftpmDeps": {
-      "hash": "sha256-tH0dajTSHa7/wwJFA8CVsuB/9Lhojsb4fmx+reIpR88="
+      "hash": "sha256-p12/b/OR+etd7W22ERxkyxCuSEKTifRrYzPEKhj2BN8="
     }
   },
   "swift": {
-    "hash": "sha256-7/jT/U0sOsr4iWnCluyUWjnD/XH5CnPyAG9EQ+Nq+tI="
+    "hash": "sha256-X3jFUJiASISZmqVR1aiHF0nDL15fiIupsIUMjOTtBCM="
   },
   "swift-build": {
-    "hash": "sha256-UW6OD3WyAuN1/vkzlANfWr9lJ2x9mLFgdYC8pwbVqjE="
+    "hash": "sha256-LWsynfSRHsDD7YLUyRJwbSejHYQZsAi6h3b8eB6DRYw="
   },
   "swift-corelibs-foundation": {
-    "hash": "sha256-Dm/oYkNRevXBBP1+xOgZm3/QjRLQBjk58mXt9N/sPAY="
+    "hash": "sha256-6CfeV+h9/o/o5rQIirbO4FvvD5qvr/b/BhCeN2OITGk="
   },
   "swift-corelibs-libdispatch": {
-    "hash": "sha256-7UxacHkvbyt51I1WT2wWR1GDrHdknlnYWF9yF8GusQc="
+    "hash": "sha256-PMm98aW2yJsUDysZ0CJFRyZ8/UZ5uJ14UytQ9KNBUeE="
   },
   "swift-corelibs-xctest": {
-    "hash": "sha256-68OKhvLKwXPZNvuFkcZsqyeVE4YlLXp5+sHfns3EGKM="
+    "hash": "sha256-eRBwBuC9Wyfib7n+t+hIhbOXmoc4TrdLXsdKC/1XC24="
   },
   "swift-docc": {
-    "hash": "sha256-wRHy4yeq+LAUU7dDPc3kUT1BP9ZONl1qmfrYffuR5tQ=",
+    "hash": "sha256-WtoAQHb+vT6QzsoYFnaotZxCQrgAteyfHsUWFi9nNXg=",
     "swiftpmDeps": {
-      "hash": "sha256-DxF71QOqtWv9slEiE2u8dy7tT7wWl0bbkWkNVCFbUk8="
+      "hash": "sha256-6cGV6UdJ/uqJjCutg+YIqT3uMpcsLgLvYPVFCoK1L0E="
     }
   },
   "swift-docc-render": {
-    "hash": "sha256-pF+sot+YDT/AjeMrNmdG3/T5VlhPewDcpG6B+Q9dLRk=",
+    "hash": "sha256-QMCtOWour2tfPIujtIZ/da/JS61U1tl4nR3KR6jm7M4=",
     "npmDeps": {
-      "hash": "sha256-10RbVbf8lA4Glqw9NZGRCFmpE660UfbTBllIKJYQ+U8="
+      "hash": "sha256-DDBIWmxzsDm5pShHNIC9rC0ThN3CU1cabZIdiKI46Yo="
     },
-    "rev": "2d3a3b924f889fa3d5ea7d8eb8b0daad211acc21"
+    "rev": "5a0395a50f0bd8b7df71a10f2558c1689809b8e9"
   },
   "swift-driver": {
-    "hash": "sha256-XilPErlnLI7JOnEQM3zEieyo+0/7q2hYfHfnDBtP7qE="
+    "hash": "sha256-xqzjR+YdhbB8wN6OfzMPDh0lXj//dVd811gBJ3EwNL0="
   },
   "swift-experimental-string-processing": {
-    "hash": "sha256-ENnaw/1UN9PnVLTZujtpfGs5d1e3Z+5Z6EjiwM/8alU="
+    "hash": "sha256-PG9BZPzK13jw8XeVbcgzxYTlc9UJhKheXPDRm8NheEM="
   },
   "swift-format": {
-    "hash": "sha256-YkOsFWaQJU786L9OB/n9jOL5G303cz0q62dw3yFWkA0=",
+    "hash": "sha256-cn7YyQHXsphl1M4kv0mo0F/G9pH8BVBMPtZWPkqIGTk=",
     "swiftpmDeps": {
-      "hash": "sha256-7Og56LggJPO8G7GVNCBhbLg/8iv+aR5L0Zi9bSELSM8="
+      "hash": "sha256-p4YCMFzNL43AE36YJyRVwrx6z06HCUH0BRQ4dJsneic="
     }
   },
   "swift-foundation": {
-    "hash": "sha256-sXlA1n7SmgneUxsS7+/xNwbIOyGvLmofNXxrIG1Pq9w="
+    "hash": "sha256-0l1v6XrXw6kVFeKVWWAMNEvSJDFrkmAgmTmSZb3MQYw="
   },
   "swift-foundation-icu": {
     "hash": "sha256-+Syca40t4KYTs6Y0qgfntziUebEmHdq1tNNbLau4bwc="
   },
   "swift-llbuild": {
-    "hash": "sha256-w+pZRXiGSHsxK+ewMdfX49rAJYfZ9wOql/vUGLXpJvo="
+    "hash": "sha256-w4P8eMRe+9pMuRQURmku7Z6MrPlLSDqMXuvVkUJHfiw="
   },
   "swift-package-manager": {
-    "hash": "sha256-34mm8hYEvYuvmtkEBQDzluJSHsiwzmGWuO3ZgWnFjzg="
+    "hash": "sha256-Gu5NFuowFzdZuj/qraR3RjBFCsrvDWjGoiSNYHJTY5g="
   },
   "swift-syntax": {
-    "hash": "sha256-zr+2MlGncEu1bEQwUUxlySDx4XOyK+LnX1SRbtm9ERc="
+    "hash": "sha256-qRs7x0c8RSIC7yXjUDnF6HaEhkWsXPeAoLa9Tc538cI="
   },
   "swift-testing": {
-    "hash": "sha256-lXeFJcKRzoRpUYLrQT+5MITb36hSH/dXjBm4w0RispI="
+    "hash": "sha256-xxXEcYf89+gbO1IQgaqQCXZ5he9apihTRe/PMaaDI7g="
   },
   "swift-tools-protocols": {
-    "hash": "sha256-q/S95ozgWkzYm3awDmAC5Obnur4OQp8aO2gstrwCOnE=",
-    "version": "0.0.9"
+    "hash": "sha256-qhBb54P5aJ/BB1dEQcy78crxV/jGld25jNsusq3pVMw="
   },
   "swift-tools-support-core": {
-    "hash": "sha256-LAboqDVEoz2Sgp3BIrasS2DVmiug89yAioJ/mFIVIjA="
+    "hash": "sha256-7gZxQOlklLEVjyxsPp543gajJm/I9F7AxbLYzbJJMQo="
   }
 }
diff --git a/pkgs/development/compilers/swift/swift-version b/pkgs/development/compilers/swift/swift-version
index 7849b73dc743..19b860c1872d 100644
--- a/pkgs/development/compilers/swift/swift-version
+++ b/pkgs/development/compilers/swift/swift-version
@@ -1 +1 @@
-6.3.3
+6.4.0
