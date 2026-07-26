From: "Anton Tayanovskyy" <anton.tayanovskyy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: use threaded ntl on darwin but patch to appease linker
Date: Sun, 26 Jul 2026 20:38:28 +0000
Message-ID: <546056.patch.296dcf45e492@nixpkgs.nixlore.dev>
In-Reply-To: <546056@nixpkgs.nixlore.dev>
References: <546056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546056/commits/296dcf45e492664a70cac7800843f2702a36ef27
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #541155 disabled `ntl` threading on Darwin to bypass a compilation failure, the sage tests started
failing with segfaults caused by with-threading and without-threading `ntl` assumptions present in the
graph of libraries installed by the build.

While it is possible to work out a correct darwin build using without-threading `ntl`, this change
instead makes the threaded version work on darwin by minimally patching upstream to ensure the linker
gets to reference this library directly during compilation.

With these change the tests now pass.
---
 pkgs/by-name/sa/sage/package.nix              | 14 --------
 ...l-directly-for-ntl-cython-extensions.patch | 32 +++++++++++++++++++
 pkgs/by-name/sa/sage/sage-src.nix             |  4 +++
 3 files changed, 36 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/sa/sage/patches/link-ntl-directly-for-ntl-cython-extensions.patch

diff --git a/pkgs/by-name/sa/sage/package.nix b/pkgs/by-name/sa/sage/package.nix
index 54d5323a1712..c6712b741828 100644
--- a/pkgs/by-name/sa/sage/package.nix
+++ b/pkgs/by-name/sa/sage/package.nix
@@ -13,24 +13,12 @@
 let
   inherit (pkgs) symlinkJoin callPackage mathjax;
 
-  ntl = (
-    if stdenv.hostPlatform.isDarwin then
-      (pkgs.ntl.overrideAttrs (old: {
-        configureFlags = (old.configureFlags or [ ]) ++ [
-          "NTL_THREADS=off"
-        ];
-      }))
-    else
-      pkgs.ntl
-  );
-
   python3 = pkgs.python3 // {
     pkgs = pkgs.python3.pkgs.overrideScope (
       self: super: {
         # `sagelib`, i.e. all of sage except some wrappers and runtime dependencies
         sagelib = self.callPackage ./sagelib.nix {
           inherit flint;
-          inherit ntl;
           inherit sage-src env-locations singular;
           inherit (maxima) lisp-compiler;
           linbox = pkgs.linbox;
@@ -93,7 +81,6 @@ let
       singular
       palp
       flint
-      ntl
       pythonEnv
       maxima
       ;
@@ -108,7 +95,6 @@ let
   # sagelib with added wrappers and a dependency on sage-tests to make sure thet tests were run.
   sage-with-env = callPackage ./sage-with-env.nix {
     inherit python3 pythonEnv;
-    inherit ntl;
     inherit sage-env;
     inherit singular maxima;
     inherit three;
diff --git a/pkgs/by-name/sa/sage/patches/link-ntl-directly-for-ntl-cython-extensions.patch b/pkgs/by-name/sa/sage/patches/link-ntl-directly-for-ntl-cython-extensions.patch
new file mode 100644
index 000000000000..9fc2d09b22f8
--- /dev/null
+++ b/pkgs/by-name/sa/sage/patches/link-ntl-directly-for-ntl-cython-extensions.patch
@@ -0,0 +1,32 @@
+diff --git a/src/sage/libs/eclib/meson.build b/src/sage/libs/eclib/meson.build
+index 03eeac28d34..5e67b0e7f1c 100644
+--- a/src/sage/libs/eclib/meson.build
++++ b/src/sage/libs/eclib/meson.build
+@@ -22,7 +22,7 @@ foreach name, pyx : extension_data_cpp
+     install: true,
+     override_options: ['cython_language=cpp'],
+     include_directories: [inc_cpython, inc_ext, inc_flint, inc_ntl, inc_rings],
+-    dependencies: [py_dep, cysignals, ec, ecl, flint, gmp],
++    dependencies: [py_dep, cysignals, ec, ecl, flint, gmp, ntl],
+   )
+ endforeach
+
+diff --git a/src/sage/rings/polynomial/meson.build b/src/sage/rings/polynomial/meson.build
+index 5c2aaf2ae0a..2e7c574c33d 100644
+--- a/src/sage/rings/polynomial/meson.build
++++ b/src/sage/rings/polynomial/meson.build
+@@ -196,11 +196,11 @@ foreach name, pyx : extension_data_cpp
+   elif name == 'plural'
+     deps += [singular]
+   elif name == 'polynomial_zz_pex'
+-    deps += [cypari2]
++    deps += [cypari2, ntl]
+   elif name == 'polynomial_integer_dense_ntl' or name == 'polynomial_modn_dense_ntl'
+-    deps += [cypari2]
++    deps += [cypari2, ntl]
+   elif name == 'polynomial_gf2x'
+-    deps += [cypari2]
++    deps += [cypari2, ntl]
+   elif name == 'evaluation_ntl'
+     deps += [ntl, mpfr, mpfi]    # Runtime dependencies
+   endif
diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
index 035a899d6e6e..64af4c74ec5b 100644
--- a/pkgs/by-name/sa/sage/sage-src.nix
+++ b/pkgs/by-name/sa/sage/sage-src.nix
@@ -53,6 +53,10 @@ stdenv.mkDerivation rec {
     # "undefined symbol: cblas_ctrmv" errors.
     ./patches/revert-blas-mesonification.patch
 
+    # Darwin linkers fail unless some NTL-backed Cython C++ extensions link
+    # NTL directly instead of relying on transitive linkage.
+    ./patches/link-ntl-directly-for-ntl-cython-extensions.patch
+
     # https://github.com/sagemath/sage/pull/41637 causes problems when
     # docbuilding.
     (fetchpatch2 {
