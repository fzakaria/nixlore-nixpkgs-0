From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] swiftPackages_ng.swift: include testing libraries in the toolchain
Date: Sun, 30 Aug 2026 03:42:58 +0000
Message-ID: <557896.patch.0f4a90941a45@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/0f4a90941a45554b30ca4ac415e4296bee5185ee
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift_ng/by-name/sw/swift-testing/package.nix |  6 +++++-
 .../swift_ng/by-name/sw/swift/package.nix         | 15 +++++++++++++++
 pkgs/top-level/swift-packages.nix                 |  2 ++
 3 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-testing/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-testing/package.nix
index 80b73625c6dd..8b52585f905c 100644
--- a/pkgs/development/compilers/swift_ng/by-name/sw/swift-testing/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-testing/package.nix
@@ -13,6 +13,10 @@
 let
   inherit (stdenv.hostPlatform.extensions) sharedLibrary;
   buildSharedLibrary = stdenv.buildPlatform.extensions.sharedLibrary;
+
+  # Can’t use `swift-minimal`. Swift Testing fails to build using the classic Swift frontend.
+  # It requires the new Swift compiler driver.
+  swift' = swift.override { swift-testing = null; };
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -50,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
-    swift
+    swift'
   ];
 
   buildInputs = [ swift-syntax ];
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
index 0a7167b77fc7..8fdd03b0723e 100644
--- a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
@@ -9,9 +9,11 @@
   stdlib,
   swift-corelibs-foundation,
   swift-corelibs-libdispatch,
+  swift-corelibs-xctest,
   swift-driver,
   swift-foundation,
   swift-foundation-icu,
+  swift-testing,
   swiftc,
   symlinkJoin,
   swift_release,
@@ -19,6 +21,8 @@
 }:
 
 let
+  includeTesting = swiftc.supportsMacros && swift-testing != null;
+
   # Need to use an older SDK if `swiftc` does not support macros.
   propagated-sdk = if swiftc.supportsMacros then apple-sdk_26 else apple-sdk_14;
 
@@ -37,6 +41,12 @@ let
       # LLDB is used by `swift repl` to provide the REPL.
       llvmPackages.lldb.out
     ]
+    ++ lib.optionals includeTesting [
+      swift-corelibs-xctest.dev
+      swift-corelibs-xctest.out
+      swift-testing.dev
+      swift-testing.out
+    ]
     ++ lib.optionals (stdlib != null) [
       stdlib.dev
       stdlib.out
@@ -85,6 +95,7 @@ let
     ];
   };
 in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift" + lib.removePrefix "swiftc" (lib.getName swiftc);
   version = swift_release;
@@ -104,6 +115,10 @@ stdenv.mkDerivation (finalAttrs: {
       # Propagate the stdlib to make sure the linker wrapper will pick up the dynamic and static libraries.
       stdlib
     ]
+    ++ lib.optionals includeTesting [
+      swift-corelibs-xctest.out
+      swift-testing.out
+    ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) (
       lib.optionals (swift-corelibs-libdispatch != null) [
         swift-corelibs-libdispatch-no-overlay.out
diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index 5d38c7082f20..7cbbb2492ac6 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -22,6 +22,7 @@ let
           {
             swift-corelibs-libdispatch = null;
             swift-foundation = null;
+            swift-testing = null;
             enableRepl = false;
           }
           # Swift Driver is required when building the compiler’s Swift Syntax in the final toolchain.
@@ -101,6 +102,7 @@ makeScopeWithSplicing' {
         swift-corelibs-libdispatch = null;
         swift-driver = null;
         swift-foundation = null;
+        swift-testing = null;
         enableRepl = false;
       };
 
