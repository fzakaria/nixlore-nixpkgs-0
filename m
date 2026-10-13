From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.rmm: init at 26.08.00
Date: Tue, 13 Oct 2026 21:39:38 +0000
Message-ID: <573784.patch.cb4b505c8508@nixpkgs.nixlore.dev>
In-Reply-To: <573784@nixpkgs.nixlore.dev>
References: <573784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573784/commits/cb4b505c8508e739cfceb3f3a73fcd60fda9bc38
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for libcuvs

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../development/cuda-modules/packages/rmm.nix | 124 ++++++++++++++++++
 1 file changed, 124 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/packages/rmm.nix

diff --git a/pkgs/development/cuda-modules/packages/rmm.nix b/pkgs/development/cuda-modules/packages/rmm.nix
new file mode 100644
index 000000000000..e378d4a1f75c
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/rmm.nix
@@ -0,0 +1,124 @@
+{
+  _cuda,
+  addDriverRunpath,
+  backendStdenv,
+  cmake,
+  cuda_cudart,
+  cuda_nvcc,
+  cudaAtLeast,
+  cudaMajorMinorVersion,
+  cudaNamePrefix,
+  fetchFromGitHub,
+  flags,
+  gitUpdater,
+  gtest,
+  lib,
+  ninja,
+  rapids-cmake,
+  rapids-logger,
+  testers,
+}:
+let
+  # TODO(@ethancedwards8):
+  # the redist for cuda_nvtx doesnt ship the cmake config package, but github does
+  # so this is why we're vendoring
+  nvtxSrc = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "NVTX";
+    tag = "v3.2.0";
+    hash = "sha256-uB1HHLVoOO0rWOcOqfypdiveagnjDcQQZNP7xBHhCwE=";
+  };
+in
+backendStdenv.mkDerivation (finalAttrs: {
+  name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
+  pname = "rmm";
+  version = "26.08.00";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "rapidsai";
+    repo = "rmm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NcTUF//6t/1+x2X1X4izPQpeC0BXHnulvgLMn/1ya3M=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/cpp";
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    cuda_nvcc
+    rapids-cmake
+  ];
+
+  buildInputs = [
+    cuda_cudart
+    (lib.getOutput "static" cuda_cudart)
+  ];
+
+  propagatedBuildInputs = [
+    rapids-logger
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" flags.cmakeCudaArchitecturesString)
+    (lib.cmakeBool "BUILD_BENCHMARKS" false)
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeFeature "CPM_GTest_SOURCE" gtest.src.outPath)
+    (lib.cmakeFeature "CPM_nvtx3_SOURCE" nvtxSrc.outPath)
+    # The installed `*-header-search.cmake` files resolve `<prefix>/${CMAKE_INSTALL_INCLUDEDIR}`
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=maybe-uninitialized";
+
+  doCheck = false; # needs gpu
+
+  # stolen from cutlass
+  # NOTE: Because the test cases immediately create and try to run the binaries, we don't have an opportunity
+  # to patch them with autoAddDriverRunpath. To get around this, we add the driver runpath to the environment.
+  # TODO: This would break Jetson when using cuda_compat, as it must come first.
+  preCheck = lib.optionalString finalAttrs.finalPackage.doCheck ''
+    export LD_LIBRARY_PATH="$(readlink -mnv "${addDriverRunpath.driverLink}/lib")"
+  '';
+
+  passthru = {
+    tests.cmake-config = testers.hasCmakeConfigModules {
+      moduleNames = [ "rmm" ];
+      package = finalAttrs.finalPackage;
+      # find_dependency(CUDAToolkit) in the installed config needs nvcc
+      nativeBuildInputs = [ cuda_nvcc ];
+      buildInputs = [ cuda_cudart ];
+    };
+    gpuCheck = finalAttrs.finalPackage.overrideAttrs {
+      requiredSystemFeatures = [
+        "big-parallel"
+        "cuda"
+      ];
+      doCheck = true;
+    };
+    platformAssertions = [
+      {
+        message = "RAPIDS 26.08 requires CCCL 3.4.3, first shipped with CUDA 13.4 (found ${cudaMajorMinorVersion})";
+        assertion = cudaAtLeast "13.4";
+      }
+    ];
+  };
+
+  meta = {
+    description = "RAPIDS Memory Manager";
+    homepage = "https://github.com/rapidsai/rmm";
+    changelog = "https://github.com/rapidsai/rmm/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    badPlatforms = _cuda.lib._mkMetaBadPlatforms finalAttrs;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    teams = [ lib.teams.cuda ];
+  };
+})
