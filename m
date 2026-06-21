From: "bin" <bin@sleepy.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages: add `shouldCheck` escape hatch to mkPackage
Date: Sun, 21 Jun 2026 19:54:32 +0000
Message-ID: <534016.patch.7424cc23605f@nixpkgs.nixlore.dev>
In-Reply-To: <534016@nixpkgs.nixlore.dev>
References: <534016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534016/commits/7424cc23605f5d6a9d8de5c853cde72f9a6318e4
X-GitHub-Login: flumf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/default.nix      | 1 +
 pkgs/development/compilers/llvm/common/llvm/default.nix | 4 +++-
 pkgs/development/compilers/llvm/common/mlir/default.nix | 4 +++-
 pkgs/development/compilers/llvm/default.nix             | 2 ++
 4 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index cd15cd6f36a5..631c61555a28 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -21,6 +21,7 @@
   officialRelease ? null,
   monorepoSrc ? null,
   version ? null,
+  shouldCheck ? true,
   patchesFn ? lib.id,
   cmake,
   cmakeMinimal,
diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index a886dac9c709..034a9f3fa758 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -5,6 +5,7 @@
   pkgsBuildBuild,
   src ? null,
   monorepoSrc ? null,
+  shouldCheck,
   runCommand,
   cmake,
   darwin,
@@ -571,7 +572,8 @@ stdenv.mkDerivation (
       )
       && (!stdenv.hostPlatform.isMusl)
       && !(stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isBigEndian)
-      && (stdenv.hostPlatform == stdenv.buildPlatform);
+      && (stdenv.hostPlatform == stdenv.buildPlatform)
+      && shouldCheck;
 
     checkTarget = "check-all";
 
diff --git a/pkgs/development/compilers/llvm/common/mlir/default.nix b/pkgs/development/compilers/llvm/common/mlir/default.nix
index c68f6a9b0b68..7abc6ab78e95 100644
--- a/pkgs/development/compilers/llvm/common/mlir/default.nix
+++ b/pkgs/development/compilers/llvm/common/mlir/default.nix
@@ -5,6 +5,7 @@
   release_version,
   buildLlvmPackages,
   monorepoSrc,
+  shouldCheck,
   runCommand,
   cmake,
   ninja,
@@ -23,7 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
     (
       !stdenv.hostPlatform.isx86_32 # TODO: why
     )
-    && (!stdenv.hostPlatform.isMusl);
+    && (!stdenv.hostPlatform.isMusl)
+    && shouldCheck;
 
   # Blank llvm dir just so relative path works
   src = runCommand "${finalAttrs.pname}-src-${version}" { inherit (monorepoSrc) passthru; } ''
diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 54998d946b26..4ce729080daf 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -42,6 +42,7 @@ let
       gitRelease ? null,
       monorepoSrc ? null,
       version ? null,
+      shouldCheck ? true,
     }@args:
     let
       inherit
@@ -65,6 +66,7 @@ let
               gitRelease
               monorepoSrc
               version
+              shouldCheck
               patchesFn
               bootBintools
               bootBintoolsNoLibc
