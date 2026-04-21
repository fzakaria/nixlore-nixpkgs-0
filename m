From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] intel-oneapi.base: move tests into dedicated file and add icpx tests
Date: Tue, 21 Apr 2026 23:31:39 +0000
Message-ID: <512223.patch.ef8114aaf6b6@nixpkgs.nixlore.dev>
In-Reply-To: <512223@nixpkgs.nixlore.dev>
References: <512223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512223/commits/ef8114aaf6b6214c15f347f21e3b3b6a0a52e549
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/intel-oneapi/base.nix           |  66 +--------
 .../development/libraries/intel-oneapi/test.c |  12 --
 .../libraries/intel-oneapi/tests.nix          | 129 ++++++++++++++++++
 3 files changed, 131 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/development/libraries/intel-oneapi/test.c
 create mode 100644 pkgs/development/libraries/intel-oneapi/tests.nix

diff --git a/pkgs/development/libraries/intel-oneapi/base.nix b/pkgs/development/libraries/intel-oneapi/base.nix
index 90bc8e0a2617..f3b272b3b9f3 100644
--- a/pkgs/development/libraries/intel-oneapi/base.nix
+++ b/pkgs/development/libraries/intel-oneapi/base.nix
@@ -8,7 +8,6 @@
   ucx,
   numactl,
   level-zero,
-  pkg-config,
   libdrm,
   elfutils,
   libxxf86vm,
@@ -43,7 +42,7 @@
   fontconfig,
   libuuid,
   sqlite,
-
+  libffi,
   # The list of components to install;
   # Either [ "all" ], [ "default" ], or a custom list of components.
   # If you want to install all default components plus an extra one, pass [ "default" <your extra components here> ]
@@ -56,13 +55,7 @@
     "intel.oneapi.lin.vtune"
     "intel.oneapi.lin.mkl.devel"
   ],
-
   intel-oneapi,
