From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] intel-oneapi-toolkit: move to pkgs/by-name
Date: Mon, 04 May 2026 22:41:57 +0000
Message-ID: <516662.patch.2d55aa72bd9e@nixpkgs.nixlore.dev>
In-Reply-To: <516662@nixpkgs.nixlore.dev>
References: <516662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516662/commits/2d55aa72bd9e46aaf0f653b8d993bfdfa4f2d273
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/intel-oneapi-toolkit/package.nix       | 203 ++++++++++++++++++
 .../in/intel-oneapi-toolkit/stdenv.nix        |  58 +++++
 .../by-name/in/intel-oneapi-toolkit/tests.nix | 130 +++++++++++
 .../libraries/intel-oneapi/default.nix        |  12 --
 .../libraries/intel-oneapi/stdenv.nix         |  58 -----
 .../libraries/intel-oneapi/tests.nix          | 130 -----------
 .../libraries/intel-oneapi/toolkit.nix        | 203 ------------------
 pkgs/top-level/all-packages.nix               |   9 +-
 8 files changed, 399 insertions(+), 404 deletions(-)
 create mode 100644 pkgs/by-name/in/intel-oneapi-toolkit/package.nix
 create mode 100644 pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix
 create mode 100644 pkgs/by-name/in/intel-oneapi-toolkit/tests.nix
 delete mode 100644 pkgs/development/libraries/intel-oneapi/stdenv.nix
 delete mode 100644 pkgs/development/libraries/intel-oneapi/tests.nix
 delete mode 100644 pkgs/development/libraries/intel-oneapi/toolkit.nix

diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
new file mode 100644
index 000000000000..51770f0e3404
--- /dev/null
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
@@ -0,0 +1,203 @@
+{
+  lib,
+  callPackage,
+  fetchurl,
+  zlib,
+  rdma-core,
+  libpsm2,
+  ucx,
+  numactl,
+  level-zero,
+  libdrm,
+  elfutils,
+  libxxf86vm,
+  libxrandr,
+  libxfixes,
+  libxext,
+  libxdamage,
+  libxcomposite,
+  libx11,
+  libxcb,
+  glib,
+  nss,
+  nspr,
+  dbus,
+  at-spi2-atk,
+  cups,
+  gtk3,
+  pango,
+  cairo,
+  libgbm,
+  expat,
+  libxkbcommon,
+  eudev,
+  alsa-lib,
+  ncurses5,
+  bzip2,
+  gdbm,
+  libxcrypt-legacy,
+  freetype,
+  gtk2,
+  gdk-pixbuf,
+  fontconfig,
+  libuuid,
+  sqlite,
+  libffi,
+  # The list of components to install;
+  # Either [ "all" ], [ "default" ], or a custom list of components.
+  # If you want to install all default components plus an extra one, pass [ "default" <your extra components here> ]
+  # Note that changing this will also change the `buildInputs` of the derivation.
+  components ? [ "default" ],
+  intel-oneapi,
+}:
+intel-oneapi.mkIntelOneApi (finalAttrs: {
+  pname = "intel-oneapi-toolkit";
+
+  src = fetchurl {
+    url = "https://registrationcenter-download.intel.com/akdlm/IRC_NAS/71180075-e4e3-4c6f-bbbb-19017ed0cf7d/intel-oneapi-toolkit-2026.0.0.198_offline.sh";
+    hash = "sha256-FVpSiWvSQjndxzP0h+zLKvXK2ZV+7R4r/mDOFFNpTls=";
+  };
+
+  versionYear = "2026";
+  versionMajor = "0";
+  versionMinor = "0";
+  versionRel = "198";
+
+  inherit components;
+
+  # Figured out by looking at autoPatchelfHook failure output
+  depsByComponent = rec {
+    advisor = [
+      libdrm
+      zlib
+      gtk2
+      gdk-pixbuf
+      at-spi2-atk
+      glib
+      pango
+      gdk-pixbuf
+      cairo
+      fontconfig
+      glib
+      freetype
+      libx11
+      libxxf86vm
+      libxext
+      libxcb
+      libxcomposite
+      libxdamage
+      libxfixes
+      libxrandr
+      nss
+      dbus
+      cups
+      libgbm
+      expat
+      libxkbcommon
+      eudev
+      alsa-lib
+      ncurses5
+      bzip2
+      libuuid
+      gdbm
+      libxcrypt-legacy
+      sqlite
+      nspr
+    ];
+    dpcpp-cpp-compiler = [
+      zlib
+      level-zero
+    ];
+    dpcpp_dbg = [
+      level-zero
+      zlib
+    ];
+    dpcpp-ct = [ zlib ];
+    mpi = [
+      zlib
+      rdma-core
+      libpsm2
+      ucx
+      libuuid
+      numactl
+      level-zero
+      libffi
+    ];
+    pti = [ level-zero ];
+    vtune = [
+      libdrm
+      elfutils
+      zlib
+      libx11
+      libxext
+      libxcb
+      libxcomposite
+      libxdamage
+      libxfixes
+      libxrandr
+      glib
+      nss
+      dbus
+      at-spi2-atk
+      cups
+      gtk3
+      pango
+      cairo
+      libgbm
+      expat
+      libxkbcommon
+      eudev
+      alsa-lib
+      at-spi2-atk
+      ncurses5
+      bzip2
+      libuuid
+      gdbm
+      libxcrypt-legacy
+      sqlite
+      nspr
+    ];
+    ifort-compiler = [ ];
+    tbb = [ ];
+    mkl = mpi ++ pti;
+  };
+
+  autoPatchelfIgnoreMissingDeps = [
+    # Needs to be dynamically loaded as it depends on the hardware
+    "libcuda.so.1"
+    # All too old, not in nixpkgs anymore
+    "libffi.so.6"
+    "libgdbm.so.4"
+    "libreadline.so.6"
+    # Bundled only as unversioned .so in GTPin; the .so.14 soname isn't present
+    "libopencl-clang.so.14"
+    # 2026 ships libsycl.so.9; some vtune binaries still reference the old .so.8
+    "libsycl.so.8"
+    # GTPin internal, not present in the package
+    "liboutputgenerator.so"
+  ];
+
+  passthru.updateScript = intel-oneapi.mkUpdateScript {
+    inherit (finalAttrs) pname;
+    file = "package.nix";
+    downloadPage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/oneapi-toolkit-download.html";
+  };
+
+  passthru.stdenv = callPackage ./stdenv.nix { kit = finalAttrs.finalPackage; };
+
+  passthru.tests = callPackage ./tests.nix { kit = finalAttrs.finalPackage; };
+
+  meta = {
+    description = "Intel oneAPI Toolkit";
+    homepage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/oneapi-toolkit.html";
+    license = with lib.licenses; [
+      intel-eula
+      issl
+      asl20
+    ];
+    maintainers = with lib.maintainers; [
+      balsoft
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix b/pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix
new file mode 100644
index 000000000000..f813889df3e8
--- /dev/null
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix
@@ -0,0 +1,58 @@
+{
+  kit,
+  stdenvNoCC,
+  stdenv,
+  overrideCC,
+  wrapCCWith,
+}:
+let
+  unwrappedCC = stdenvNoCC.mkDerivation {
+    name = "intel-oneapi-cc-unwrapped";
+    dontUnpack = true;
+
+    # Note: use a wrapper script, not symlinks. The compiler inspects argv[0]
+    #       to decide how to behave, so it must see itself invoked as
+    #       icx/icpx. Through a symlink it would see clang/clang++ and
+    #       select the wrong behavior.
+    installPhase = ''
+      mkdir -p $out/bin
+
+      cat > $out/bin/clang++ << 'EOF'
+      #!/bin/sh
+      exec ${kit}/compiler/latest/bin/icpx "$@"
+      EOF
+      chmod +x $out/bin/clang++
+
+      cat > $out/bin/clang << 'EOF'
+      #!/bin/sh
+      exec ${kit}/compiler/latest/bin/icx "$@"
+      EOF
+      chmod +x $out/bin/clang
+    '';
+
+    passthru.isClang = true;
+
+    # icpx rejects these flags for the SPIR-V device target (spir64-unknown-unknown).
+    hardeningUnsupportedFlags = [
+      "zerocallusedregs"
+      "pacret"
+      "shadowstack"
+    ];
+  };
+
+  wrappedCC = wrapCCWith {
+    cc = unwrappedCC;
+    extraPackages = [ kit ];
+    extraBuildCommands = ''
+      # Consumers expect the icpx/icx names and might reject clang++/clang.
+      ln -s $out/bin/clang++ $out/bin/icpx
+      ln -s $out/bin/clang   $out/bin/icx
+
+      echo "export CXX=\"$out/bin/icpx\"" >> $out/nix-support/setup-hook
+      echo "export CC=\"$out/bin/icx\"" >> $out/nix-support/setup-hook
+
+      echo "export ONEAPI_ROOT=\"${kit}\"" >> $out/nix-support/setup-hook
+    '';
+  };
+in
+overrideCC stdenv wrappedCC
diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/tests.nix b/pkgs/by-name/in/intel-oneapi-toolkit/tests.nix
new file mode 100644
index 000000000000..d206a48c87f5
--- /dev/null
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/tests.nix
@@ -0,0 +1,130 @@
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
+      [ -n "$libs" ] || { echo "No MKL libs found via pkg-config" >&2; exit 1; }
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
diff --git a/pkgs/development/libraries/intel-oneapi/default.nix b/pkgs/development/libraries/intel-oneapi/default.nix
index 789726f32fdb..bc3797e1cec1 100644
--- a/pkgs/development/libraries/intel-oneapi/default.nix
+++ b/pkgs/development/libraries/intel-oneapi/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  callPackage,
   stdenv,
   ncurses5,
   bc,
@@ -184,14 +183,3 @@
     });
 
 }
-// (
-  let
-    toolkit = callPackage ./toolkit.nix { };
-  in
-  {
-    inherit toolkit;
-    # Intel merged the Base Toolkit and HPC Toolkit into intel-oneapi-toolkit with the 2026.0 release.
-    base = lib.warn "'intel-oneapi.base' and 'intel-oneapi.hpc' have been merged upstream into a single package. Please switch to 'intel-oneapi-toolkit'" toolkit;
-    hpc = lib.warn "'intel-oneapi.base' and 'intel-oneapi.hpc' have been merged upstream into a single package. Please switch to 'intel-oneapi-toolkit'" toolkit;
-  }
-)
diff --git a/pkgs/development/libraries/intel-oneapi/stdenv.nix b/pkgs/development/libraries/intel-oneapi/stdenv.nix
deleted file mode 100644
index f813889df3e8..000000000000
--- a/pkgs/development/libraries/intel-oneapi/stdenv.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  kit,
-  stdenvNoCC,
-  stdenv,
-  overrideCC,
-  wrapCCWith,
-}:
-let
-  unwrappedCC = stdenvNoCC.mkDerivation {
-    name = "intel-oneapi-cc-unwrapped";
-    dontUnpack = true;
-
-    # Note: use a wrapper script, not symlinks. The compiler inspects argv[0]
-    #       to decide how to behave, so it must see itself invoked as
-    #       icx/icpx. Through a symlink it would see clang/clang++ and
-    #       select the wrong behavior.
-    installPhase = ''
-      mkdir -p $out/bin
-
-      cat > $out/bin/clang++ << 'EOF'
-      #!/bin/sh
-      exec ${kit}/compiler/latest/bin/icpx "$@"
-      EOF
-      chmod +x $out/bin/clang++
-
-      cat > $out/bin/clang << 'EOF'
-      #!/bin/sh
-      exec ${kit}/compiler/latest/bin/icx "$@"
-      EOF
-      chmod +x $out/bin/clang
-    '';
-
-    passthru.isClang = true;
-
-    # icpx rejects these flags for the SPIR-V device target (spir64-unknown-unknown).
-    hardeningUnsupportedFlags = [
-      "zerocallusedregs"
-      "pacret"
-      "shadowstack"
-    ];
-  };
-
-  wrappedCC = wrapCCWith {
-    cc = unwrappedCC;
-    extraPackages = [ kit ];
-    extraBuildCommands = ''
-      # Consumers expect the icpx/icx names and might reject clang++/clang.
-      ln -s $out/bin/clang++ $out/bin/icpx
-      ln -s $out/bin/clang   $out/bin/icx
-
-      echo "export CXX=\"$out/bin/icpx\"" >> $out/nix-support/setup-hook
-      echo "export CC=\"$out/bin/icx\"" >> $out/nix-support/setup-hook
-
-      echo "export ONEAPI_ROOT=\"${kit}\"" >> $out/nix-support/setup-hook
-    '';
-  };
-in
-overrideCC stdenv wrappedCC
diff --git a/pkgs/development/libraries/intel-oneapi/tests.nix b/pkgs/development/libraries/intel-oneapi/tests.nix
deleted file mode 100644
index d206a48c87f5..000000000000
--- a/pkgs/development/libraries/intel-oneapi/tests.nix
+++ /dev/null
@@ -1,130 +0,0 @@
-{
-  kit,
-  stdenv,
-  runCommand,
-  pkg-config,
-  writeText,
-}:
-{
-  mkl-libs = stdenv.mkDerivation {
-    name = "intel-oneapi-test-mkl-libs";
-    src = writeText "test.c" ''
-      #include <assert.h>
-      #include <mkl_cblas.h>
-      int main() {
-        float u[] = {1., 2., 3.};
-        float v[] = {4., 5., 6.};
-        float dp = cblas_sdot(3, u, 1, v, 1);
-        assert(dp == 32.);
-      }
-    '';
-    dontUnpack = true;
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ kit ];
-    buildPhase = ''
-      # This will fail if no libs with mkl- in their name are found
-      libs="$(pkg-config --list-all | cut -d\  -f1 | grep mkl-)"
-      [ -n "$libs" ] || { echo "No MKL libs found via pkg-config" >&2; exit 1; }
-      for lib in $libs; do
-        echo "Testing that the build succeeds with $lib" >&2
-        gcc $src -o test-with-$lib $(pkg-config --cflags --libs $lib)
-      done
-    '';
-    doCheck = true;
-    checkPhase = ''
-      for lib in $libs; do
-        echo "Testing that the executable built with $lib runs" >&2
-        ./test-with-$lib
-      done
-    '';
-    installPhase = ''touch "$out"'';
-  };
-
-  all-binaries-run = runCommand "intel-oneapi-test-all-binaries-run" { } ''
-    # .*-32: 32-bit executables can't be properly patched by patchelf
-    # IMB-.*: all fail with a weird "bad file descriptor" error
-    # fi_info, fi_pingpong: exits with 1 even if ran with `--help`
-    # gdb-oneapi: Python not initialized
-    # hydra_bstrap_proxy, hydra_nameserver, hydra_pmi_proxy: doesn't respect --help
-    # mpirun: can't find mpiexec.hydra for some reason
-    # sycl-ls, sycl-trace: doesn't respect --help
-    regex_skip="(.*-32)|(IMB-.*)|fi_info|fi_pingpong|gdb-oneapi|hydra_bstrap_proxy|hydra_nameserver|hydra_pmi_proxy|mpirun|sycl-ls|sycl-trace"
-    export I_MPI_ROOT="${kit}/mpi/latest"
-    for bin in "${kit}"/bin/*; do
-      if [[ "$bin" =~ $regex_skip ]] || [ ! -f "$bin" ] || [[ ! -x "$bin" ]]; then
-        echo "skipping $bin"
-        continue
-      fi
-      echo "trying to run $bin --help or -help"
-      "$bin" --help || "$bin" -help
-    done
-    touch "$out"
-  '';
-
-  sycl-compile = kit.stdenv.mkDerivation {
-    name = "intel-oneapi-test-sycl-compile";
-    src = writeText "test.cpp" ''
-      #include <sycl/sycl.hpp>
-      #include <iostream>
-      int main() {
-        // We likely won't have a SYCL device available,
-        // due to the nix sandbox, but this test only
-        // verifies that SYCL compiles, so we don't need a device
-        try {
-            sycl::queue q;
-            std::cout << q.get_device().get_info<sycl::info::device::name>() << std::endl;
-        } catch (const sycl::exception& e) {
-            std::cerr << "No SYCL device found: " << e.what() << std::endl;
-        }
-        return 0;
-      }
-    '';
-    dontUnpack = true;
-    buildPhase = "icpx -fsycl $src -o test";
-    doCheck = true;
-    checkPhase = "./test";
-    installPhase = ''touch "$out"'';
-  };
-
-  headers-available = kit.stdenv.mkDerivation {
-    name = "intel-oneapi-test-headers-available";
-    dontUnpack = true;
-    buildPhase = ''
-      echo '#include <sycl/sycl.hpp>' | icpx -fsycl -x c++ -E - > /dev/null
-      echo '#include <CL/sycl.hpp>'   | icpx -fsycl -x c++ -E - > /dev/null
-      echo '#include <iostream>'      | icpx -x c++ -E - > /dev/null
-    '';
-    installPhase = ''touch "$out"'';
-  };
-
-  c-compile = kit.stdenv.mkDerivation {
-    name = "intel-oneapi-test-c-compile";
-    src = writeText "test.c" ''
-      #include <stdio.h>
-      int main() { printf("Hello from Intel C compiler!\n"); return 0; }
-    '';
-    dontUnpack = true;
-    buildPhase = "icx $src -o test";
-    doCheck = true;
-    checkPhase = "./test";
-    installPhase = ''touch "$out"'';
-  };
-
-  openmp-compile = kit.stdenv.mkDerivation {
-    name = "intel-oneapi-test-openmp-compile";
-    src = writeText "test.c" ''
-      #include <omp.h>
-      #include <stdio.h>
-      int main() {
-        #pragma omp parallel
-        { printf("Hello from thread %d\n", omp_get_thread_num()); }
-        return 0;
-      }
-    '';
-    dontUnpack = true;
-    buildPhase = "icx -fiopenmp $src -o test";
-    doCheck = true;
-    checkPhase = "./test";
-    installPhase = ''touch "$out"'';
-  };
-}
diff --git a/pkgs/development/libraries/intel-oneapi/toolkit.nix b/pkgs/development/libraries/intel-oneapi/toolkit.nix
deleted file mode 100644
index 6f9b8895582f..000000000000
--- a/pkgs/development/libraries/intel-oneapi/toolkit.nix
+++ /dev/null
@@ -1,203 +0,0 @@
-{
-  lib,
-  callPackage,
-  fetchurl,
-  zlib,
-  rdma-core,
-  libpsm2,
-  ucx,
-  numactl,
-  level-zero,
-  libdrm,
-  elfutils,
-  libxxf86vm,
-  libxrandr,
-  libxfixes,
-  libxext,
-  libxdamage,
-  libxcomposite,
-  libx11,
-  libxcb,
-  glib,
-  nss,
-  nspr,
-  dbus,
-  at-spi2-atk,
-  cups,
-  gtk3,
-  pango,
-  cairo,
-  libgbm,
-  expat,
-  libxkbcommon,
-  eudev,
-  alsa-lib,
-  ncurses5,
-  bzip2,
-  gdbm,
-  libxcrypt-legacy,
-  freetype,
-  gtk2,
-  gdk-pixbuf,
-  fontconfig,
-  libuuid,
-  sqlite,
-  libffi,
-  # The list of components to install;
-  # Either [ "all" ], [ "default" ], or a custom list of components.
-  # If you want to install all default components plus an extra one, pass [ "default" <your extra components here> ]
-  # Note that changing this will also change the `buildInputs` of the derivation.
-  components ? [ "default" ],
-  intel-oneapi,
-}:
-intel-oneapi.mkIntelOneApi (finalAttrs: {
-  pname = "intel-oneapi-toolkit";
-
-  src = fetchurl {
-    url = "https://registrationcenter-download.intel.com/akdlm/IRC_NAS/71180075-e4e3-4c6f-bbbb-19017ed0cf7d/intel-oneapi-toolkit-2026.0.0.198_offline.sh";
-    hash = "sha256-FVpSiWvSQjndxzP0h+zLKvXK2ZV+7R4r/mDOFFNpTls=";
-  };
-
-  versionYear = "2026";
-  versionMajor = "0";
-  versionMinor = "0";
-  versionRel = "198";
-
-  inherit components;
-
-  # Figured out by looking at autoPatchelfHook failure output
-  depsByComponent = rec {
-    advisor = [
-      libdrm
-      zlib
-      gtk2
-      gdk-pixbuf
-      at-spi2-atk
-      glib
-      pango
-      gdk-pixbuf
-      cairo
-      fontconfig
-      glib
-      freetype
-      libx11
-      libxxf86vm
-      libxext
-      libxcb
-      libxcomposite
-      libxdamage
-      libxfixes
-      libxrandr
-      nss
-      dbus
-      cups
-      libgbm
-      expat
-      libxkbcommon
-      eudev
-      alsa-lib
-      ncurses5
-      bzip2
-      libuuid
-      gdbm
-      libxcrypt-legacy
-      sqlite
-      nspr
-    ];
-    dpcpp-cpp-compiler = [
-      zlib
-      level-zero
-    ];
-    dpcpp_dbg = [
-      level-zero
-      zlib
-    ];
-    dpcpp-ct = [ zlib ];
-    mpi = [
-      zlib
-      rdma-core
-      libpsm2
-      ucx
-      libuuid
-      numactl
-      level-zero
-      libffi
-    ];
-    pti = [ level-zero ];
-    vtune = [
-      libdrm
-      elfutils
-      zlib
-      libx11
-      libxext
-      libxcb
-      libxcomposite
-      libxdamage
-      libxfixes
-      libxrandr
-      glib
-      nss
-      dbus
-      at-spi2-atk
-      cups
-      gtk3
-      pango
-      cairo
-      libgbm
-      expat
-      libxkbcommon
-      eudev
-      alsa-lib
-      at-spi2-atk
-      ncurses5
-      bzip2
-      libuuid
-      gdbm
-      libxcrypt-legacy
-      sqlite
-      nspr
-    ];
-    ifort-compiler = [ ];
-    tbb = [ ];
-    mkl = mpi ++ pti;
-  };
-
-  autoPatchelfIgnoreMissingDeps = [
-    # Needs to be dynamically loaded as it depends on the hardware
-    "libcuda.so.1"
-    # All too old, not in nixpkgs anymore
-    "libffi.so.6"
-    "libgdbm.so.4"
-    "libreadline.so.6"
-    # Bundled only as unversioned .so in GTPin; the .so.14 soname isn't present
-    "libopencl-clang.so.14"
-    # 2026 ships libsycl.so.9; some vtune binaries still reference the old .so.8
-    "libsycl.so.8"
-    # GTPin internal, not present in the package
-    "liboutputgenerator.so"
-  ];
-
-  passthru.updateScript = intel-oneapi.mkUpdateScript {
-    inherit (finalAttrs) pname;
-    file = "toolkit.nix";
-    downloadPage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/oneapi-toolkit-download.html";
-  };
-
-  passthru.stdenv = callPackage ./stdenv.nix { kit = finalAttrs.finalPackage; };
-
-  passthru.tests = callPackage ./tests.nix { kit = finalAttrs.finalPackage; };
-
-  meta = {
-    description = "Intel oneAPI Toolkit";
-    homepage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/oneapi-toolkit.html";
-    license = with lib.licenses; [
-      intel-eula
-      issl
-      asl20
-    ];
-    maintainers = with lib.maintainers; [
-      balsoft
-    ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7536b720e20..a91d94416170 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1642,7 +1642,14 @@ with pkgs;
 
   coreboot-configurator = libsForQt5.callPackage ../tools/misc/coreboot-configurator { };
 
-  intel-oneapi = recurseIntoAttrs (callPackage ../development/libraries/intel-oneapi { });
+  intel-oneapi = recurseIntoAttrs (
+    (callPackage ../development/libraries/intel-oneapi { })
+    // {
+      # Intel merged the Base and HPC Toolkits into intel-oneapi-toolkit with the 2026.0 release.
+      base = lib.warn "'intel-oneapi.base' and 'intel-oneapi.hpc' have been merged upstream into a single package. Please switch to 'intel-oneapi-toolkit'" intel-oneapi-toolkit;
+      hpc = lib.warn "'intel-oneapi.base' and 'intel-oneapi.hpc' have been merged upstream into a single package. Please switch to 'intel-oneapi-toolkit'" intel-oneapi-toolkit;
+    }
+  );
 
   intelLlvmStdenv = intel-llvm.stdenv;
 
