From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkl-gnulibs: use libmkl_gf_lp64.so.2, not libmkl_intel_lp64.so.2
Date: Wed, 23 Sep 2026 10:25:35 +0000
Message-ID: <566136.patch.76ce413cbfa4@nixpkgs.nixlore.dev>
In-Reply-To: <566136@nixpkgs.nixlore.dev>
References: <566136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566136/commits/76ce413cbfa4ed410a24dbab5c0be3a844b96baa
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libmkl_intel_lp64.so uses the Intel Fortran calling convention for
functions that return complex scalars (e.g. cdotc/zdotc), returning
the value via registers. gfortran-compiled consumers (e.g. scipy)
expect the GNU Fortran convention instead, which returns such values
via a hidden pointer argument. The ABI mismatch caused segfaults in
gfortran-compiled callers of complex-valued BLAS functions.

libmkl_gf_lp64.so is MKL's GNU-Fortran-ABI LP64 layer, built for
exactly this case, and fixes the crashes (verified against scipy's
own test suite, run with numpy/scipy overridden to use mkl-gnulibs
as their blas/lapack provider).

Assisted-by: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/mk/mkl-gnulibs/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mk/mkl-gnulibs/package.nix b/pkgs/by-name/mk/mkl-gnulibs/package.nix
index c34fbbc8c5c0..f6fee44a4024 100644
--- a/pkgs/by-name/mk/mkl-gnulibs/package.nix
+++ b/pkgs/by-name/mk/mkl-gnulibs/package.nix
@@ -8,9 +8,11 @@
 # Force MKL to link GNU openmp libs, not intel ones. Intel conflicts with
 # pytorch, libgbm, anything else compiled with gcc + openmp. We have not found
 # a way to reliably force this with the intel-provided auto-detecting
-# libmkl_rt.so. - therefore we replace it with libmkl_intel_lp64.so (which
-# already exports the full BLAS/LAPACK ABI directly), patched via patchelf to
-# explicitly depend on the GNU-threaded backend and our preload shim below.
+# libmkl_rt.so. - therefore we replace it with libmkl_gf_lp64.so (which
+# already exports the full BLAS/LAPACK ABI directly, as well as using the
+# GNU Fortran conventions for complex scalars that consumers - like scipy -
+# expect), patched via patchelf to explicitly depend on the GNU-threaded
+# backend and our preload shim below.
 # Also, we must delete the libtbb.so in mkl as it ends up being used in rtech,
 # whilst we want the separate version that we compile against which does
 # have headers.
@@ -33,18 +35,18 @@ mkl.overrideAttrs (
 
       gcc -shared ${./mkl_rt_shim.c} -o $out/lib/libmkl_rt_shim.so -L$out/lib -fopenmp
 
-      # libmkl_intel_lp64.so already exports the full BLAS/LAPACK ABI, and
+      # libmkl_gf_lp64.so already exports the full BLAS/LAPACK ABI, and
       # (unlike the real libmkl_rt.so.2 we are replacing) leaves resolving
       # its internal mkl_blas_* etc. symbols up to whatever is linked in via
       # DT_NEEDED/RTLD_GLOBAL, rather than auto-detecting and dlopen-ing a
       # threading backend itself. So we base our libmkl_rt.so.2 replacement
       # on it, and explicitly wire up the GNU-threaded backend and our
       # preload shim (which also provides MKL_Set_*_Layer stubs, since
-      # libmkl_intel_lp64.so does not). This keeps libmkl_rt.so.2 a real ELF
+      # libmkl_gf_lp64.so does not). This keeps libmkl_rt.so.2 a real ELF
       # shared object (unlike a GNU ld linker script), so it still works
       # with tools that expect that, such as patchelf or dlopen.
       rm $out/lib/libmkl_rt.so.2
-      cp $out/lib/libmkl_intel_lp64.so.2 $out/lib/libmkl_rt.so.2
+      cp $out/lib/libmkl_gf_lp64.so.2 $out/lib/libmkl_rt.so.2
       chmod +w $out/lib/libmkl_rt.so.2
       patchelf \
         --set-soname libmkl_rt.so.2 \
