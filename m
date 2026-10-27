From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/61] rocmPackages_10: copy MIOpen from rocmPackages
Date: Tue, 27 Oct 2026 04:26:54 +0000
Message-ID: <579524.patch.9786036a1a59@nixpkgs.nixlore.dev>
In-Reply-To: <579524@nixpkgs.nixlore.dev>
References: <579524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579524/commits/9786036a1a59ff4449f0b9d97dacdd56fa2f1f21
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verbatim copies of the rocmPackages (ROCm 7.2.4) expressions for miopen,
not yet part of the rocmPackages_10 scope. The following commits update
each one to ROCm 10.1, so their diffs read against 7.2.4.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../rocm-modules/10/miopen/default.nix        | 339 ++++++++++++++++++
 .../rocm-modules/10/miopen/kdbs.nix           |  27 ++
 .../10/miopen/skip-preexisting-dbs.patch      |  22 ++
 .../test-frugally-deep-model-loading.cpp      |  55 +++
 .../test-frugally-deep-model-loading.nix      |  49 +++
 .../10/miopen/test-runtime-compilation.nix    |  37 ++
 .../rocm-modules/10/miopen/update.sh          |  48 +++
 7 files changed, 577 insertions(+)
 create mode 100644 pkgs/development/rocm-modules/10/miopen/default.nix
 create mode 100644 pkgs/development/rocm-modules/10/miopen/kdbs.nix
 create mode 100644 pkgs/development/rocm-modules/10/miopen/skip-preexisting-dbs.patch
 create mode 100644 pkgs/development/rocm-modules/10/miopen/test-frugally-deep-model-loading.cpp
 create mode 100644 pkgs/development/rocm-modules/10/miopen/test-frugally-deep-model-loading.nix
 create mode 100644 pkgs/development/rocm-modules/10/miopen/test-runtime-compilation.nix
 create mode 100755 pkgs/development/rocm-modules/10/miopen/update.sh

