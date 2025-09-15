From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] llvmPackages.libunwind: drop fake libgcc
Date: Mon, 15 Sep 2025 05:02:59 +0000
Message-ID: <443065.patch.ebeb0ea541e7@nixpkgs.nixlore.dev>
In-Reply-To: <443065@nixpkgs.nixlore.dev>
References: <443065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443065/commits/ebeb0ea541e735067e3be2aeb97215aff89e8738
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/libunwind/default.nix           | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index bbd33110149f..42ceaa5ab344 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -12,7 +12,6 @@
   python3,
   libcxx,
   enableShared ? !stdenv.hostPlatform.isStatic,
-  doFakeLibgcc ? stdenv.hostPlatform.useLLVM && !stdenv.hostPlatform.isStatic,
   devExtraCmakeFlags ? [ ],
   getVersionFile,
 }:
@@ -65,13 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
       ''
     + lib.optionalString (enableShared && stdenv.hostPlatform.isWindows) ''
       ln -s $out/lib/libunwind.dll.a $out/lib/libunwind_shared.dll.a
-    ''
-    + lib.optionalString (doFakeLibgcc && !stdenv.hostPlatform.isWindows) ''
-      ln -s $out/lib/libunwind.so $out/lib/libgcc_s.so
-      ln -s $out/lib/libunwind.so $out/lib/libgcc_s.so.1
-    ''
-    + lib.optionalString (doFakeLibgcc && stdenv.hostPlatform.isWindows) ''
-      ln -s $out/lib/libunwind.dll.a $out/lib/libgcc_s.dll.a
     '';
 
   meta = llvm_meta // {
