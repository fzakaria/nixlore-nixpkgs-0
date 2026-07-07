From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mkl-gnulibs: add passthru.tests and fix mkl.pc.in deps
Date: Tue, 07 Jul 2026 14:14:24 +0000
Message-ID: <539283.patch.716c6969a318@nixpkgs.nixlore.dev>
In-Reply-To: <539283@nixpkgs.nixlore.dev>
References: <539283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539283/commits/716c6969a3185ed6bdaf6e51afb47492fd15094f
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a passthru.tests.gnu-openmp test that verifies the package's raison
d'être: MKL BLAS works via libmkl_rt alongside -fopenmp (simulating
gcc+openmp consumers like pytorch), and libiomp5 is not loaded.

Also fix mkl.pc.in to include -lpthread and -lm, which are required
because libmkl_rt.so.2 is a linker script (GROUP), causing ld to
resolve MKL's transitive symbol references at link time.

Assisted-by: Claude Sonnet 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/mk/mkl-gnulibs/mkl.pc.in        |  2 +-
 pkgs/by-name/mk/mkl-gnulibs/package.nix      |  2 ++
 pkgs/by-name/mk/mkl-gnulibs/test/default.nix | 31 ++++++++++++++++++++
 pkgs/by-name/mk/mkl-gnulibs/test/test.c      | 24 +++++++++++++++
 4 files changed, 58 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/mk/mkl-gnulibs/test/default.nix
 create mode 100644 pkgs/by-name/mk/mkl-gnulibs/test/test.c

diff --git a/pkgs/by-name/mk/mkl-gnulibs/mkl.pc.in b/pkgs/by-name/mk/mkl-gnulibs/mkl.pc.in
index bc678670799c..6d671ab6c0a2 100644
--- a/pkgs/by-name/mk/mkl-gnulibs/mkl.pc.in
+++ b/pkgs/by-name/mk/mkl-gnulibs/mkl.pc.in
@@ -7,4 +7,4 @@ Description: Intel Math Kernel Library
 URL: https://software.intel.com/en-us/intel-mkl
 Version: @version@
 Cflags: -isystem${includedir}
-Libs: -Wl,-rpath,${libdir} -L${libdir} -lmkl_rt -ldl
+Libs: -Wl,-rpath,${libdir} -L${libdir} -lmkl_rt -lpthread -lm -ldl
diff --git a/pkgs/by-name/mk/mkl-gnulibs/package.nix b/pkgs/by-name/mk/mkl-gnulibs/package.nix
index 79d5bf49f51e..5039014b5d97 100644
--- a/pkgs/by-name/mk/mkl-gnulibs/package.nix
+++ b/pkgs/by-name/mk/mkl-gnulibs/package.nix
@@ -1,4 +1,5 @@
 {
+  callPackage,
   gcc,
   mkl,
 }:
@@ -44,6 +45,7 @@ mkl.overrideAttrs (
       blasProvider = finalAttrs.finalPackage;
       blasImplementation = "mkl";
       provider = finalAttrs.finalPackage;
+      tests.gnu-openmp = callPackage ./test { mkl-gnulibs = finalAttrs.finalPackage; };
     };
   }
 )
diff --git a/pkgs/by-name/mk/mkl-gnulibs/test/default.nix b/pkgs/by-name/mk/mkl-gnulibs/test/default.nix
new file mode 100644
index 000000000000..dca866c14103
--- /dev/null
+++ b/pkgs/by-name/mk/mkl-gnulibs/test/default.nix
@@ -0,0 +1,31 @@
+{
+  stdenv,
+  pkg-config,
+  mkl-gnulibs,
+}:
+
+stdenv.mkDerivation {
+  pname = "mkl-gnulibs-test";
+  version = mkl-gnulibs.version;
+
+  unpackPhase = ''
+    cp ${./test.c} test.c
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ mkl-gnulibs ];
+
+  doCheck = true;
+
+  buildPhase = ''
+    gcc test.c -o test $(pkg-config --cflags --libs mkl_rt) -fopenmp
+  '';
+
+  installPhase = ''
+    touch $out
+  '';
+
+  checkPhase = ''
+    ./test
+  '';
+}
diff --git a/pkgs/by-name/mk/mkl-gnulibs/test/test.c b/pkgs/by-name/mk/mkl-gnulibs/test/test.c
new file mode 100644
index 000000000000..2e594abc62d4
--- /dev/null
+++ b/pkgs/by-name/mk/mkl-gnulibs/test/test.c
@@ -0,0 +1,24 @@
+#include <assert.h>
+#include <dlfcn.h>
+#include <mkl_cblas.h>
+#include <omp.h>
+
+int main()
+{
+    /* Verify MKL BLAS computation works via libmkl_rt */
+    float u[] = { 1., 2., 3. };
+    float v[] = { 4., 5., 6. };
+    assert(cblas_sdot(3, u, 1, v, 1) == 32.);
+
+    /* Verify GNU OpenMP is functional alongside MKL (simulates gcc+openmp consumers like pytorch) */
+    int total = 0;
+#pragma omp parallel reduction(+ : total)
+    total += 1;
+    assert(total >= 1);
+
+    /* Verify Intel OpenMP is NOT loaded — its presence alongside libgomp causes the conflict
+       that mkl-gnulibs exists to prevent */
+    assert(dlopen("libiomp5.so", RTLD_NOLOAD) == NULL);
+
+    return 0;
+}
