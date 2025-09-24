From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rocmPackages.llvm: rebuild avoidance jank using new overrideScope
Date: Wed, 24 Sep 2025 03:35:54 +0000
Message-ID: <445694.patch.915459beab26@nixpkgs.nixlore.dev>
In-Reply-To: <445694@nixpkgs.nixlore.dev>
References: <445694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445694/commits/915459beab263fbfa4d6e06df1eb1bbe870366bb
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses new overrideScope feature to override base LLVM packages
without risking leaking incorrect non-overridden packages
from the base LLVM version.

To achieve no rebuilds or new attrs:
- Explicit list of packages to expose in an inherit instead
  of the entire scope
- Noting where workarounds for lack of overrideScope should
  be removed in a followup such as re-attaching a
  replaceVars patch or disabling separate tblgen package,
  but are kept for now to avoid a rebuild
- Override compiler-rt to continue incorrectly using
  the base LLVM's libllvm. This was an accident in
  the prior version, overrideScope tries to help us
  by correcting this mistake.

To avoid a large formatting diff a small helper has
been introduced that allows an overrideScope call with a single
arg, convincing nixfmt not to indent the scope body further.
---
 .../rocm-modules/6/llvm/default.nix           | 110 ++++++++++--------
 1 file changed, 63 insertions(+), 47 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
index 086e934bea5f..906552a64823 100644
--- a/pkgs/development/rocm-modules/6/llvm/default.nix
+++ b/pkgs/development/rocm-modules/6/llvm/default.nix
@@ -141,6 +141,31 @@ let
     monorepoSrc = llvmSrc;
     doCheck = false;
   });
+  origLlvm = llvmPackages_base.libllvm;
+  # Hacky way to avoid nixfmt indenting the entire scope body suggested by @emilazy
+  overrideLlvmPackagesRocm =
+    f:
+    let
+      overridenScope = llvmPackagesRocm.overrideScope (final: prev: f { inherit final prev; });
+    in
+    {
+      inherit (overridenScope)
+        # Expose only a limited set of packages that we care about for ROCm
+        bintools
+        compiler-rt
+        compiler-rt-libc
+        clang
+        clang-tools
+        clang-unwrapped
+        libcxx
+        lld
+        llvm
+        rocm-merged-llvm
+        rocmcxx
+        rocmClangStdenv
+        openmp
+        ;
+    };
   sysrootCompiler =
     cc: name: paths:
     let
@@ -243,13 +268,8 @@ let
     ]
   );
 in
