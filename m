From: "Alexander Bantyev" <balsoft@balsoft.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.flang: fix build
Date: Sun, 29 Nov 2026 11:05:29 +0000
Message-ID: <594978.patch.1758415e7841@nixpkgs.nixlore.dev>
In-Reply-To: <594978@nixpkgs.nixlore.dev>
References: <594978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594978/commits/1758415e784134e7c56316141d512c87b1124384
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the build by only applying the use-xflang-in-diagnostics patch on
llvm <= 22

(cherry picked from commit 02e210d141eeba273e9ca9a35302124263c839cd)
---
 .../compilers/llvm/common/default.nix           | 17 +++++++----------
 .../compilers/llvm/common/flang-rt/default.nix  |  3 +++
 .../compilers/llvm/common/patches.nix           |  1 +
 3 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 9afc972ce7c3..463bfd860cea 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -488,16 +488,13 @@ makeScopeWithSplicing' {
         # are only needed up to LLVM 21 because upstream merged equivalent
         # behaviour into LLVM 22.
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
+              (metadata.getVersionFile "flang/warn-on-fbuiltin-and-fno-builtin.patch")
+              (metadata.getVersionFile "flang/accept-and-ignore-some-gfortran-optimization-flags.patch")
+              (metadata.getVersionFile "flang/use-xflang-in-diagnostics.patch")
+            ];
         flangLibclang =
           if flangDriverPatches == [ ] then
             self.libclang
diff --git a/pkgs/development/compilers/llvm/common/flang-rt/default.nix b/pkgs/development/compilers/llvm/common/flang-rt/default.nix
index 19437b518303..e0d60408474a 100644
--- a/pkgs/development/compilers/llvm/common/flang-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/flang-rt/default.nix
@@ -43,6 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
         cp -r ${monorepoSrc}/llvm/utils "$out/llvm"
         cp -r ${monorepoSrc}/third-party "$out"
 
+        mkdir -p "$out/libc"
+        cp -r ${monorepoSrc}/libc/shared "$out/libc"
+
         cp -r ${monorepoSrc}/${finalAttrs.pname} "$out"
         cp -r ${monorepoSrc}/flang "$out"
         cp -r ${monorepoSrc}/runtimes "$out"
diff --git a/pkgs/development/compilers/llvm/common/patches.nix b/pkgs/development/compilers/llvm/common/patches.nix
index 7cca681df141..16be1bc4178c 100644
--- a/pkgs/development/compilers/llvm/common/patches.nix
+++ b/pkgs/development/compilers/llvm/common/patches.nix
@@ -247,6 +247,7 @@
   "flang/use-xflang-in-diagnostics.patch" = [
     {
       after = "20";
+      before = "22";
       path = ../21;
     }
   ];
