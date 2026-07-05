From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvshmem4py: init at 0.1.2
Date: Sun, 05 Jul 2026 20:38:21 +0000
Message-ID: <538776.patch.1498cac31609@nixpkgs.nixlore.dev>
In-Reply-To: <538776@nixpkgs.nixlore.dev>
References: <538776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538776/commits/1498cac316098b0995e1a387aaff30d6743c8e4f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nvshmem4py/default.nix     | 127 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 129 insertions(+)
 create mode 100644 pkgs/development/python-modules/nvshmem4py/default.nix

diff --git a/pkgs/development/python-modules/nvshmem4py/default.nix b/pkgs/development/python-modules/nvshmem4py/default.nix
new file mode 100644
index 000000000000..f7107ddbd523
--- /dev/null
+++ b/pkgs/development/python-modules/nvshmem4py/default.nix
@@ -0,0 +1,127 @@
+{
+  lib,
+  config,
+  buildPythonPackage,
+  cudaPackages,
+
+  # build-system
+  cython,
+  setuptools,
+
+  # dependencies
+  numpy,
+  cuda-bindings,
+  cuda-core,
+  cuda-pathfinder,
+
+  cudaSupport ? config.cudaSupport,
+}:
+let
+  inherit (cudaPackages) cudaMajorVersion libnvshmem;
+in
+buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
+  pname = "nvshmem4py-cu${cudaMajorVersion}";
+  # nvshmem4py lives inside the nvshmem source tree and is versioned independently
+  # (setuptools-scm output committed in nvshmem/version.py).
+  version = "0.1.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  inherit (libnvshmem) src;
+  sourceRoot = "${finalAttrs.src.name}/nvshmem4py";
+
+  postPatch =
+    # Upstream ships no pyproject.toml (it is generated at "wheel farm" time by
+    # scripts/generate_pyproject_toml.py, which also injects PyPI-only runtime
+    # deps like nvidia-nvshmem-cu12). We author a minimal one ourselves and let
+    # Nix provide the dependencies.
+    ''
+      cat > pyproject.toml <<EOF
+      [build-system]
+      requires = ["setuptools", "Cython"]
+      build-backend = "setuptools.build_meta"
+
+      [project]
+      name = "${finalAttrs.pname}"
+      version = "${finalAttrs.version}"
+      description = "Python bindings for NVSHMEM"
+
+      [tool.setuptools.packages.find]
+      include = ["nvshmem*"]
+
+      [tool.setuptools.package-data]
+      "nvshmem.bindings" = ["*.pxd", "*.so"]
+      "nvshmem.bindings._internal" = ["*.pxd", "*.so"]
+      "nvshmem.bindings.device.numba" = ["entry_point.h"]
+      "nvshmem.bindings.device.cute" = ["entry_point.h"]
+      EOF
+    ''
+    # setup.py reads requirements.txt into install_requires at build time; that
+    # file only exists after the CMake harness copies a requirements_cudaNN.txt
+    # over it. We handle runtime deps in Nix, so drop the read entirely.
+    + ''
+      substituteInPlace setup.py \
+        --replace-fail \
+          'install_requires=open(f"{os.path.dirname(__file__)}/requirements.txt").read().splitlines())' \
+          ')'
+    ''
+    # _numbast.py (the numba device bindings) is a 5.7MB git-LFS blob that fetchFromGitHub does not
+    # resolve, so it arrives as a pointer stub that breaks byte-compilation.
+    # It also requires numba-cuda (unpackaged) to be useful.
+    # Upstream's numba __init__ gracefully disables itself when the file is absent, so just drop the stub.
+    + ''
+      rm nvshmem/bindings/device/numba/_numbast.py
+    ''
+    # The bindings dlopen the host library by bare soname at runtime.
+    # Pin it to the store path so it is found without LD_LIBRARY_PATH.
+    + ''
+      substituteInPlace \
+        nvshmem/bindings/_internal/nvshmem.pyx \
+        nvshmem/bindings/_internal/nvshmem_linux.pyx \
+        --replace-warn \
+          '"libnvshmem_host.so.3"' \
+          '"${lib.getLib libnvshmem}/lib/libnvshmem_host.so.3"'
+    '';
+
+  # setup.py hardcodes PACKAGE_NAME from the environment.
+  env.PACKAGE_NAME = finalAttrs.pname;
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  # CUDA runtime headers (cuda_runtime_api.h, cuda_fp16.h, cuda_bf16.h) needed to
+  # compile the Cython extensions. No link-time nvshmem: it is dlopen'd at runtime.
+  # cuda_nvcc provides the crt/ headers that cuda_runtime_api.h pulls in.
+  buildInputs = [
+    cudaPackages.cuda_cudart
+    cudaPackages.cuda_nvcc
+  ];
+
+  dependencies = [
+    numpy
+    cuda-bindings
+    cuda-core
+    cuda-pathfinder
+  ];
+
+  pythonImportsCheck = [
+    "nvshmem"
+    "nvshmem.core"
+  ];
+
+  meta = {
+    description = "Pythonic interface to NVSHMEM";
+    homepage = "https://github.com/NVIDIA/nvshmem";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+    ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    broken = !cudaSupport;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dac84bd97981..ee3749092ff6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11923,6 +11923,8 @@ self: super: with self; {
 
   nvidia-ml-py = callPackage ../development/python-modules/nvidia-ml-py { };
 
+  nvshmem4py = callPackage ../development/python-modules/nvshmem4py { };
+
   nwdiag = callPackage ../development/python-modules/nwdiag { };
 
   nxt-python = callPackage ../development/python-modules/nxt-python { };
