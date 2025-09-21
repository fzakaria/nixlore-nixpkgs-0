From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages.libllvm: add passthru.tests.withoutOptionalFeatures
Date: Sun, 21 Sep 2025 00:11:10 +0000
Message-ID: <444806.patch.b84248686baa@nixpkgs.nixlore.dev>
In-Reply-To: <444806@nixpkgs.nixlore.dev>
References: <444806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444806/commits/b84248686baa595c7a34b64acd82d4c7d21555fc
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easier to test optional flags still work.
Just adding one that disables multiple because the build is fairly slow and I don't think exercising
them all separately is going to be worth the extra build time.
---
 .../compilers/llvm/common/llvm/default.nix          | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index a4fd8d469ef5..279be22f7757 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -36,6 +36,8 @@
   devExtraCmakeFlags ? [ ],
   getVersionFile,
   fetchpatch,
+  # for tests
+  libllvm,
 }:
 
 let
@@ -589,8 +591,15 @@ stdenv.mkDerivation (
 
     checkTarget = "check-all";
 
-    # For the update script:
-    passthru.monorepoSrc = monorepoSrc;
+    passthru = {
+      # For the update script:
+      inherit monorepoSrc;
+      tests.withoutOptionalFeatures = libllvm.override {
+        enablePFM = false;
+        enablePolly = false;
+        enableTerminfo = false;
+      };
+    };
 
     requiredSystemFeatures = [ "big-parallel" ];
     meta = llvm_meta // {