-rec {
-  inherit (llvmPackagesRocm) libcxx;
-  inherit args;
-  # Pass through original attrs for debugging where non-overridden llvm/clang is getting used
-  # llvm-orig = llvmPackagesRocm.llvm; # nix why-depends --derivation .#rocmPackages.clr .#rocmPackages.llvm.llvm-orig
-  # clang-orig = llvmPackagesRocm.clang; # nix why-depends --derivation .#rocmPackages.clr .#rocmPackages.llvm.clang-orig
-  llvm = llvmPackagesRocm.llvm.overrideAttrs (old: {
+overrideLlvmPackagesRocm (s: {
+  libllvm = (s.prev.libllvm.override { }).overrideAttrs (old: {
     patches = old.patches ++ [
       (fetchpatch {
         # fix compile error in tools/gold/gold-plugin.cpp
@@ -293,8 +313,7 @@ rec {
     meta = old.meta // llvmMeta;
   });
   lld =
-    (llvmPackagesRocm.lld.override {
-      libllvm = llvm;
+    (s.prev.lld.override {
     }).overrideAttrs
       (old: {
         dontStrip = profilableStdenv;
@@ -321,8 +340,7 @@ rec {
       });
   clang-unwrapped =
     (
-      (llvmPackagesRocm.clang-unwrapped.override {
-        libllvm = llvm;
+      (s.prev.clang-unwrapped.override {
       }).overrideAttrs
       (
         old:
@@ -357,10 +375,10 @@ rec {
               url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/6d296f879b0fed830c54b2a9d26240da86c8bb3a.patch";
               relative = "clang";
             })
-            # FIXME: Needed due to https://github.com/NixOS/nixpkgs/issues/375431
-            # Once we can switch to overrideScope this can be removed
+            # FIXME: Temporarily kept for rebuild avoidance
+            # Should be dropped in followup and we no longer need to filter out the original application
             (replaceVars ./../../../compilers/llvm/common/clang/clang-at-least-16-LLVMgold-path.patch {
-              libllvmLibdir = "${llvm.lib}/lib";
+              libllvmLibdir = "${s.final.libllvm.lib}/lib";
             })
           ];
           hardeningDisable = [ "all" ];
@@ -381,6 +399,7 @@ rec {
           __structuredAttrs = true;
           # https://github.com/llvm/llvm-project/blob/6976deebafa8e7de993ce159aa6b82c0e7089313/clang/cmake/caches/DistributionExample-stage2.cmake#L9-L11
           cmakeFlags =
+            # TODO: Remove in followup, tblgen now works correctly but would rebuild
             (builtins.filter tablegenUsage old.cmakeFlags)
             ++ commonCmakeFlags
             ++ lib.optionals (!withLibcxx) [
@@ -402,13 +421,14 @@ rec {
       )
     )
     // {
-      libllvm = llvm;
+      libllvm = s.final.libllvm;
     };
   # A clang that understands standard include searching in a GNU sysroot and will put GPU libs in include path
   # in the right order
   # and expects its libc to be in the sysroot
   rocmcxx =
-    (sysrootCompiler clang-unwrapped "rocmcxx" (
+    with s.final;
+    (sysrootCompiler s.final.clang-unwrapped "rocmcxx" (
       listUsefulOutputs (
         [
           clang-unwrapped
@@ -433,10 +453,7 @@ rec {
       isClang = true;
       isGNU = false;
     };
-  clang-tools = llvmPackagesRocm.clang-tools.override {
-    inherit clang-unwrapped clang;
-  };
-  compiler-rt-libc = llvmPackagesRocm.compiler-rt-libc.overrideAttrs (old: {
+  compiler-rt-libc = (s.prev.compiler-rt-libc.override { libllvm = origLlvm; }).overrideAttrs (old: {
     patches = old.patches ++ [
       (fetchpatch {
         name = "Fix-missing-main-function-in-float16-bfloat16-support-checks.patch";
@@ -453,34 +470,31 @@ rec {
     ];
     meta = old.meta // llvmMeta;
   });
-  compiler-rt = compiler-rt-libc;
-  bintools = wrapBintoolsWith {
-    bintools = llvmPackagesRocm.bintools-unwrapped.override {
-      inherit lld llvm;
-    };
-  };
+  compiler-rt = s.final.compiler-rt-libc;
 
-  clang = rocmcxx;
+  clang = s.final.rocmcxx;
 
   # Emulate a monolithic ROCm LLVM build to support building ROCm's in-tree LLVM projects
   # TODO(@LunNova): destroy this
   rocm-merged-llvm = symlinkJoin {
     name = "rocm-llvm-merge";
-    paths = [
-      llvm
-      llvm.dev
-      lld
-      lld.lib
-      lld.dev
-      compiler-rt
-      compiler-rt.dev
-      rocmcxx
-    ]
-    ++ lib.optionals withLibcxx [
-      libcxx
-      libcxx.out
-      libcxx.dev
-    ];
+    paths =
+      with s.final;
+      [
+        llvm
+        llvm.dev
+        lld
+        lld.lib
+        lld.dev
+        compiler-rt
+        compiler-rt.dev
+        rocmcxx
+      ]
+      ++ lib.optionals withLibcxx [
+        libcxx
+        libcxx.out
+        libcxx.dev
+      ];
     postBuild = builtins.unsafeDiscardStringContext ''
       found_files=$(find $out -name '*.cmake')
       if [ -z "$found_files" ]; then
@@ -488,7 +502,7 @@ rec {
           exit 1
       fi
 
-      for target in ${clang-unwrapped.out} ${clang-unwrapped.lib} ${clang-unwrapped.dev}; do
+      for target in ${s.final.clang-unwrapped.out} ${s.final.clang-unwrapped.lib} ${s.final.clang-unwrapped.dev}; do
         if grep "$target" $found_files; then
             >&2 echo "Unexpected ref to $target (clang-unwrapped) found"
             # exit 1
@@ -500,12 +514,11 @@ rec {
     llvm-src = llvmSrc;
   };
 
-  rocmClangStdenv = overrideCC (
-    if withLibcxx then llvmPackagesRocm.libcxxStdenv else llvmPackagesRocm.stdenv
-  ) clang;
+  rocmClangStdenv = with s.final; overrideCC (if withLibcxx then libcxxStdenv else stdenv) clang;
 
   # Projects
   openmp =
+    with s.final;
     (llvmPackagesRocm.openmp.override {
       llvm = llvm;
       targetLlvm = llvm;
@@ -533,4 +546,7 @@ rec {
           libffi
         ];
       });
-}
+  # AMD has a separate MLIR impl which we package under rocmPackages.rocmlir
+  # It would be an error to rely on the original mlir package from this scope
+  mlir = null;
+})
