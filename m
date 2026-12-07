From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.openmp: drop empty run-lit-directly.patch
Date: Mon, 07 Dec 2026 20:34:37 +0000
Message-ID: <598916.patch.52a26b795d85@nixpkgs.nixlore.dev>
In-Reply-To: <598916@nixpkgs.nixlore.dev>
References: <598916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598916/commits/52a26b795d85723ac73ca8fe98aae6dab45ce15a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/19/openmp/run-lit-directly.patch          | 0
 pkgs/development/compilers/llvm/common/openmp/default.nix    | 3 ---
 pkgs/development/compilers/llvm/common/patches.nix           | 5 -----
 3 files changed, 8 deletions(-)
 delete mode 100644 pkgs/development/compilers/llvm/19/openmp/run-lit-directly.patch

diff --git a/pkgs/development/compilers/llvm/19/openmp/run-lit-directly.patch b/pkgs/development/compilers/llvm/19/openmp/run-lit-directly.patch
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
index 03e1c04c0331..fec40430ef24 100644
--- a/pkgs/development/compilers/llvm/common/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/common/openmp/default.nix
@@ -64,9 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  # TODO: delete on staging. patch is empty.
-  patches = [ (getVersionFile "openmp/run-lit-directly.patch") ];
-
   nativeBuildInputs = [
     cmake
     python3
diff --git a/pkgs/development/compilers/llvm/common/patches.nix b/pkgs/development/compilers/llvm/common/patches.nix
index 3bf9ddf307ae..053a00c3dffe 100644
--- a/pkgs/development/compilers/llvm/common/patches.nix
+++ b/pkgs/development/compilers/llvm/common/patches.nix
@@ -177,11 +177,6 @@
       path = ../19;
     }
   ];
-  "openmp/run-lit-directly.patch" = [
-    {
-      path = ../19;
-    }
-  ];
   "mlir/mlir-add-include-cstdint.patch" = [
     {
       before = "20";
