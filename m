From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cudaPackages.nvtx: build from source for CUDA 12.9 and later
Date: Wed, 14 Oct 2026 00:56:18 +0000
Message-ID: <573836.patch.a4bfd850a862@nixpkgs.nixlore.dev>
In-Reply-To: <573836@nixpkgs.nixlore.dev>
References: <573836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573836/commits/a4bfd850a862720a5cad63dcb0285c8b46c4d421
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From CUDA 12.9, the redistributable contains only the NVTX v3 headers and libnvtx3interop. Build them from
https://github.com/NVIDIA/NVTX at 3.6.0 instead, along with the CMake package configuration and the NVTXW loader.
libnvtx3interop is built from the upstream test exporting the C API and exports the same symbols as the
redistributable's.

Earlier releases also contain the NVTX v2 headers and library (libnvToolsExt), which are not open source, so they
continue to use the redistributable.

Nothing in the build depends on the CUDA release, so it uses stdenv and no CUDA name prefix, and every CUDA package
set from 12.9 on shares one derivation.

passthru.pythonVersion records the version of the Python package in python/ (versioned independently of the C/C++
API), which the update script keeps in sync, for python3Packages.nvtx.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../cuda-modules/packages/nvtx/package.nix    |   6 +-
 .../cuda-modules/packages/nvtx/source.nix     | 142 ++++++++++++++++++
 .../packages/nvtx/tests/cmake.nix             |  50 ++++++
 .../packages/nvtx/tests/cmake/CMakeLists.txt  |  21 +++
 .../packages/nvtx/tests/cmake/injection.c     |  38 +++++
 .../packages/nvtx/tests/cmake/interop.c       |  10 ++
 .../packages/nvtx/tests/cmake/range.cpp       |   7 +
 .../packages/nvtx/tests/upstream.nix          |  34 +++++
 8 files changed, 306 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/packages/nvtx/source.nix
 create mode 100644 pkgs/development/cuda-modules/packages/nvtx/tests/cmake.nix
 create mode 100644 pkgs/development/cuda-modules/packages/nvtx/tests/cmake/CMakeLists.txt
 create mode 100644 pkgs/development/cuda-modules/packages/nvtx/tests/cmake/injection.c
 create mode 100644 pkgs/development/cuda-modules/packages/nvtx/tests/cmake/interop.c
 create mode 100644 pkgs/development/cuda-modules/packages/nvtx/tests/cmake/range.cpp
 create mode 100644 pkgs/development/cuda-modules/packages/nvtx/tests/upstream.nix

