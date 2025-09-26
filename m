From: "Luna" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.libclang: add enableClangToolsExtra flag
Date: Fri, 26 Sep 2025 01:28:17 +0000
Message-ID: <446207.patch.1f4626619139@nixpkgs.nixlore.dev>
In-Reply-To: <446207@nixpkgs.nixlore.dev>
References: <446207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446207/commits/1f4626619139ff66e420b8446c25e93dc8903b3f
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rocmPackages needs a clang at runtime but has no need to include
clang-tidy.

The approach in this change avoids rebuilds and is messy, I will
make a followup in staging that changes this to more idiomatic
optionalString usage if this is merged
---
 .../compilers/llvm/common/clang/default.nix      | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 3cb821a7516b..8950500ba1df 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -15,10 +15,13 @@
   buildLlvmTools,
   fixDarwinDylibNames,
   enableManpages ? false,
+  enableClangToolsExtra ? true,
   devExtraCmakeFlags ? [ ],
   replaceVars,
   getVersionFile,
   fetchpatch,
+  # for tests
+  libclang,
 }:
 stdenv.mkDerivation (
   finalAttrs:
@@ -32,7 +35,7 @@ stdenv.mkDerivation (
           mkdir -p "$out"
           cp -r ${monorepoSrc}/cmake "$out"
           cp -r ${monorepoSrc}/clang "$out"
-          cp -r ${monorepoSrc}/clang-tools-extra "$out"
+          ${lib.optionalString enableClangToolsExtra "cp -r ${monorepoSrc}/clang-tools-extra \"$out\""}
         '')
       else
         src;
@@ -171,7 +174,8 @@ stdenv.mkDerivation (
 
       mkdir -p $dev/bin
     ''
-    + (
+    # TODO(@LunNova): Clean up this rebuild avoidance in staging
+    + lib.optionalString enableClangToolsExtra (
       if lib.versionOlder release_version "20" then
         ''
           cp bin/{clang-tblgen,clang-tidy-confusable-chars-gen,clang-pseudo-gen} $dev/bin
@@ -180,7 +184,10 @@ stdenv.mkDerivation (
         ''
           cp bin/{clang-tblgen,clang-tidy-confusable-chars-gen} $dev/bin
         ''
-    );
+    )
+    + lib.optionalString (!enableClangToolsExtra) ''
+      cp bin/clang-tblgen $dev/bin
+    '';
 
     env =
       lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform && !stdenv.hostPlatform.useLLVM)
@@ -209,6 +216,9 @@ stdenv.mkDerivation (
         ) "stackclashprotection"
         ++ lib.optional (!(targetPlatform.isx86_64 || targetPlatform.isAarch64)) "zerocallusedregs"
         ++ (finalAttrs.passthru.hardeningUnsupportedFlags or [ ]);
+      tests.withoutOptionalFeatures = libclang.override {
+        enableClangToolsExtra = false;
+      };
     };
 
     requiredSystemFeatures = [ "big-parallel" ];
