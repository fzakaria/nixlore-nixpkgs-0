From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_08/12]_llvmPackages.clang:_don=E2=80=99t_force-link_libu?= =?utf-8?q?nwind_on_Windows?=
Date: Fri, 04 Dec 2026 15:37:16 +0000
Message-ID: <597544.patch.c72f26c91d91@nixpkgs.nixlore.dev>
In-Reply-To: <597544@nixpkgs.nixlore.dev>
References: <597544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597544/commits/c72f26c91d918e90173a6900e30903d35953d7b5
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks building Wine with LLVM from Nixpkgs. It causes some
configure tests to fail incorrectly, which results in trying to use its
own import library support instead of `dlltool` to produce import
libraries for ARM64EC, which its tool does not support.
---
 pkgs/development/compilers/llvm/common/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 463bfd860cea..43d99dcc1c47 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -305,6 +305,7 @@ makeScopeWithSplicing' {
         ++ lib.optional (
           !stdenv.targetPlatform.isWasm
           && !stdenv.targetPlatform.isFreeBSD
+          && !stdenv.targetPlatform.isWindows
           && stdenv.targetPlatform.useLLVM or false
         ) "-lunwind"
         ++ lib.optional stdenv.targetPlatform.isWasm "-fno-exceptions";
@@ -346,6 +347,7 @@ makeScopeWithSplicing' {
         ++ lib.optional (
           !stdenv.targetPlatform.isWasm
           && !stdenv.targetPlatform.isFreeBSD
+          && !stdenv.targetPlatform.isWindows
           && stdenv.targetPlatform.useLLVM or false
         ) "-lunwind"
         ++ lib.optional stdenv.targetPlatform.isWasm "-fno-exceptions";
