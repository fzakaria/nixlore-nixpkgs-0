From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/28] magma: use public CUDA interfaces and role-correct tools
Date: Fri, 24 Jul 2026 02:02:51 +0000
Message-ID: <545092.patch.c5c91644bf90@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/c5c91644bf906de4aa26f30abe4b1fc84e2a7cef
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select executable tools before extracting paths and use declared CUDA component outputs. Export the OpenMP, BLAS and CUDA dependencies required by installed consumers.

Assisted-by: Codex
---
 pkgs/by-name/ma/magma/cuda-pkg-config.patch |  53 ++++++++++
 pkgs/by-name/ma/magma/package.nix           | 111 +++++++++++++++-----
 pkgs/by-name/ma/magma/pkg-config-test.nix   |  66 ++++++++++++
 3 files changed, 201 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/ma/magma/cuda-pkg-config.patch
 create mode 100644 pkgs/by-name/ma/magma/pkg-config-test.nix

diff --git a/pkgs/by-name/ma/magma/cuda-pkg-config.patch b/pkgs/by-name/ma/magma/cuda-pkg-config.patch
new file mode 100644
index 000000000000..2af49825b31d
--- /dev/null
+++ b/pkgs/by-name/ma/magma/cuda-pkg-config.patch
@@ -0,0 +1,53 @@
+From a08dd3deb4059dd9a32385a4e831660648e9efae Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:27:40 -0700
+Subject: [PATCH] cmake: export public CUDA, BLAS and OpenMP dependencies
+
+---
+ CMakeLists.txt | 32 +++++++++++++++++++++++++++++++-
+ 1 file changed, 31 insertions(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 50c2274..4bf0b6d 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -698,8 +698,38 @@ set( CXXFLAGS "${CMAKE_CXX_FLAGS}" )
+ # CMake finds the Accelerate directory; we want -framework Accelerate for linking.
+ string( REPLACE "/System/Library/Frameworks/Accelerate.framework" "-framework Accelerate" LAPACK_LIBS "${LAPACK_LIBRARIES}" )
+ if (MAGMA_ENABLE_CUDA)
++  # Public headers include CUDA runtime, cuBLAS and cuSPARSE headers. Their
++  # pkg-config metadata also accounts for split header and library outputs.
++  find_package(PkgConfig REQUIRED)
++  pkg_check_modules(MAGMA_CUDA REQUIRED cudart cublas cusparse)
++  string(REPLACE ";" " " MAGMA_INCLUDE "${MAGMA_CUDA_CFLAGS}")
++  # Export public feature macros, not private compiler flags. In particular,
++  # consumers must not select their own OpenMP runtime with -fopenmp.
++  function(magma_pkgconfig_compile_flags)
++    include(CheckCXXSourceCompiles)
++    include(CMakePushCheckState)
++    cmake_reset_check_state()
++    get_directory_property(public_definitions COMPILE_DEFINITIONS)
++    add_library(magma_pkgconfig_features INTERFACE IMPORTED)
++    set_property(TARGET magma_pkgconfig_features PROPERTY INTERFACE_COMPILE_DEFINITIONS "${public_definitions}")
++    set(CMAKE_REQUIRED_LIBRARIES magma_pkgconfig_features)
++    set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)
++    set(CMAKE_TRY_COMPILE_CONFIGURATION "${CMAKE_BUILD_TYPE}")
++    set(public_flags "")
++    foreach(macro MAGMA_ILP64 MKL_ILP64 MAGMA_WITH_MKL HAVE_CBLAS MAGMA_HAVE_PASTIX MAGMA_NO_V1)
++      unset(MAGMA_PC_HAS_${macro} CACHE)
++      check_cxx_source_compiles("#ifndef ${macro}\n#error macro not defined\n#endif\nint main() { return 0; }"
++        MAGMA_PC_HAS_${macro})
++      if(MAGMA_PC_HAS_${macro})
++        string(APPEND public_flags " -D${macro}")
++      endif()
++    endforeach()
++    set(CXXFLAGS "${public_flags}" PARENT_SCOPE)
++  endfunction()
++  magma_pkgconfig_compile_flags()
++  # Keep ordinary --libs sufficient for static MAGMA, including LAPACK.
+   string( REPLACE ";" " " LIBS
+-    "${blas_fix_lib} ${LAPACK_LIBS} -L${CUDAToolkit_LIBRARY_DIR} -lcudart -lcublas -lcusparse")
++    "${blas_fix_lib} ${LAPACK_LIBS} ${OpenMP_CXX_LIBRARIES} ${MAGMA_CUDA_LDFLAGS}")
+ else()
+   string( REPLACE ";" " " LIBS
+      "${blas_fix_lib} ${LAPACK_LIBS} ${HIP} ${rocBLAS} ${rocSPARSE}" )
diff --git a/pkgs/by-name/ma/magma/package.nix b/pkgs/by-name/ma/magma/package.nix
index aa60342d79d0..cda1b79d8562 100644
--- a/pkgs/by-name/ma/magma/package.nix
+++ b/pkgs/by-name/ma/magma/package.nix
@@ -1,6 +1,7 @@
 {
   autoPatchelfHook,
   blas,
+  callPackage,
   cmake,
   cudaPackages,
   cudaSupport ? config.cudaSupport,
@@ -12,8 +13,10 @@
   lapack,
   lib,
   libpthread-stubs,
+  llvmPackages,
   ninja,
   perl,
+  pkg-config,
   python3,
   config,
   # At least one back-end has to be enabled,
@@ -35,6 +38,10 @@ let
 
   inherit (cudaPackages) cudaAtLeast flags cudaOlder;
 
+  # Use the runtime of the Fortran compiler selected by nativeBuildInputs.
+  # Select the compiler's role before accessing its nested cc attribute.
+  buildGfortran = gfortran.__spliced.buildHost or gfortran;
+
   supportedGpuTargets = [
     "700"
     "701"
@@ -101,14 +108,6 @@ let
   );
 
   cudaArchitecturesString = flags.cmakeCudaArchitecturesString;
-  minArch =
-    let
-      # E.g. [ "80" "86" "90" ]
-      cudaArchitectures = (map flags.dropDots flags.cudaCapabilities);
-      minArch' = builtins.head (builtins.sort strings.versionOlder cudaArchitectures);
-    in
-    # "75" -> "750"  Cf. https://github.com/icl-utk-edu/magma/blob/v2.9.0/CMakeLists.txt#L200-L201
-    "${minArch'}0";
 
 in
 
@@ -141,6 +140,8 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ]
   ++ lib.optionals cudaSupport [
+    # Export the public CUDA component interfaces, not build-only include paths.
+    ./cuda-pkg-config.patch
     # Fixes:
     # error: 'struct cudaDeviceProp' has no member named 'clockRate'
     # Context: https://github.com/icl-utk-edu/magma/issues/61
@@ -170,10 +171,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    # For rocm version script invoked by cmake
-    patchShebangs tools/
+    substituteInPlace lib/pkgconfig/magma.pc.in \
+      --replace-fail 'Version: 0.0.0' 'Version: ${finalAttrs.version}'
+    # Generators and version scripts run during the build.
+    patchShebangs --build tools/
     # Fixup for the python test runners
-    patchShebangs ./testing/run_{tests,summarize}.py
+    patchShebangs --host ./testing/run_{tests,summarize}.py
   '';
 
   nativeBuildInputs = [
@@ -181,10 +184,12 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     perl # for make generate
+    python3 # for code generation
     gfortran
   ]
   ++ lists.optionals cudaSupport [
     cudaPackages.cuda_nvcc
+    pkg-config
   ];
 
   # README Step 0: generate precision variants and CMake.src.{hip|cuda} when building from git
@@ -204,7 +209,7 @@ stdenv.mkDerivation (finalAttrs: {
     lapack
     blas
     python3
-    (getLib gfortran.cc) # libgfortran.so
+    (getLib buildGfortran.cc) # libgfortran.so
   ]
   ++ lists.optionals cudaSupport (
     with cudaPackages;
@@ -243,7 +248,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lists.optionals cudaSupport [
     (strings.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaArchitecturesString)
-    (strings.cmakeFeature "MIN_ARCH" minArch) # Disarms magma's asserts
   ]
   ++ lists.optionals rocmSupport [
     (strings.cmakeFeature "CMAKE_C_COMPILER" "${rocmPackages.clang}/bin/clang")
@@ -409,23 +413,72 @@ stdenv.mkDerivation (finalAttrs: {
           runtimeInputs = [ magma.test ];
         };
     };
-    tests = {
-      all =
-        runCommand "magma-tests-all"
-          {
-            __structuredAttrs = true;
-            strictDeps = true;
-            nativeBuildInputs = [ finalAttrs.passthru.testers.all ];
-            requiredSystemFeatures = lib.optionals cudaSupport [ "cuda" ];
-          }
-          ''
-            if magma-testers-all; then
-              touch "$out"
-            else
-              exit 1
-            fi
+    tests =
+      lib.optionalAttrs cudaSupport {
+        pkg-config = callPackage ./pkg-config-test.nix {
+          inherit stdenv;
+          magma = finalAttrs.finalPackage;
+        };
+        # Configure the actual producer with conditional public definitions;
+        # ordinary consumer checks cannot expose a macro omitted by the producer.
+        pkg-config-flags = finalAttrs.finalPackage.overrideAttrs (old: {
+          pname = "${old.pname}-pkg-config-flags";
+          outputs = [ "out" ];
+          postPatch = old.postPatch + ''
+            substituteInPlace CMakeLists.txt \
+              --replace-fail 'magma_pkgconfig_compile_flags()' \
+                'add_compile_definitions("$<$<CONFIG:Release>:MAGMA_NO_V1>")
+                 magma_pkgconfig_compile_flags()'
           '';
-    };
+          cmakeFlags = old.cmakeFlags ++ [
+            (strings.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
+          ];
+          env = old.env // {
+            CXXFLAGS = old.env.CXXFLAGS + " -DMAGMA_ILP64 -O3";
+          };
+          phases = [
+            "unpackPhase"
+            "patchPhase"
+            "configurePhase"
+            "installPhase"
+          ];
+          installPhase = ''
+            flags=$(sed -n 's/^Cflags: //p' lib/pkgconfig/magma.pc)
+            for macro in MAGMA_ILP64 MAGMA_NO_V1; do
+              case " $flags " in
+                *" -D$macro "*) ;;
+                *) echo "Missing public macro $macro: $flags" >&2; exit 1 ;;
+              esac
+            done
+            case " $flags " in
+              *" -O3 "*|*" -fopenmp "*) echo "Private flags exported: $flags" >&2; exit 1 ;;
+            esac
+            mkdir "$out"
+            cp lib/pkgconfig/magma.pc "$out/"
+          '';
+        });
+        pkg-config-clang = callPackage ./pkg-config-test.nix {
+          stdenv = llvmPackages.stdenv;
+          magma = finalAttrs.finalPackage;
+        };
+      }
+      // {
+        all =
+          runCommand "magma-tests-all"
+            {
+              __structuredAttrs = true;
+              strictDeps = true;
+              nativeBuildInputs = [ finalAttrs.passthru.testers.all ];
+              requiredSystemFeatures = lib.optionals cudaSupport [ "cuda" ];
+            }
+            ''
+              if magma-testers-all; then
+                touch "$out"
+              else
+                exit 1
+              fi
+            '';
+      };
   };
 
   meta = {
diff --git a/pkgs/by-name/ma/magma/pkg-config-test.nix b/pkgs/by-name/ma/magma/pkg-config-test.nix
new file mode 100644
index 000000000000..75c1dadbcd9b
--- /dev/null
+++ b/pkgs/by-name/ma/magma/pkg-config-test.nix
@@ -0,0 +1,66 @@
+{
+  magma,
+  pkg-config,
+  stdenv,
+}:
+stdenv.mkDerivation {
+  name = "${magma.name}-pkg-config-consumer";
+  strictDeps = true;
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ magma ];
+  dontUnpack = true;
+
+  buildPhase = ''
+    runHook preBuild
+    cat > consumer.cpp <<'CPP'
+    #include <magma_v2.h>
+    #include <magmasparse.h>
+    int main() {
+      magma_init();
+      magma_int_t info = 0, pivot;
+      float a = 1, b = 1;
+      magma_sgesv(1, 1, &a, 1, &pivot, &b, 1, &info);
+      magma_s_matrix matrix{};
+      magma_smfree(&matrix, nullptr);
+      magma_finalize();
+      return info;
+    }
+    CPP
+
+    # Only the installed .pc interface may supply headers and libraries.
+    # Keep pkg-config's normal role-aware lookup, but clear stdenv input flags.
+    for role in "" _FOR_BUILD _FOR_HOST _FOR_TARGET; do
+      unset "NIX_CFLAGS_COMPILE$role" "NIX_LDFLAGS$role"
+    done
+    local actualVersion
+    actualVersion=$($PKG_CONFIG --modversion magma)
+    if [[ $actualVersion != '${magma.version}' ]]; then
+      echo "magma.pc version: expected ${magma.version}, got '$actualVersion'" >&2
+      exit 1
+    fi
+    local -a cflags libs
+    read -r -a cflags <<< "$($PKG_CONFIG --cflags magma)"
+    if printf '%s\n' "''${cflags[@]}" | grep -E '/build/|cuda_nvcc[^/]*/include'; then
+      echo "magma.pc exposes build-only include paths" >&2
+      exit 1
+    fi
+    "$CXX" "''${cflags[@]}" -std=c++17 -c consumer.cpp -o consumer.o
+
+    # Link separately: Libs must identify MAGMA's OpenMP runtime.
+    # --static here selects metadata for static MAGMA; CUDA may still be shared.
+    for mode in ordinary static; do
+      local -a options=()
+      if [[ $mode == static ]]; then options+=(--static); fi
+      read -r -a libs <<< "$($PKG_CONFIG "''${options[@]}" --libs magma)"
+      "$CXX" consumer.o "''${libs[@]}" -o "consumer-$mode"
+    done
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/bin"
+    cp consumer-{ordinary,static} "$out/bin/"
+    runHook postInstall
+  '';
+}
