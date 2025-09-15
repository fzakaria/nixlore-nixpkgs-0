From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] llvmPackages.compiler-rt: drop fake libgcc
Date: Mon, 15 Sep 2025 05:02:58 +0000
Message-ID: <443065.patch.ae46b9256d9f@nixpkgs.nixlore.dev>
In-Reply-To: <443065@nixpkgs.nixlore.dev>
References: <443065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443065/commits/ae46b9256d9f9b5ceb9bb01c48f1d167376e4989
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/compiler-rt/default.nix        | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 12e989a2b0d5..36daa5abd2d0 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -15,12 +15,6 @@
   linuxHeaders,
   freebsd,
 
-  # Some platforms have switched to using compiler-rt, but still want a
-  # libgcc.a for ABI compat purposes. The use case would be old code that
-  # expects to link `-lgcc` but doesn't care exactly what its contents
-  # are, so long as it provides some builtins.
-  doFakeLibgcc ? stdenv.hostPlatform.isFreeBSD,
-
   # Whether to build the set of __atomic_* routines that would typically
   # be provided by libatomic in gcc environments.
   withAtomics ?
@@ -279,9 +273,6 @@ stdenv.mkDerivation (finalAttrs: {
       ln -s $out/lib/*/clang_rt.crtbegin_shared-*.o $out/lib/crtbeginS.o
       ln -s $out/lib/*/clang_rt.crtend_shared-*.o $out/lib/crtendS.o
     ''
-    + lib.optionalString doFakeLibgcc ''
-      ln -s $out/lib/*/libclang_rt.builtins-*.a $out/lib/libgcc.a
-    ''
     + lib.optionalString forceLinkCompilerRt ''
       ln -s $out/lib/*/libclang_rt.builtins-*.a $out/lib/libcompiler_rt.a
     ''