-
-  # For tests
-  runCommand,
-  libffi,
-  stdenv,
 }:
 intel-oneapi.mkIntelOneApi (finalAttrs: {
   pname = "intel-oneapi-base-toolkit";
@@ -192,62 +185,7 @@ intel-oneapi.mkIntelOneApi (finalAttrs: {
 
   passthru.stdenv = callPackage ./stdenv.nix { kit = intel-oneapi.base; };
 
-  passthru.tests = {
-    mkl-libs = stdenv.mkDerivation {
-      name = "intel-oneapi-test-mkl-libs";
-      unpackPhase = ''
-        cp ${./test.c} test.c
-      '';
-
-      nativeBuildInputs = [
-        pkg-config
-      ];
-      buildInputs = [ intel-oneapi.base ];
-
-      buildPhase = ''
-        # This will fail if no libs with mkl- in their name are found
-        libs="$(pkg-config --list-all | cut -d\  -f1 | grep mkl-)"
-        for lib in $libs; do
-          echo "Testing that the build succeeds with $lib" >&2
-          gcc test.c -o test-with-$lib $(pkg-config --cflags --libs $lib)
-        done
-      '';
-
-      doCheck = true;
-
-      checkPhase = ''
-        for lib in $libs; do
-          echo "Testing that the executable built with $lib runs" >&2
-          ./test-with-$lib
-        done
-      '';
-
-      installPhase = ''
-        touch "$out"
-      '';
-    };
-
-    all-binaries-run = runCommand "intel-oneapi-test-all-binaries-run" { } ''
-      # .*-32: 32-bit executables can't be properly patched by patchelf
-      # IMB-.*: all fail with a weird "bad file descriptor" error
-      # fi_info, fi_pingpong: exits with 1 even if ran with `--help`
-      # gdb-openapi: Python not initialized
-      # hydra_bstrap_proxy, hydra_nameserver, hydra_pmi_proxy: doesn't respect --help
-      # mpirun: can't find mpiexec.hydra for some reason
-      # sycl-ls, sycl-trace: doesn't respect --help
-      regex_skip="(.*-32)|(IMB-.*)|fi_info|fi_pingpong|gdb-oneapi|hydra_bstrap_proxy|hydra_nameserver|hydra_pmi_proxy|mpirun|sycl-ls|sycl-trace"
-      export I_MPI_ROOT="${intel-oneapi.base}/mpi/latest"
-      for bin in "${intel-oneapi.base}"/bin/*; do
-        if [[ "$bin" =~ $regex_skip ]] || [ ! -f "$bin" ] || [[ ! -x "$bin" ]]; then
-          echo "skipping $bin"
-          continue
-        fi
-        echo "trying to run $bin --help or -help"
-        "$bin" --help || "$bin" -help
-      done
-      touch "$out"
-    '';
-  };
+  passthru.tests = callPackage ./tests.nix { kit = intel-oneapi.base; };
 
   meta = {
     description = "Intel oneAPI Base Toolkit";
diff --git a/pkgs/development/libraries/intel-oneapi/test.c b/pkgs/development/libraries/intel-oneapi/test.c
deleted file mode 100644
index 9413ac0c68e9..000000000000
--- a/pkgs/development/libraries/intel-oneapi/test.c
+++ /dev/null
@@ -1,12 +0,0 @@
-#include <assert.h>
-
-#include <mkl_cblas.h>
-
-int main() {
-  float u[] = {1., 2., 3.};
-  float v[] = {4., 5., 6.};
-
-  float dp = cblas_sdot(3, u, 1, v, 1);
-
-  assert(dp == 32.);
-}
diff --git a/pkgs/development/libraries/intel-oneapi/tests.nix b/pkgs/development/libraries/intel-oneapi/tests.nix
new file mode 100644
index 000000000000..53796dcd1abc
--- /dev/null
+++ b/pkgs/development/libraries/intel-oneapi/tests.nix
@@ -0,0 +1,129 @@
+{
+  kit,
+  stdenv,
+  runCommand,
+  pkg-config,
+  writeText,
+}:
+{
+  mkl-libs = stdenv.mkDerivation {
+    name = "intel-oneapi-test-mkl-libs";
+    src = writeText "test.c" ''
+      #include <assert.h>
+      #include <mkl_cblas.h>
+      int main() {
+        float u[] = {1., 2., 3.};
+        float v[] = {4., 5., 6.};
+        float dp = cblas_sdot(3, u, 1, v, 1);
+        assert(dp == 32.);
+      }
+    '';
+    dontUnpack = true;
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ kit ];
+    buildPhase = ''
+      # This will fail if no libs with mkl- in their name are found
+      libs="$(pkg-config --list-all | cut -d\  -f1 | grep mkl-)"
+      for lib in $libs; do
+        echo "Testing that the build succeeds with $lib" >&2
+        gcc $src -o test-with-$lib $(pkg-config --cflags --libs $lib)
+      done
+    '';
+    doCheck = true;
+    checkPhase = ''
+      for lib in $libs; do
+        echo "Testing that the executable built with $lib runs" >&2
+        ./test-with-$lib
+      done
+    '';
+    installPhase = ''touch "$out"'';
+  };
+
+  all-binaries-run = runCommand "intel-oneapi-test-all-binaries-run" { } ''
+    # .*-32: 32-bit executables can't be properly patched by patchelf
+    # IMB-.*: all fail with a weird "bad file descriptor" error
+    # fi_info, fi_pingpong: exits with 1 even if ran with `--help`
+    # gdb-oneapi: Python not initialized
+    # hydra_bstrap_proxy, hydra_nameserver, hydra_pmi_proxy: doesn't respect --help
+    # mpirun: can't find mpiexec.hydra for some reason
+    # sycl-ls, sycl-trace: doesn't respect --help
+    regex_skip="(.*-32)|(IMB-.*)|fi_info|fi_pingpong|gdb-oneapi|hydra_bstrap_proxy|hydra_nameserver|hydra_pmi_proxy|mpirun|sycl-ls|sycl-trace"
+    export I_MPI_ROOT="${kit}/mpi/latest"
+    for bin in "${kit}"/bin/*; do
+      if [[ "$bin" =~ $regex_skip ]] || [ ! -f "$bin" ] || [[ ! -x "$bin" ]]; then
+        echo "skipping $bin"
+        continue
+      fi
+      echo "trying to run $bin --help or -help"
+      "$bin" --help || "$bin" -help
+    done
+    touch "$out"
+  '';
+
+  sycl-compile = kit.stdenv.mkDerivation {
+    name = "intel-oneapi-test-sycl-compile";
+    src = writeText "test.cpp" ''
+      #include <sycl/sycl.hpp>
+      #include <iostream>
+      int main() {
+        // We likely won't have a SYCL device available,
+        // due to the nix sandbox, but this test only
+        // verifies that SYCL compiles, so we don't need a device
+        try {
+            sycl::queue q;
+            std::cout << q.get_device().get_info<sycl::info::device::name>() << std::endl;
+        } catch (const sycl::exception& e) {
+            std::cerr << "No SYCL device found: " << e.what() << std::endl;
+        }
+        return 0;
+      }
+    '';
+    dontUnpack = true;
+    buildPhase = "icpx -fsycl $src -o test";
+    doCheck = true;
+    checkPhase = "./test";
+    installPhase = ''touch "$out"'';
+  };
+
+  headers-available = kit.stdenv.mkDerivation {
+    name = "intel-oneapi-test-headers-available";
+    dontUnpack = true;
+    buildPhase = ''
+      echo '#include <sycl/sycl.hpp>' | icpx -fsycl -x c++ -E - > /dev/null
+      echo '#include <CL/sycl.hpp>'   | icpx -fsycl -x c++ -E - > /dev/null
+      echo '#include <iostream>'      | icpx -x c++ -E - > /dev/null
+    '';
+    installPhase = ''touch "$out"'';
+  };
+
+  c-compile = kit.stdenv.mkDerivation {
+    name = "intel-oneapi-test-c-compile";
+    src = writeText "test.c" ''
+      #include <stdio.h>
+      int main() { printf("Hello from Intel C compiler!\n"); return 0; }
+    '';
+    dontUnpack = true;
+    buildPhase = "icx $src -o test";
+    doCheck = true;
+    checkPhase = "./test";
+    installPhase = ''touch "$out"'';
+  };
+
+  openmp-compile = kit.stdenv.mkDerivation {
+    name = "intel-oneapi-test-openmp-compile";
+    src = writeText "test.c" ''
+      #include <omp.h>
+      #include <stdio.h>
+      int main() {
+        #pragma omp parallel
+        { printf("Hello from thread %d\n", omp_get_thread_num()); }
+        return 0;
+      }
+    '';
+    dontUnpack = true;
+    buildPhase = "icx -fiopenmp $src -o test";
+    doCheck = true;
+    checkPhase = "./test";
+    installPhase = ''touch "$out"'';
+  };
+}
