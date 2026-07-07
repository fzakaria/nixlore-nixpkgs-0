From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mkl-gnulibs: make libmkl_rt.so.2 a real ELF, fixing blas.override
Date: Tue, 07 Jul 2026 14:14:26 +0000
Message-ID: <539283.patch.9e7451ebb93e@nixpkgs.nixlore.dev>
In-Reply-To: <539283@nixpkgs.nixlore.dev>
References: <539283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539283/commits/9e7451ebb93ecd0fd6e3e87efcbe3c0eeac76273
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces the GNU ld linker script previously used for libmkl_rt.so.2
with a patchelf'd copy of libmkl_intel_lp64.so.2 (which already
exports the full BLAS/LAPACK ABI), wired up via explicit DT_NEEDED
entries to the GNU-threaded backend and the preload shim.

This makes libmkl_rt.so.2 a genuine ELF shared object again, so tools
that expect one - like patchelf or dlopen - work on it, fixing
`blas.override { blasProvider = mkl-gnulibs; }` as reported in review.

Assisted-by: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/mk/mkl-gnulibs/libmkl_rt.so.in |  1 -
 pkgs/by-name/mk/mkl-gnulibs/package.nix     | 39 +++++++++++++++------
 2 files changed, 28 insertions(+), 12 deletions(-)
 delete mode 100644 pkgs/by-name/mk/mkl-gnulibs/libmkl_rt.so.in

diff --git a/pkgs/by-name/mk/mkl-gnulibs/libmkl_rt.so.in b/pkgs/by-name/mk/mkl-gnulibs/libmkl_rt.so.in
deleted file mode 100644
index 891f3dc794ec..000000000000
--- a/pkgs/by-name/mk/mkl-gnulibs/libmkl_rt.so.in
+++ /dev/null
@@ -1 +0,0 @@
-GROUP ( @out@/lib/libmkl_intel_lp64.so @out@/lib/libmkl_gnu_thread.so @out@/lib/libmkl_core.so @out@/lib/libmkl_rt_shim.so )
diff --git a/pkgs/by-name/mk/mkl-gnulibs/package.nix b/pkgs/by-name/mk/mkl-gnulibs/package.nix
index cd4c613bce95..c34fbbc8c5c0 100644
--- a/pkgs/by-name/mk/mkl-gnulibs/package.nix
+++ b/pkgs/by-name/mk/mkl-gnulibs/package.nix
@@ -2,28 +2,27 @@
   callPackage,
   gcc,
   mkl,
+  patchelf,
 }:
 
 # Force MKL to link GNU openmp libs, not intel ones. Intel conflicts with
 # pytorch, libgbm, anything else compiled with gcc + openmp. We have not found
 # a way to reliably force this with the intel-provided auto-detecting
-# libmkl_rt.so. - therefore we use a loader script (templated from
-# libmkl_rt.so.in)
+# libmkl_rt.so. - therefore we replace it with libmkl_intel_lp64.so (which
+# already exports the full BLAS/LAPACK ABI directly), patched via patchelf to
+# explicitly depend on the GNU-threaded backend and our preload shim below.
 # Also, we must delete the libtbb.so in mkl as it ends up being used in rtech,
 # whilst we want the separate version that we compile against which does
 # have headers.
-#
-# Note: libmkl_rt.so.2 here is a GNU ld linker script (see libmkl_rt.so.in),
-# not a real ELF shared object, so it only works for build-time linking
-# (e.g. via -lmkl_rt or the mkl_rt.pc file). This means mkl-gnulibs cannot be
-# used as `blas.override { blasProvider = mkl-gnulibs; }` — that expects a
-# real .so it can `patchelf` at runtime.
 mkl.overrideAttrs (
   finalAttrs: o: {
     strictDeps = true;
     __structuredAttrs = true;
 
-    nativeBuildInputs = o.nativeBuildInputs ++ [ gcc ];
+    nativeBuildInputs = o.nativeBuildInputs ++ [
+      gcc
+      patchelf
+    ];
 
     postFixup = (o.postFixup or "") + ''
       find $out/lib -name '*tbb*' -delete
@@ -34,9 +33,27 @@ mkl.overrideAttrs (
 
       gcc -shared ${./mkl_rt_shim.c} -o $out/lib/libmkl_rt_shim.so -L$out/lib -fopenmp
 
+      # libmkl_intel_lp64.so already exports the full BLAS/LAPACK ABI, and
+      # (unlike the real libmkl_rt.so.2 we are replacing) leaves resolving
+      # its internal mkl_blas_* etc. symbols up to whatever is linked in via
+      # DT_NEEDED/RTLD_GLOBAL, rather than auto-detecting and dlopen-ing a
+      # threading backend itself. So we base our libmkl_rt.so.2 replacement
+      # on it, and explicitly wire up the GNU-threaded backend and our
+      # preload shim (which also provides MKL_Set_*_Layer stubs, since
+      # libmkl_intel_lp64.so does not). This keeps libmkl_rt.so.2 a real ELF
+      # shared object (unlike a GNU ld linker script), so it still works
+      # with tools that expect that, such as patchelf or dlopen.
       rm $out/lib/libmkl_rt.so.2
-      export gomp_loc=${gcc.cc.lib}
-      substituteAll ${./libmkl_rt.so.in} $out/lib/libmkl_rt.so.2
+      cp $out/lib/libmkl_intel_lp64.so.2 $out/lib/libmkl_rt.so.2
+      chmod +w $out/lib/libmkl_rt.so.2
+      patchelf \
+        --set-soname libmkl_rt.so.2 \
+        --add-needed libmkl_core.so \
+        --add-needed libmkl_gnu_thread.so \
+        --add-needed libmkl_rt_shim.so \
+        --add-rpath $out/lib \
+        $out/lib/libmkl_rt.so.2
+      chmod -w $out/lib/libmkl_rt.so.2
 
       # If we call overrideAttrs on mkl to add the templated pc files later, we lose the extra attributes
       # we are setting, so we do the pc file generation here.
