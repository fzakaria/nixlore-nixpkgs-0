From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] flang: use default llvmPackages, mark LLVM 20 flang broken
Date: Mon, 23 Nov 2026 21:25:14 +0000
Message-ID: <592270.patch.a23bf636db33@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/a23bf636db334c1c8d710ed10b094370cca57ff9
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/compilers/llvm/common/flang-rt/default.nix | 2 ++
 pkgs/development/compilers/llvm/common/flang/default.nix    | 2 ++
 pkgs/top-level/all-packages.nix                             | 2 +-
 3 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/flang-rt/default.nix b/pkgs/development/compilers/llvm/common/flang-rt/default.nix
index 131f0c79ca0d..19437b518303 100644
--- a/pkgs/development/compilers/llvm/common/flang-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/flang-rt/default.nix
@@ -86,5 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = llvm_meta // {
     homepage = "https://flang.llvm.org";
     description = "LLVM Fortran Runtime";
+    # flang-rt/ only exists in the monorepo since LLVM 21
+    broken = lib.versionOlder version "21";
   };
 })
diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
index de0c4d9cd1d8..ace7dafa26f8 100644
--- a/pkgs/development/compilers/llvm/common/flang/default.nix
+++ b/pkgs/development/compilers/llvm/common/flang/default.nix
@@ -115,5 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.ncsa;
     mainProgram = "flang";
     maintainers = with lib.maintainers; [ acture ];
+    # The source copies flang-rt/, which only exists since LLVM 21
+    broken = lib.versionOlder version "21";
   };
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84975494cd37..0d8ba2048427 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3550,7 +3550,7 @@ with pkgs;
   lldb = llvmPackages.lldb;
 
   llvm = llvmPackages.llvm;
-  flang = llvmPackages_20.flang;
+  flang = llvmPackages.flang;
 
   libllvm = llvmPackages.libllvm;
   llvm-manpages = llvmPackages.llvm-manpages;