diff --git a/pkgs/development/cuda-modules/packages/nvtx/package.nix b/pkgs/development/cuda-modules/packages/nvtx/package.nix
index f068c403eafb..eaf28d0a4c9f 100644
--- a/pkgs/development/cuda-modules/packages/nvtx/package.nix
+++ b/pkgs/development/cuda-modules/packages/nvtx/package.nix
@@ -1,2 +1,4 @@
-{ callPackage }:
-callPackage ./redist.nix { }
+{ callPackage, cudaOlder }:
+# From CUDA 12.9, the redistributable contains only the NVTX v3 headers and libnvtx3interop, which are built from
+# source. Earlier releases also contain the NVTX v2 headers and library (libnvToolsExt), which are not open source.
+if cudaOlder "12.9" then callPackage ./redist.nix { } else callPackage ./source.nix { }
diff --git a/pkgs/development/cuda-modules/packages/nvtx/source.nix b/pkgs/development/cuda-modules/packages/nvtx/source.nix
new file mode 100644
index 000000000000..98a6f3d85bec
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/nvtx/source.nix
@@ -0,0 +1,142 @@
+{
+  callPackage,
+  cmake,
+  common-updater-scripts,
+  curl,
+  fetchFromGitHub,
+  gnused,
+  lib,
+  markForCudatoolkitRootHook,
+  nix,
+  nix-update,
+  stdenv,
+  writeShellApplication,
+}:
+let
+  inherit (lib.strings) cmakeBool;
+in
+# NOTE: Nothing here depends on the CUDA release (markForCudatoolkitRootHook is the same in every package set), so this
+# is built with stdenv and without the CUDA name prefix: every CUDA package set from 12.9 on shares the same derivation.
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "nvtx";
+  version = "3.6.0";
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "NVTX";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YyGZlP5rhU6bfViv3tSyXfak6fuE7zEzxVimzwS3IoI=";
+  };
+
+  # NOTE: The include output matches the layout of the redistributable.
+  outputs = [
+    "out"
+    "dev"
+    "include"
+    "lib"
+  ];
+
+  outputInclude = "include";
+
+  nativeBuildInputs = [
+    cmake
+    markForCudatoolkitRootHook
+  ];
+
+  cmakeFlags = [ (cmakeBool "NVTX3_INSTALL" true) ];
+
+  # The C and C++ APIs are header-only. The redistributable also ships libnvtx3interop, a library exporting the C API
+  # for use from other languages (https://github.com/NVIDIA/NVTX#other-languages), which NVTX doesn't build. Build it
+  # from the upstream test exporting the API; the test supplies minimal CUDA and OpenCL headers for the types used by
+  # the naming functions.
+  postBuild = ''
+    nixLog "building libnvtx3interop"
+    cat > libnvtx3interop.map <<'EOF'
+    libnvtx3interop.so.1 {
+      global: nvtx*;
+      local: *;
+    };
+    EOF
+    $CC -shared -fPIC -O2 \
+      -DSUPPORT_EXTENSIONS \
+      -I"$NIX_BUILD_TOP/$sourceRoot/c/include" \
+      -I"$NIX_BUILD_TOP/$sourceRoot/tests/src/Imports/cuda_lite" \
+      -I"$NIX_BUILD_TOP/$sourceRoot/tests/src/Imports/opencl_lite" \
+      -Wl,-soname,libnvtx3interop.so.1 \
+      -Wl,--version-script=libnvtx3interop.map \
+      "$NIX_BUILD_TOP/$sourceRoot/tests/src/ExportApi.c" \
+      -o libnvtx3interop.so.1.1.0
+  '';
+
+  # Named as in the CUDA 13 redistributables.
+  postInstall = ''
+    nixLog "installing libnvtx3interop"
+    install -Dm755 libnvtx3interop.so.1.1.0 --target-directory="''${!outputLib:?}/lib"
+    ln -sv libnvtx3interop.so.1.1.0 "''${!outputLib:?}/lib/libnvtx3interop.so.1"
+    ln -sv libnvtx3interop.so.1 "''${!outputLib:?}/lib/libnvtx3interop.so"
+  '';
+
+  passthru = {
+    # The Python package (python3Packages.nvtx) is built from python/ in the same source. It is versioned independently
+    # of the C/C++ API; its version is in python/pyproject.toml.
+    pythonVersion = "0.2.16";
+
+    tests = {
+      upstream = callPackage ./tests/upstream.nix { nvtx = finalAttrs.finalPackage; };
+      cmake = callPackage ./tests/cmake.nix { nvtx = finalAttrs.finalPackage; };
+    };
+
+    updateScript = lib.getExe (writeShellApplication {
+      name = "nvtx-update";
+      runtimeInputs = [
+        common-updater-scripts
+        curl
+        gnused
+        nix
+        nix-update
+      ];
+      text = ''
+        # Releases are tagged both v<version> and v<version>-c-cpp.
+        nix-update "$UPDATE_NIX_ATTR_PATH" --version-regex '^v([0-9]+\.[0-9]+\.[0-9]+)$'
+
+        version=$(nix --extra-experimental-features nix-command eval --raw --file . "$UPDATE_NIX_ATTR_PATH.version")
+        pythonVersion=$(
+          curl -fsSL "https://raw.githubusercontent.com/NVIDIA/NVTX/v$version/python/pyproject.toml" |
+            sed -nE 's/^version = "([^"]+)"$/\1/p'
+        )
+        if [[ -z "$pythonVersion" ]]; then
+          echo "Could not determine the Python package version for NVTX $version" >&2
+          exit 1
+        fi
+
+        update-source-version \
+          "$UPDATE_NIX_ATTR_PATH" \
+          "$pythonVersion" \
+          --version-key=pythonVersion \
+          --ignore-same-hash \
+          --ignore-same-version
+      '';
+    });
+  };
+
+  meta = {
+    description = "C-based Application Programming Interface (API) for annotating events, code ranges, and resources in your applications";
+    longDescription = ''
+      NVTX is a cross-platform API for annotating source code to provide contextual information to developer tools.
+
+      The NVTX API is written in C, with wrappers provided for C++ and Python.
+    '';
+    homepage = "https://github.com/NVIDIA/NVTX";
+    changelog = "https://github.com/NVIDIA/NVTX/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; WITH asl20 llvm-exception;
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    maintainers = [ lib.maintainers.connorbaker ];
+    teams = [ lib.teams.cuda ];
+  };
+})
diff --git a/pkgs/development/cuda-modules/packages/nvtx/tests/cmake.nix b/pkgs/development/cuda-modules/packages/nvtx/tests/cmake.nix
new file mode 100644
index 000000000000..22a3ecde6b23
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/nvtx/tests/cmake.nix
@@ -0,0 +1,50 @@
+{
+  backendStdenv,
+  cmake,
+  cuda_cudart,
+  cuda_nvcc,
+  nvtx,
+}:
+# Builds programs using NVTX through its CMake package configuration and through FindCUDAToolkit, then runs them with
+# an injection library to check the annotations reach the tool.
+backendStdenv.mkDerivation {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  name = "${nvtx.name}-cmake-test";
+
+  src = ./cmake;
+
+  nativeBuildInputs = [
+    cmake
+    cuda_nvcc
+  ];
+
+  buildInputs = [
+    cuda_cudart
+    nvtx
+  ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    checkRange() {
+      local -r expected="$1"
+      local -r program="$2"
+      local output
+      output="$(NVTX_INJECTION64_PATH="$out/lib/libinjection.so" "$out/bin/$program")"
+      if [[ $output != "$expected" ]]; then
+        nixErrorLog "$program: expected '$expected', got '$output'"
+        exit 1
+      fi
+      nixLog "$program: $output"
+    }
+
+    checkRange "nvtxRangePushA: interop" interop
+    checkRange "nvtxDomainRangePushEx: range" package-config
+    checkRange "nvtxDomainRangePushEx: range" cuda-toolkit
+
+    runHook postInstallCheck
+  '';
+}
diff --git a/pkgs/development/cuda-modules/packages/nvtx/tests/cmake/CMakeLists.txt b/pkgs/development/cuda-modules/packages/nvtx/tests/cmake/CMakeLists.txt
new file mode 100644
index 000000000000..fe9e2da84879
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/nvtx/tests/cmake/CMakeLists.txt
@@ -0,0 +1,21 @@
+cmake_minimum_required(VERSION 3.24)
+project(nvtx-cmake-test LANGUAGES C CXX)
+
+find_package(nvtx3 REQUIRED CONFIG)
+find_package(CUDAToolkit REQUIRED)
+
+# A tool printing the names of the ranges pushed by the application.
+add_library(injection SHARED injection.c)
+target_link_libraries(injection PRIVATE nvtx3::nvtx3-c)
+
+# The C API exported by libnvtx3interop, as provided by FindCUDAToolkit.
+add_executable(interop interop.c)
+target_link_libraries(interop PRIVATE CUDA::nvtx3_interop)
+
+# The header-only C++ API, as provided by the NVTX package configuration and by FindCUDAToolkit.
+add_executable(package-config range.cpp)
+target_link_libraries(package-config PRIVATE nvtx3::nvtx3-cpp)
+add_executable(cuda-toolkit range.cpp)
+target_link_libraries(cuda-toolkit PRIVATE CUDA::nvtx3)
+
+install(TARGETS injection interop package-config cuda-toolkit)
diff --git a/pkgs/development/cuda-modules/packages/nvtx/tests/cmake/injection.c b/pkgs/development/cuda-modules/packages/nvtx/tests/cmake/injection.c
new file mode 100644
index 000000000000..41315e265382
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/nvtx/tests/cmake/injection.c
@@ -0,0 +1,38 @@
+#include <nvtx3/nvToolsExt.h>
+
+#include <stdio.h>
+
+static int NVTX_API rangePushA(const char* message)
+{
+    printf("nvtxRangePushA: %s\n", message);
+    return 0;
+}
+
+static int NVTX_API domainRangePushEx(nvtxDomainHandle_t domain, const nvtxEventAttributes_t* attributes)
+{
+    (void)domain;
+    printf("nvtxDomainRangePushEx: %s\n", attributes->message.ascii);
+    return 0;
+}
+
+static int setSlot(NvtxGetExportTableFunc_t getExportTable, NvtxCallbackModule module, unsigned int id,
+                   NvtxFunctionPointer function)
+{
+    const NvtxExportTableCallbacks* callbacks =
+        (const NvtxExportTableCallbacks*)getExportTable(NVTX_ETID_CALLBACKS);
+    NvtxFunctionTable table = 0;
+    unsigned int size = 0;
+    if (!callbacks || !callbacks->GetModuleFunctionTable(module, &table, &size) || id >= size)
+    {
+        return 0;
+    }
+    *table[id] = function;
+    return 1;
+}
+
+int NVTX_API InitializeInjectionNvtx2(NvtxGetExportTableFunc_t getExportTable)
+{
+    return setSlot(getExportTable, NVTX_CB_MODULE_CORE, NVTX_CBID_CORE_RangePushA, (NvtxFunctionPointer)rangePushA)
+        && setSlot(getExportTable, NVTX_CB_MODULE_CORE2, NVTX_CBID_CORE2_DomainRangePushEx,
+                   (NvtxFunctionPointer)domainRangePushEx);
+}
diff --git a/pkgs/development/cuda-modules/packages/nvtx/tests/cmake/interop.c b/pkgs/development/cuda-modules/packages/nvtx/tests/cmake/interop.c
new file mode 100644
index 000000000000..cd3c90806ccc
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/nvtx/tests/cmake/interop.c
@@ -0,0 +1,10 @@
+/* Declare the C API without the header implementation so the calls resolve to libnvtx3interop. */
+#define NVTX_NO_IMPL
+#include <nvtx3/nvToolsExt.h>
+
+int main(void)
+{
+    nvtxRangePushA("interop");
+    nvtxRangePop();
+    return 0;
+}
diff --git a/pkgs/development/cuda-modules/packages/nvtx/tests/cmake/range.cpp b/pkgs/development/cuda-modules/packages/nvtx/tests/cmake/range.cpp
new file mode 100644
index 000000000000..636512b0bd22
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/nvtx/tests/cmake/range.cpp
@@ -0,0 +1,7 @@
+#include <nvtx3/nvtx3.hpp>
+
+int main()
+{
+    nvtx3::scoped_range range{"range"};
+    return 0;
+}
diff --git a/pkgs/development/cuda-modules/packages/nvtx/tests/upstream.nix b/pkgs/development/cuda-modules/packages/nvtx/tests/upstream.nix
new file mode 100644
index 000000000000..f54c62a5e12d
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/nvtx/tests/upstream.nix
@@ -0,0 +1,34 @@
+{
+  cmake,
+  lib,
+  nvtx,
+  stdenv,
+}:
+let
+  inherit (lib.strings) cmakeBool;
+in
+# Runs the upstream test suite, which covers the C and C++ APIs, injection, and the exported API. It builds against
+# NVTX's sources rather than the installed package (tests.cmake checks that), so it checks the release being packaged.
+stdenv.mkDerivation {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  name = "${nvtx.name}-upstream-tests";
+
+  inherit (nvtx) src;
+
+  sourceRoot = "${nvtx.src.name}/tests";
+
+  nativeBuildInputs = [ cmake ];
+
+  # The tests of the CUDA APIs require a GPU and are not run.
+  cmakeFlags = [ (cmakeBool "ENABLE_CUDA" false) ];
+
+  doCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+    touch "$out"
+    runHook postInstall
+  '';
+}
