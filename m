From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocmPackages.llvm: drop unnecessary libunwind
Date: Thu, 18 Sep 2025 03:59:49 +0000
Message-ID: <443943.patch.1a954472e6b8@nixpkgs.nixlore.dev>
In-Reply-To: <443943@nixpkgs.nixlore.dev>
References: <443943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443943/commits/1a954472e6b8705633953b2bd139c9b2747c3f08
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A tiny step towards removing rocm-merged-llvm
---
 pkgs/development/rocm-modules/6/llvm/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
index 75e26c8518ea..086e934bea5f 100644
--- a/pkgs/development/rocm-modules/6/llvm/default.nix
+++ b/pkgs/development/rocm-modules/6/llvm/default.nix
@@ -244,7 +244,6 @@ let
   );
 in
 rec {
-  inherit (llvmPackagesRocm) libunwind;
   inherit (llvmPackagesRocm) libcxx;
   inherit args;
   # Pass through original attrs for debugging where non-overridden llvm/clang is getting used
@@ -473,8 +472,6 @@ rec {
       lld
       lld.lib
       lld.dev
-      libunwind
-      libunwind.dev
       compiler-rt
       compiler-rt.dev
       rocmcxx
