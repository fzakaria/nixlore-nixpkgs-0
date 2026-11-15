From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gpurir: rename from gpu-rir
Date: Sun, 15 Nov 2026 20:10:41 +0000
Message-ID: <588725.patch.9a558c821513@nixpkgs.nixlore.dev>
In-Reply-To: <588725@nixpkgs.nixlore.dev>
References: <588725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588725/commits/9a558c82151328920728fc1bd9d1b371d9e19370
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream project is named gpuRIR, but `pythonMetadataCheckPhase` looked for the old pname `gpu-rir` and failed the build.

Assisted-By: Claude Opus 5.5

Ref: #587421
---
 .../python-modules/gpu-rir/default.nix        | 83 -------------------
 .../python-modules/gpurir/default.nix         | 83 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 86 insertions(+), 85 deletions(-)
 delete mode 100644 pkgs/development/python-modules/gpu-rir/default.nix
 create mode 100644 pkgs/development/python-modules/gpurir/default.nix

diff --git a/pkgs/development/python-modules/gpu-rir/default.nix b/pkgs/development/python-modules/gpu-rir/default.nix
deleted file mode 100644
index 5f86a484ca41..000000000000
--- a/pkgs/development/python-modules/gpu-rir/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  cmake,
-  setuptools,
-
-  # nativeBuildInputs
-  autoAddDriverRunpath,
-  cudaPackages,
-
-  # dependencies
-  numpy,
-  scipy,
-}:
-
-buildPythonPackage {
-  pname = "gpu-rir";
-  version = "0-unstable-2025-01-20";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "DavidDiazGuerra";
-    repo = "gpuRIR";
-    rev = "fd8af43a4a113d3c2c05f0085a0119ecb1f1a484";
-    hash = "sha256-nYi91iaNb9gswYzXW7aNpD3yYIgMvTen9r02G4d6joo=";
-  };
-
-  # Inject cmakeFlags in the cmake call
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail \
-        "cmake_args = [" \
-        "cmake_args = os.environ.get('cmakeFlags', \"\").split() + ["
-  '';
-
-  build-system = [
-    cmake
-    setuptools
-  ];
-  dontUseCmakeConfigure = true;
-
-  nativeBuildInputs = [
-    autoAddDriverRunpath
-    cudaPackages.cuda_nvcc
-  ];
-
-  # TODO: Investigate why (deprecated) FindCUDA fails to set these variables
-  cmakeFlags = [
-    (lib.cmakeFeature "CUDA_CUFFT_LIBARIES" "${lib.getLib cudaPackages.libcufft}/lib/libcufft.so")
-    (lib.cmakeFeature "CUDA_curand_LIBRARY" "${lib.getLib cudaPackages.libcurand}/lib/libcurand.so")
-  ];
-
-  buildInputs = with cudaPackages; [
-    cccl # <nv/target>
-    cuda_cudart # cuda_runtime.h
-    libcufft
-    libcurand
-  ];
-
-  dependencies = [
-    numpy
-    scipy
-  ];
-
-  pythonImportsCheck = [ "gpuRIR" ];
-  # Fails at import because there is no GPU access in the sandbox:
-  # Check whether the following modules can be imported: gpuRIR
-  # GPUassert: CUDA driver version is insufficient for CUDA runtime version /build/source/src/gpuRIR_cuda.cu 1037
-  dontUsePythonImportsCheck = true;
-
-  # No tests
-  doCheck = false;
-
-  meta = {
-    description = "Python library for Room Impulse Response (RIR) simulation with GPU acceleration";
-    homepage = "https://github.com/DavidDiazGuerra/gpuRIR";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-  };
-}
diff --git a/pkgs/development/python-modules/gpurir/default.nix b/pkgs/development/python-modules/gpurir/default.nix
new file mode 100644
index 000000000000..eb6b113efbdc
--- /dev/null
+++ b/pkgs/development/python-modules/gpurir/default.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cmake,
+  setuptools,
+
+  # nativeBuildInputs
+  autoAddDriverRunpath,
+  cudaPackages,
+
+  # dependencies
+  numpy,
+  scipy,
+}:
+
+buildPythonPackage {
+  pname = "gpurir";
+  version = "0-unstable-2025-01-20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DavidDiazGuerra";
+    repo = "gpuRIR";
+    rev = "fd8af43a4a113d3c2c05f0085a0119ecb1f1a484";
+    hash = "sha256-nYi91iaNb9gswYzXW7aNpD3yYIgMvTen9r02G4d6joo=";
+  };
+
+  # Inject cmakeFlags in the cmake call
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail \
+        "cmake_args = [" \
+        "cmake_args = os.environ.get('cmakeFlags', \"\").split() + ["
+  '';
+
+  build-system = [
+    cmake
+    setuptools
+  ];
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    autoAddDriverRunpath
+    cudaPackages.cuda_nvcc
+  ];
+
+  # TODO: Investigate why (deprecated) FindCUDA fails to set these variables
+  cmakeFlags = [
+    (lib.cmakeFeature "CUDA_CUFFT_LIBARIES" "${lib.getLib cudaPackages.libcufft}/lib/libcufft.so")
+    (lib.cmakeFeature "CUDA_curand_LIBRARY" "${lib.getLib cudaPackages.libcurand}/lib/libcurand.so")
+  ];
+
+  buildInputs = with cudaPackages; [
+    cccl # <nv/target>
+    cuda_cudart # cuda_runtime.h
+    libcufft
+    libcurand
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+  ];
+
+  pythonImportsCheck = [ "gpuRIR" ];
+  # Fails at import because there is no GPU access in the sandbox:
+  # Check whether the following modules can be imported: gpuRIR
+  # GPUassert: CUDA driver version is insufficient for CUDA runtime version /build/source/src/gpuRIR_cuda.cu 1037
+  dontUsePythonImportsCheck = true;
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    description = "Python library for Room Impulse Response (RIR) simulation with GPU acceleration";
+    homepage = "https://github.com/DavidDiazGuerra/gpuRIR";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8fb295ef6feb..2ca74d37476a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -319,6 +319,7 @@ mapAliases {
   gpapi = throw "'gpapi' has been superseded by google-api-python-client"; # Added 2025-11-09
   gpgme = gpg; # added 2026-06-26
   gplaycli = throw "'gplaycli' has been removed as it was broken and lacked maintenance"; # Added 2025-11-09
+  gpu-rir = gpurir; # added 2026-11-15
   gpy = throw "'gpy' has been removed as it is based on 'paramz', which was removed"; # added 2025-11-10
   gradient = throw "'gradient' has been removed because it was archived upstream. Upstream strongly recommends to migrate to pydo."; # Added 2026-10-15
   gradient-utils = throw "'gradient-utils' has been removed because it was archived upstream and unused in tree."; # Added 2026-10-15
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 377fb169116e..e850806a31a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7320,10 +7320,10 @@ self: super: with self; {
 
   gptcache = callPackage ../development/python-modules/gptcache { };
 
-  gpu-rir = callPackage ../development/python-modules/gpu-rir { };
-
   gpuctypes = callPackage ../development/python-modules/gpuctypes { };
 
+  gpurir = callPackage ../development/python-modules/gpurir { };
+
   gpustat = callPackage ../development/python-modules/gpustat { };
 
   gputil = callPackage ../development/python-modules/gputil { };
