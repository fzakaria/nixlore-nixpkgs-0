From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] swiftPackages.llvmPackages: refactor LLVM version handling
Date: Tue, 22 Sep 2026 02:26:13 +0000
Message-ID: <565702.patch.276ee2e8886d@nixpkgs.nixlore.dev>
In-Reply-To: <565702@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702/commits/276ee2e8886d802a26ad7ab87378710667cb11fe
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In preparation for bootstrapping Swift 6.3 with Swift 6.2, we need to
handle multiple different versions of Swift’s LLVM fork.
---
 .../swift/by-name/ll/llvmPackages/package.nix | 46 ++++++++++++-------
 1 file changed, 30 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
index 110d0957a391..3151dd86641b 100644
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
@@ -21,11 +21,37 @@
 }:
 
 let
-  swiftLlvmVersion = "17.0.0"; # From https://github.com/swiftlang/swift/blob/swift-$swiftVersion-RELEASE/utils/build_swift/build_swift/defaults.py#L51
-  llvmVersion = "19.1.5"; # From https://github.com/swiftlang/llvm-project/blob/swift-$swiftVersion-RELEASE/cmake/Modules/LLVMVersion.cmake
+  basePatchOverrides = {
+    # Updated patch that also prevents Clang from trying to copy `clang-deps-launcher.py` to `${llvm}/bin`.
+    "clang/gnu-install-dirs.patch" = [ { path = ./patches; } ];
+    # The patch needs slightly tweaked to apply to Swift’s LLDB fork.
+    "lldb/backport-ParseTrieEntries-fixes.patch" = [ { path = ./patches; } ];
+    # Update backport of the Darwin triple changes for macOS 27.
+    "llvm/backport-darwin-triple-parsing.patch" = [ { path = ./patches; } ];
+    # Backport support for arm64e.x1, the new cpu subtype for A20 and M6
+    "llvm/backport-minimal-arm64e_x1-support.patch" = [ { path = ./patches; } ];
+  };
+
+  inherit
+    (
+      {
+        "6.2.4" = {
+          swiftLlvmVersion = "17.0.0";
+          llvmVersion = "19.1.5";
+          llvmPackages = llvmPackages_19;
+          patchOverrides = basePatchOverrides;
+        };
+      }
+      .${swift_release} or (throw "Unsupported Swift version: ${swift_release}.")
+    )
+    swiftLlvmVersion
+    llvmVersion
+    llvmPackages
+    patchOverrides
+    ;
 in
 
-(llvmPackages_19.override {
+(llvmPackages.override {
   officialRelease.version = llvmVersion;
 
   monorepoSrc = fetchFromGitHub {
@@ -40,19 +66,7 @@ in
     "llvmPackages"
   ];
 
-  patchesFn =
-    patches:
-    patches
-    // {
-      # Updated patch that also prevents Clang from trying to copy `clang-deps-launcher.py` to `${llvm}/bin`.
-      "clang/gnu-install-dirs.patch" = [ { path = ./patches; } ];
-      # The patch needs slightly tweaked to apply to Swift’s LLDB fork.
-      "lldb/backport-ParseTrieEntries-fixes.patch" = [ { path = ./patches; } ];
-      # Update backport of the Darwin triple changes for macOS 27.
-      "llvm/backport-darwin-triple-parsing.patch" = [ { path = ./patches; } ];
-      # Backport support for arm64e.x1, the new cpu subtype for A20 and M6
-      "llvm/backport-minimal-arm64e_x1-support.patch" = [ { path = ./patches; } ];
-    };
+  patchesFn = patches: patches // patchOverrides;
 }).overrideScope
   (
     final: prev: {
