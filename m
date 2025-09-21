From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] dotnet_*: pin LLVM 20
Date: Sun, 21 Sep 2025 05:32:05 +0000
Message-ID: <444862.patch.ddc5133b0c86@nixpkgs.nixlore.dev>
In-Reply-To: <444862@nixpkgs.nixlore.dev>
References: <444862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444862/commits/ddc5133b0c86061fd71f62230e058af48c0f4354
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build with Clang 21, segfaults almost immediately if patched.
We should probably let upstream figure this one out.
---
 pkgs/development/compilers/dotnet/vmr.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index d9fea00ac495..784ede8d2954 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -1,5 +1,5 @@
 {
-  clangStdenv,
+  llvmPackages_20,
   lib,
   fetchurl,
   dotnetCorePackages,
@@ -8,7 +8,6 @@
   git,
   cmake,
   pkg-config,
-  llvm,
   zlib,
   icu,
   lttng-ust_2_12,
@@ -37,7 +36,10 @@
 }:
 
 let
-  stdenv = if clangStdenv.hostPlatform.isDarwin then swiftPackages.stdenv else clangStdenv;
+  llvmPackages = llvmPackages_20;
+
+  stdenv =
+    if llvmPackages.stdenv.hostPlatform.isDarwin then swiftPackages.stdenv else llvmPackages.stdenv;
 
   inherit (stdenv)
     isLinux
@@ -101,7 +103,7 @@ stdenv.mkDerivation rec {
     # this gets copied into the tree, but we still need the sandbox profile
     bootstrapSdk
     # the propagated build inputs in llvm.dev break swift compilation
-    llvm.out
+    llvmPackages.llvm.out
     zlib
     _icu
     openssl
