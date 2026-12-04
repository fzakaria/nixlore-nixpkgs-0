From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] llvmPackages.compiler-rt: install Windows builtins to runtime folder
Date: Fri, 04 Dec 2026 15:37:15 +0000
Message-ID: <597544.patch.4f10c0296890@nixpkgs.nixlore.dev>
In-Reply-To: <597544@nixpkgs.nixlore.dev>
References: <597544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597544/commits/4f10c0296890b5354b7e0e3028f4f01b623de4b5
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ARM64EC support in LLVM appears to always look for compiler-rt in
`lib/arm64ec-pc-windows-gnu` instead of in just `windows` when this is
disabled. The setting has been enable for all Windows targets for
consistency between them.
---
 .../compilers/llvm/common/compiler-rt/default.nix          | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index e98a672d0825..7ecfdee983cb 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -254,6 +254,10 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (noSanitizers && lib.versionAtLeast release_version "19") [
     (lib.cmakeBool "COMPILER_RT_BUILD_CTX_PROFILE" false)
   ]
+  ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    # LLVM expects to find the compiler-rt builtins in the per-target runtime folder for ARM64EC.
+    (lib.cmakeBool "LLVM_ENABLE_PER_TARGET_RUNTIME_DIR" true)
+  ]
   ++
     lib.optional (stdenv.hostPlatform.isAarch64 && !haveLibc)
       # Fixes https://github.com/NixOS/nixpkgs/issues/393603
@@ -335,6 +339,9 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionalString (stdenv.hostPlatform.isDarwin) ''
       ln -s "$out/lib"/*/* "$out/lib"
     ''
+    + lib.optionalString stdenv.hostPlatform.isMinGW ''
+      ln -s $out/lib/*/libclang_rt.builtins.a $out/lib/libgcc.a
+    ''
     + lib.optionalString (useLLVM && stdenv.hostPlatform.isLinux) ''
       ln -s $out/lib/*/clang_rt.crtbegin-*.o $out/lib/crtbegin.o
       ln -s $out/lib/*/clang_rt.crtend-*.o $out/lib/crtend.o
