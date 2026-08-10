From: "Vincent Vanlaer" <vincenttc@volkihar.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flang_22: disable clang driver patch
Date: Mon, 10 Aug 2026 19:32:11 +0000
Message-ID: <551239.patch.03a12f1d772d@nixpkgs.nixlore.dev>
In-Reply-To: <551239@nixpkgs.nixlore.dev>
References: <551239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551239/commits/03a12f1d772d6eae466395236f82a94a22ad5464
X-GitHub-Login: VincentVanlaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstreamed in llvm 22.1
---
 .../compilers/llvm/common/default.nix         | 22 +++++++------------
 .../compilers/llvm/common/patches.nix         |  1 +
 2 files changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index af2e39dced09..d8d32cbe4752 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -476,21 +476,15 @@ makeScopeWithSplicing' {
         # Standalone flang still resolves driver/option definitions via the
         # installed libclang package, so keep flang-specific driver backports
         # in a private libclang variant instead of patching the flang source
-        # tree. The `-Xflang` diagnostic improvement applies to every
-        # supported standalone-flang version (20+); the other two backports
-        # are only needed up to LLVM 21 because upstream merged equivalent
-        # behaviour into LLVM 22.
+        # tree.
         flangDriverPatches =
-          lib.optionals (lib.versionAtLeast metadata.release_version "20") [
-            (metadata.getVersionFile "flang/use-xflang-in-diagnostics.patch")
-          ]
-          ++
-            lib.optionals
-              (lib.versionAtLeast metadata.release_version "20" && lib.versionOlder metadata.release_version "22")
-              [
-                (metadata.getVersionFile "flang/warn-on-fbuiltin-and-fno-builtin.patch")
-                (metadata.getVersionFile "flang/accept-and-ignore-some-gfortran-optimization-flags.patch")
-              ];
+          lib.optionals
+            (lib.versionAtLeast metadata.release_version "20" && lib.versionOlder metadata.release_version "22")
+            [
+              (metadata.getVersionFile "flang/use-xflang-in-diagnostics.patch")
+              (metadata.getVersionFile "flang/warn-on-fbuiltin-and-fno-builtin.patch")
+              (metadata.getVersionFile "flang/accept-and-ignore-some-gfortran-optimization-flags.patch")
+            ];
         flangLibclang =
           if flangDriverPatches == [ ] then
             self.libclang
diff --git a/pkgs/development/compilers/llvm/common/patches.nix b/pkgs/development/compilers/llvm/common/patches.nix
index b700709c18ab..76b750a2fda0 100644
--- a/pkgs/development/compilers/llvm/common/patches.nix
+++ b/pkgs/development/compilers/llvm/common/patches.nix
@@ -135,6 +135,7 @@
   "flang/use-xflang-in-diagnostics.patch" = [
     {
       after = "20";
+      before = "22";
       path = ../21;
     }
   ];
