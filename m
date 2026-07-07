From: "Johan Herland" <johan.herland@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mkl-gnulibs: a variant of mkl linked against GNU OpenMP
Date: Tue, 07 Jul 2026 14:14:22 +0000
Message-ID: <539283.patch.9df815ead98d@nixpkgs.nixlore.dev>
In-Reply-To: <539283@nixpkgs.nixlore.dev>
References: <539283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539283/commits/9df815ead98dd13bdb948972817c5cb5969b55db
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkl-gnulibs/libmkl_rt.so.in |  1 +
 pkgs/by-name/mk/mkl-gnulibs/mkl.pc.in       | 10 +++++
 pkgs/by-name/mk/mkl-gnulibs/mkl_rt_shim.c   | 24 +++++++++++
 pkgs/by-name/mk/mkl-gnulibs/package.nix     | 45 +++++++++++++++++++++
 4 files changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/mk/mkl-gnulibs/libmkl_rt.so.in
 create mode 100644 pkgs/by-name/mk/mkl-gnulibs/mkl.pc.in
 create mode 100644 pkgs/by-name/mk/mkl-gnulibs/mkl_rt_shim.c
 create mode 100644 pkgs/by-name/mk/mkl-gnulibs/package.nix

diff --git a/pkgs/by-name/mk/mkl-gnulibs/libmkl_rt.so.in b/pkgs/by-name/mk/mkl-gnulibs/libmkl_rt.so.in
new file mode 100644
index 000000000000..891f3dc794ec
--- /dev/null
+++ b/pkgs/by-name/mk/mkl-gnulibs/libmkl_rt.so.in
@@ -0,0 +1 @@
+GROUP ( @out@/lib/libmkl_intel_lp64.so @out@/lib/libmkl_gnu_thread.so @out@/lib/libmkl_core.so @out@/lib/libmkl_rt_shim.so )
diff --git a/pkgs/by-name/mk/mkl-gnulibs/mkl.pc.in b/pkgs/by-name/mk/mkl-gnulibs/mkl.pc.in
new file mode 100644
index 000000000000..bc678670799c
--- /dev/null
+++ b/pkgs/by-name/mk/mkl-gnulibs/mkl.pc.in
@@ -0,0 +1,10 @@
+prefix=@out@
+includedir=${prefix}/include
+libdir=${prefix}/lib
+
+Name: mkl
+Description: Intel Math Kernel Library
+URL: https://software.intel.com/en-us/intel-mkl
+Version: @version@
+Cflags: -isystem${includedir}
+Libs: -Wl,-rpath,${libdir} -L${libdir} -lmkl_rt -ldl
diff --git a/pkgs/by-name/mk/mkl-gnulibs/mkl_rt_shim.c b/pkgs/by-name/mk/mkl-gnulibs/mkl_rt_shim.c
new file mode 100644
index 000000000000..9d7702bdaf91
--- /dev/null
+++ b/pkgs/by-name/mk/mkl-gnulibs/mkl_rt_shim.c
@@ -0,0 +1,24 @@
+#include <dlfcn.h>
+
+__attribute__((constructor))
+static void preload_mkl()
+{
+    // MKL libs must be loaded with RTLD_GLOBAL (see comments in mkl-service)
+    // Without forcing it here, things fail at runtime when mkl_core tries to
+    // dlopen libmkl_avx512, etc.
+    dlopen("libmkl_core.so",       RTLD_LAZY | RTLD_GLOBAL);
+    dlopen("libmkl_gnu_thread.so", RTLD_LAZY | RTLD_GLOBAL);
+    dlopen("libmkl_intel_lp64.so", RTLD_LAZY | RTLD_GLOBAL);
+}
+
+// mkl-service, possibly others link against these, give it something to call
+
+void MKL_Set_Threading_Layer()
+{
+    // computer says no
+}
+
+void MKL_Set_Interface_Layer()
+{
+    // computer says no
+}
diff --git a/pkgs/by-name/mk/mkl-gnulibs/package.nix b/pkgs/by-name/mk/mkl-gnulibs/package.nix
new file mode 100644
index 000000000000..4c837aaae876
--- /dev/null
+++ b/pkgs/by-name/mk/mkl-gnulibs/package.nix
@@ -0,0 +1,45 @@
+{
+  gcc,
+  mkl,
+}:
+
+# Force MKL to link GNU openmp libs, not intel ones. Intel conflicts with
+# pytorch, libgbm, anything else compiled with gcc + openmp. We have not found
+# a way to reliably force this with the intel-provided auto-detecting
+# libmkl_rt.so. - therefore we use a loader script (templated from
+# libmkl_rt.so.in)
+# Also, we must delete the libtbb.so in mkl as it ends up being used in rtech,
+# whilst we want the separate version that we compile against which does
+# have headers.
+mkl.overrideAttrs (o: {
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = o.nativeBuildInputs ++ [ gcc ];
+
+  postFixup = (o.postFixup or "") + ''
+    find $out/lib -name '*tbb*' -delete
+
+    rm $out/lib/libmkl_intel_thread.so
+    rm $out/lib/libmkl_intel_thread.so.2
+
+    gcc -shared ${./mkl_rt_shim.c} -o $out/lib/libmkl_rt_shim.so -L$out/lib -fopenmp
+
+    rm $out/lib/libmkl_rt.so.2
+    export gomp_loc=${gcc.cc.lib}
+    substituteAll ${./libmkl_rt.so.in} $out/lib/libmkl_rt.so.2
+
+    # If we call overrideAttrs on mkl to add the templated pc files later, we lose the extra attributes
+    # we are setting, so we do the pc file generation here.
+    substituteAll ${./mkl.pc.in} $out/lib/pkgconfig/mkl.pc
+    # Need slightly different name for numpy, which special cases "mkl"
+    substituteAll ${./mkl.pc.in} $out/lib/pkgconfig/mkl_rt.pc
+  '';
+})
+// {
+  isILP64 = false;
+  implementation = "mkl";
+  blasProvider = mkl;
+  blasImplementation = "mkl";
+  provider = mkl;
+}