diff --git a/pkgs/development/rocm-modules/10/miopen/default.nix b/pkgs/development/rocm-modules/10/miopen/default.nix
new file mode 100644
index 000000000000..f9e25ea64a0d
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/miopen/default.nix
@@ -0,0 +1,339 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  fetchurl,
+  runCommand,
+  pkg-config,
+  cmake,
+  rocm-cmake,
+  rocblas,
+  rocmlir,
+  rocrand,
+  rocm-runtime,
+  hipblas-common,
+  hipblas,
+  hipblaslt,
+  clr,
+  composable_kernel,
+  frugally-deep,
+  rocm-docs-core,
+  half,
+  boost,
+  sqlite,
+  symlinkJoin,
+  bzip2,
+  lbzip2,
+  nlohmann_json,
+  texliveSmall,
+  doxygen,
+  sphinx,
+  zlib,
+  gtest,
+  rocm-comgr,
+  roctracer,
+  python3Packages,
+  gpuTargets ? clr.localGpuTargets or clr.gpuTargets,
+  buildDocs ? false, # Needs internet because of rocm-docs-core
+  buildTests ? false,
+  # composable_kernel only works with gfx9* targets
+  withComposableKernel ? !composable_kernel.meta.broken,
+}:
+
+let
+  # FIXME: cmake files need patched to include this properly
+  cFlags = "-Wno-documentation-pedantic --offload-compress -I${hipblas-common}/include -I${hipblas}/include -I${roctracer}/include -I${nlohmann_json}/include -I${sqlite.dev}/include -I${rocrand}/include";
+  version = "7.2.4";
+
+  # Targets outside this list will get
+  # error: use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
+  supportedTargets = lib.intersectLists [
+    "gfx900"
+    "gfx906"
+    "gfx908"
+    "gfx90a"
+    "gfx942"
+    "gfx950"
+    "gfx1030"
+    "gfx1031"
+    "gfx1100"
+    "gfx1101"
+    "gfx1102"
+    "gfx1150"
+    "gfx1151"
+    "gfx1200"
+    "gfx1201"
+  ] gpuTargets;
+
+  latex = lib.optionalAttrs buildDocs (
+    texliveSmall.withPackages (
+      ps: with ps; [
+        latexmk
+        tex-gyre
+        fncychap
+        wrapfig
+        capt-of
+        framed
+        needspace
+        tabulary
+        varwidth
+        titlesec
+      ]
+    )
+  );
+
+  # for hiprtcCompileProgram (dropout kernels require rocrand in -I at runtime)
+  hiprtcCompileRocmPath = symlinkJoin {
+    name = "miopen-hiprtc-compile-rocm-path";
+    paths = [
+      clr
+      rocrand
+    ];
+  };
+
+  # Kernel databases moved from Git LFS to DVC (anonymous s3 bucket s3://therock-dvc/rocm-libraries)
+  fetchKdb =
+    name:
+    { url, hash }:
+    runCommand "miopen-${name}.kdb" { preferLocalBuild = true; } ''
+      ${lbzip2}/bin/lbzip2 -ckd ${
+        fetchurl {
+          inherit url hash;
+          name = "${name}.kdb.bz2";
+        }
+      } > $out
+    '';
+
+  kdbs = lib.mapAttrs fetchKdb (
+    lib.filterAttrs (name: _: lib.elem name supportedTargets) (import ./kdbs.nix)
+  );
+
+  linkKDBsTo =
+    targetPath:
+    lib.concatStringsSep "" (
+      lib.mapAttrsToList (name: kdb: ''
+        ln -sf ${kdb} ${targetPath}/${name}.kdb
+      '') kdbs
+    );
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit version;
+  pname = "miopen";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocm-libraries";
+    tag = "rocm-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/miopen"
+      "shared"
+    ];
+    fetchSubmodules = true;
+    hash = "sha256-plZpBTbEBVMa5CasjfbUsu45xP/BYstrEpWKK2H7QQ4=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/projects/miopen";
+
+  env.CFLAGS = cFlags;
+  env.CXXFLAGS = cFlags;
+
+  # Find zstd and add to target. Mainly for torch.
+  patches = [
+    ./skip-preexisting-dbs.patch
+    (fetchpatch {
+      url = "https://github.com/ROCm/MIOpen/commit/e608b4325646afeabb5e52846997b926d2019d19.patch";
+      hash = "sha256-oxa3qlIC2bzbwGxrQOZXoY/S7CpLsMrnWRB7Og0tk0M=";
+    })
+    (fetchpatch {
+      url = "https://github.com/ROCm/MIOpen/commit/3413d2daaeb44b7d6eadcc03033a5954a118491e.patch";
+      hash = "sha256-ST4snUcTmmSI1Ogx815KEX9GdMnmubsavDzXCGJkiKs=";
+    })
+    (fetchpatch {
+      # [miopen] Extend HIP ISA compatibility
+      name = "Extend-MIOpen-ISA-compatibility.patch";
+      url = "https://github.com/GZGavinZhao/rocm-libraries/commit/02f0fedffdc197f146dd45f41e10990a00cde3ee.patch";
+      hash = "sha256-My32iZw75rvB4fyvUJJ2kw2bU9/39awGteFGjzijixw=";
+      relative = "projects/miopen";
+    })
+  ];
+
+  outputs = [
+    "out"
+  ]
+  ++ lib.optionals buildDocs [
+    "doc"
+  ]
+  ++ lib.optionals buildTests [
+    "test"
+  ];
+  enableParallelBuilding = true;
+  env.ROCM_PATH = clr;
+  env.LD_LIBRARY_PATH = lib.makeLibraryPath [ rocm-runtime ];
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    rocm-cmake
+    clr
+  ];
+
+  buildInputs = [
+    hipblas
+    hipblas-common
+    rocblas
+    rocmlir
+    half
+    boost
+    sqlite
+    bzip2
+    nlohmann_json
+    frugally-deep
+    roctracer
+    rocrand
+    hipblaslt
+  ]
+  ++ lib.optionals withComposableKernel [
+    composable_kernel
+  ]
+  ++ lib.optionals buildDocs [
+    latex
+    doxygen
+    sphinx
+    rocm-docs-core
+    python3Packages.sphinx-rtd-theme
+    python3Packages.breathe
+    python3Packages.myst-parser
+  ]
+  ++ lib.optionals buildTests [
+    gtest
+    zlib
+  ];
+
+  cmakeFlags = [
+    "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" supportedTargets}"
+    "-DGPU_TARGETS=${lib.concatStringsSep ";" supportedTargets}"
+    "-DGPU_ARCHS=${lib.concatStringsSep ";" supportedTargets}"
+    "-DCMAKE_VERBOSE_MAKEFILE=ON"
+    "-DCMAKE_MODULE_PATH=${clr}/hip/cmake"
+
+    # needs to stream to stdout so bzcat rather than bunzip2
+    "-DUNZIPPER=${bzip2}/bin/bzcat"
+
+    "-DCMAKE_C_COMPILER=amdclang"
+    "-DCMAKE_CXX_COMPILER=amdclang++"
+    "-DROCM_PATH=${clr}"
+    "-DHIP_ROOT_DIR=${clr}"
+    (lib.cmakeBool "MIOPEN_USE_ROCBLAS" true)
+    (lib.cmakeBool "MIOPEN_USE_HIPBLASLT" true)
+    (lib.cmakeBool "MIOPEN_USE_COMPOSABLEKERNEL" withComposableKernel)
+    (lib.cmakeBool "MIOPEN_USE_HIPRTC" true)
+    (lib.cmakeBool "MIOPEN_USE_COMGR" true)
+    "-DCMAKE_HIP_COMPILER_ROCM_ROOT=${clr}"
+    # Manually define CMAKE_INSTALL_<DIR>
+    # See: https://github.com/NixOS/nixpkgs/pull/197838
+    "-DCMAKE_INSTALL_BINDIR=bin"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DMIOPEN_BACKEND=HIP"
+  ]
+  ++ lib.optionals buildTests [
+    "-DBUILD_TESTS=ON"
+    "-DMIOPEN_TEST_ALL=ON"
+  ];
+
+  postPatch = ''
+    substituteInPlace cmake/ClangTidy.cmake \
+      --replace-fail 'macro(enable_clang_tidy)' 'macro(enable_clang_tidy)
+      endmacro()
+      macro(enable_clang_tidy_unused)' \
+      --replace-fail 'function(clang_tidy_check TARGET)' 'function(clang_tidy_check TARGET)
+      return()'
+
+    patchShebangs test src/composable_kernel fin utils install_deps.cmake
+
+    substituteInPlace src/comgr.cpp \
+      --replace-fail '"/opt/rocm"' '"${hiprtcCompileRocmPath}"'
+  ''
+  + linkKDBsTo "src/kernels"
+  + ''
+    mkdir -p build/share/miopen/db/
+  ''
+  + linkKDBsTo "build/share/miopen/db";
+
+  # Unfortunately, it seems like we have to call make on these manually
+  postBuild =
+    lib.optionalString buildDocs ''
+      python -m sphinx -T -E -b html -d _build/doctrees -D language=en ../docs _build/html
+    ''
+    + lib.optionalString buildTests ''
+      make -j$NIX_BUILD_CORES check
+    '';
+
+  postInstall = ''
+    rm $out/libexec/miopen/install_precompiled_kernels.sh
+  ''
+  + linkKDBsTo "$out/share/miopen/db"
+  + lib.optionalString buildDocs ''
+    mv ../doc/html $out/share/doc/miopen-hip
+  ''
+  + lib.optionalString buildTests ''
+    mkdir -p $test/bin
+    mv bin/test_* $test/bin
+    patchelf --set-rpath $out/lib:${
+      lib.makeLibraryPath (
+        finalAttrs.buildInputs
+        ++ [
+          clr
+          rocm-comgr
+        ]
+      )
+    } $test/bin/*
+  '';
+
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  passthru.impureTests = {
+    # bash $(nix-build -A rocmPackages.miopen.passthru.impureTests.conv) etc
+    bnorm = callPackage ./test-runtime-compilation.nix {
+      miopen = finalAttrs.finalPackage;
+      name = "bnorm";
+      testScript = "MIOpenDriver bnorm -n 16 -c 16 -H 512 -W 512 -m 1 -F 1 -s 1 -r 1";
+    };
+    conv = callPackage ./test-runtime-compilation.nix {
+      miopen = finalAttrs.finalPackage;
+      name = "conv";
+      testScript = "MIOpenDriver conv -n 1 -c 1 -H 4 -W 4 -k 1 -y 3 -x 3 -p 0 -q 0 -V 0";
+    };
+    dropout = callPackage ./test-runtime-compilation.nix {
+      miopen = finalAttrs.finalPackage;
+      name = "dropout";
+      testScript = "MIOpenDriver dropout -d 64,32,14,14";
+    };
+    pool = callPackage ./test-runtime-compilation.nix {
+      miopen = finalAttrs.finalPackage;
+      name = "pool";
+      testScript = "MIOpenDriver pool -W 1x1x4x4 -y 2 -x 2 -p 0 -q 0 -F 1 -V 0";
+    };
+  };
+  passthru.tests = {
+    # Ensure all .tn.model files can be loaded by whatever version of frugally-deep we have
+    # This is otherwise hard to verify as MIOpen will only use these models on specific,
+    # expensive Instinct GPUs
+    # If MIOpen stops embedding .tn.model files the test will also fail, and can be deleted,
+    # likely along with the frugally-deep dependency
+    can-load-models = callPackage ./test-frugally-deep-model-loading.nix {
+      inherit (finalAttrs) src version;
+      inherit frugally-deep nlohmann_json;
+    };
+  };
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Machine intelligence library for ROCm";
+    homepage = "https://github.com/ROCm/rocm-libraries/tree/develop/projects/miopen";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/rocm-modules/10/miopen/kdbs.nix b/pkgs/development/rocm-modules/10/miopen/kdbs.nix
new file mode 100644
index 000000000000..d4156a97324d
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/miopen/kdbs.nix
@@ -0,0 +1,27 @@
+# Generated by update.sh
+{
+  gfx1030 = {
+    url = "https://therock-dvc.s3.amazonaws.com/rocm-libraries/files/md5/22/c4bd38cc34d3906add061ee57b099b";
+    hash = "sha256-LESExp7sFl7osCM7HdVMpzOE0dU7953e2yzgeHSGgfI=";
+  };
+  gfx900 = {
+    url = "https://therock-dvc.s3.amazonaws.com/rocm-libraries/files/md5/cf/9c12dafe25b15ea1e93088b7b061af";
+    hash = "sha256-lFFB5GQFTjUnx3JDx816yH+96OGRt9XvBzfLFFHtUrE=";
+  };
+  gfx906 = {
+    url = "https://therock-dvc.s3.amazonaws.com/rocm-libraries/files/md5/04/b3be6a15c700ff382e0a5e136010e1";
+    hash = "sha256-cn1ODLcUQi+/QJUlWbELukMUj4+b1vjjRhhTseL9tdM=";
+  };
+  gfx908 = {
+    url = "https://therock-dvc.s3.amazonaws.com/rocm-libraries/files/md5/35/b9082b72e661dc5e37f14de1d9d4ed";
+    hash = "sha256-pI30zpZL3OEP3aeLdVpM00nHeTyD5K+XDH47g0W2A+M=";
+  };
+  gfx90a = {
+    url = "https://therock-dvc.s3.amazonaws.com/rocm-libraries/files/md5/a1/1615323e06c5774fe19cf34c51baef";
+    hash = "sha256-TkzSgY3V/Xs5YXfr69TrL8JjqDr1MZMgeBeQ/e2kEjE=";
+  };
+  gfx942 = {
+    url = "https://therock-dvc.s3.amazonaws.com/rocm-libraries/files/md5/6a/fe97d7bd441fe15280b28b6e3b1748";
+    hash = "sha256-fyhnR3+xPFkHLN36dI9UYIhqoVstt5RpareGn2S9lMM=";
+  };
+}
diff --git a/pkgs/development/rocm-modules/10/miopen/skip-preexisting-dbs.patch b/pkgs/development/rocm-modules/10/miopen/skip-preexisting-dbs.patch
new file mode 100644
index 000000000000..89be2f4076cb
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/miopen/skip-preexisting-dbs.patch
@@ -0,0 +1,22 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index d0ffaf983..0b9ed0952 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -554,7 +554,7 @@ endif()
+ function(unpack_db db_bzip2_file)
+     get_filename_component(__fname ${db_bzip2_file} NAME_WLE)
+     add_custom_command(OUTPUT ${KERNELS_BINARY_DIR}/${__fname}
+-                       COMMAND ${UNZIPPER} -dc -k ${db_bzip2_file} > ${KERNELS_BINARY_DIR}/${__fname})
++                       COMMAND test -e ${KERNELS_BINARY_DIR}/${__fname} || ${UNZIPPER} -dc -k ${db_bzip2_file} > ${KERNELS_BINARY_DIR}/${__fname})
+     string(REPLACE "." "_" __tname ${__fname})
+     add_custom_target(generate_${__tname} ALL DEPENDS ${KERNELS_BINARY_DIR}/${__fname})
+ 
+@@ -563,7 +563,7 @@ function(unpack_db db_bzip2_file)
+     if(NOT MIOPEN_USE_SQLITE_PERFDB AND __extension STREQUAL ".db")
+         add_custom_command(OUTPUT ${KERNELS_BINARY_DIR}/${__fname}.txt
+                            DEPENDS sqlite2txt generate_${__tname}
+-                           COMMAND $<TARGET_FILE:sqlite2txt> ${KERNELS_BINARY_DIR}/${__fname} ${KERNELS_BINARY_DIR}/${__fname}.txt
++                           COMMAND test -e ${KERNELS_BINARY_DIR}/${__fname}.txt || $<TARGET_FILE:sqlite2txt> ${KERNELS_BINARY_DIR}/${__fname} ${KERNELS_BINARY_DIR}/${__fname}.txt
+         )
+         add_custom_target(generate_${__tname}_txt ALL DEPENDS ${KERNELS_BINARY_DIR}/${__fname}.txt)
+         add_dependencies(generate_kernels generate_${__tname}_txt)
diff --git a/pkgs/development/rocm-modules/10/miopen/test-frugally-deep-model-loading.cpp b/pkgs/development/rocm-modules/10/miopen/test-frugally-deep-model-loading.cpp
new file mode 100644
index 000000000000..6b64b8099985
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/miopen/test-frugally-deep-model-loading.cpp
@@ -0,0 +1,55 @@
+#include <fdeep/fdeep.hpp>
+#include <iostream>
+#include <filesystem>
+#include <vector>
+#include <string>
+
+int main() {
+    std::vector<std::string> model_files;
+    std::string src_dir = std::getenv("SRC_DIR") ? std::getenv("SRC_DIR") : ".";
+
+    // collect *tn.model files except _metadata
+    try {
+        for (const auto& entry : std::filesystem::recursive_directory_iterator(src_dir)) {
+            if (entry.is_regular_file()) {
+                std::string path = entry.path().string();
+                if (path.find("tn.model") != std::string::npos && path.find("_metadata.") == std::string::npos) {
+                    model_files.push_back(path);
+                }
+            }
+        }
+    } catch (const std::exception& e) {
+        std::cerr << "Error scanning directory: " << e.what() << std::endl;
+        return 1;
+    }
+
+    if (model_files.empty()) {
+        std::cout << "No *.tn.model files found in " << src_dir << std::endl;
+        return 1;
+    }
+
+    std::cout << "Found " << model_files.size() << " model files to test" << std::endl;
+
+    int failed_count = 0;
+    for (const auto& model_file : model_files) {
+        std::cout << "Loading: " << model_file << " ... ";
+        std::cout.flush();
+
+        try {
+            const auto model = fdeep::load_model(model_file);
+            std::cout << "OK" << std::endl;
+        } catch (const std::exception& e) {
+            std::cout << "FAILED: " << e.what() << std::endl;
+            failed_count++;
+        }
+    }
+
+    if (failed_count > 0) {
+        std::cerr << "\n" << failed_count << " out of " << model_files.size()
+                    << " models failed to load" << std::endl;
+        return 1;
+    }
+
+    std::cout << "\nAll " << model_files.size() << " models loaded successfully!" << std::endl;
+    return 0;
+}
diff --git a/pkgs/development/rocm-modules/10/miopen/test-frugally-deep-model-loading.nix b/pkgs/development/rocm-modules/10/miopen/test-frugally-deep-model-loading.nix
new file mode 100644
index 000000000000..7f82083d2349
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/miopen/test-frugally-deep-model-loading.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  eigen,
+  frugally-deep,
+  functionalplus,
+  nlohmann_json,
+  src,
+  version,
+}:
+
+stdenv.mkDerivation {
+  pname = "miopen-frugally-deep-model-test";
+  inherit version src;
+
+  dontConfigure = true;
+  dontInstall = true;
+  doCheck = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    $CXX -std=c++20 \
+        -I${lib.getDev eigen}/include/eigen3 \
+        -I${lib.getDev functionalplus}/include \
+        -I${lib.getDev frugally-deep}/include \
+        -I${lib.getDev nlohmann_json}/include \
+        ${./test-frugally-deep-model-loading.cpp} \
+        -o test_models
+
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    echo "Running model loading tests..."
+    SRC_DIR="${src}" ./test_models
+    mkdir -p $out
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Test that frugally-deep can load MIOpen model files";
+    teams = with lib.teams; [ rocm ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/rocm-modules/10/miopen/test-runtime-compilation.nix b/pkgs/development/rocm-modules/10/miopen/test-runtime-compilation.nix
new file mode 100644
index 000000000000..c781d3646251
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/miopen/test-runtime-compilation.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  makeImpureTest,
+  writableTmpDirAsHomeHook,
+  miopen,
+  clr,
+  rocm-smi,
+  name,
+  testScript,
+}:
+
+makeImpureTest {
+  inherit name;
+  testedPackage = "rocmPackages.miopen";
+
+  sandboxPaths = [
+    "/sys"
+    "/dev/dri"
+    "/dev/kfd"
+  ];
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+    miopen
+    clr
+    rocm-smi
+  ];
+
+  testScript = ''
+    rocm-smi
+    ${testScript}
+  '';
+
+  meta = {
+    teams = [ lib.teams.rocm ];
+  };
+}
diff --git a/pkgs/development/rocm-modules/10/miopen/update.sh b/pkgs/development/rocm-modules/10/miopen/update.sh
new file mode 100755
index 000000000000..8e2e92585760
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/miopen/update.sh
@@ -0,0 +1,48 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix common-updater-scripts
+
+set -euo pipefail
+
+gh_curl() { curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sf "$@"; }
+
+version="${1:-$(gh_curl "https://api.github.com/repos/ROCm/rocm-libraries/releases?per_page=4" \
+  | jq -re 'map(.tag_name // .name)
+    | map(select(test("^rocm-[0-9]+\\.[0-9]+(\\.[0-9]+)?$")))
+    | first | ltrimstr("rocm-")')}"
+
+# main source version
+echo "Updating MIOpen to $version" >&2
+update-source-version rocmPackages.miopen "$version" --ignore-same-hash
+
+# kdbs.nix from s3 bucket
+cd "$(dirname "${BASH_SOURCE[0]}")"
+bucket="https://therock-dvc.s3.amazonaws.com/rocm-libraries/files/md5"
+
+# Fetch directory listing; extract name + download_url for .dvc files
+dvc_entries=$(gh_curl "https://api.github.com/repos/ROCm/rocm-libraries/contents/projects/miopen/src/kernels?ref=rocm-${version}" \
+  | jq -r '.[] | select(.name | endswith(".kdb.bz2.dvc")) | "\(.name)\t\(.download_url)"')
+
+[[ -n "$dvc_entries" ]] || { echo "No .kdb.bz2.dvc files found, upstream likely changed packaging again" >&2; exit 1; }
+
+{
+  echo "# Generated by update.sh"
+  echo "{"
+
+  while IFS=$'\t' read -r dvc_file raw_url; do
+    arch="${dvc_file%.kdb.bz2.dvc}"
+    md5=$(curl -sf "$raw_url" | awk '/- md5:/{print $3}')
+    url="${bucket}/${md5:0:2}/${md5:2}"
+    sri=$(nix --extra-experimental-features nix-command store prefetch-file --json "$url" --name "${arch}.kdb.bz2" | jq -r .hash)
+    echo "  $arch: $sri" >&2
+    cat <<EOF
+  $arch = {
+    url = "$url";
+    hash = "$sri";
+  };
+EOF
+  done <<< "$dvc_entries"
+
+  echo "}"
+} > kdbs.nix
+
+echo "Wrote kdbs.nix" >&2
