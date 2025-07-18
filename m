From: "Philipp Arras" <c@philipp-arras.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nifty: 8.5.7 -> 9.1.0
Date: Fri, 18 Jul 2025 09:55:50 +0000
Message-ID: <426327.patch.543176d681f4@nixpkgs.nixlore.dev>
In-Reply-To: <426327@nixpkgs.nixlore.dev>
References: <426327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426327/commits/543176d681f423bd2e7cb699c95aebc9068d497c
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nifty/default.nix          | 122 ++++++++++++++++++
 .../python-modules/nifty8/default.nix         | 115 -----------------
 pkgs/top-level/python-packages.nix            |   2 +-
 3 files changed, 123 insertions(+), 116 deletions(-)
 create mode 100644 pkgs/development/python-modules/nifty/default.nix
 delete mode 100644 pkgs/development/python-modules/nifty8/default.nix

diff --git a/pkgs/development/python-modules/nifty/default.nix b/pkgs/development/python-modules/nifty/default.nix
new file mode 100644
index 000000000000..f0a0138ce51f
--- /dev/null
+++ b/pkgs/development/python-modules/nifty/default.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitLab,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  astropy,
+  ducc0,
+  h5py,
+  jax,
+  jaxlib,
+  matplotlib,
+  mpi,
+  mpi4py,
+  numpy,
+  scipy,
+
+  # test
+  pytestCheckHook,
+  pytest-xdist,
+  mpiCheckPhaseHook,
+  openssh,
+
+  # CUDA
+  config,
+  cudaSupport ? config.cudaSupport,
+  cudaPackages,
+  cupy,
+}:
+buildPythonPackage rec {
+  pname = "nifty";
+  version = "9.1.0";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.mpcdf.mpg.de";
+    owner = "ift";
+    repo = "nifty";
+    tag = version;
+    hash = "sha256-hr3/kTQSMpMzt5dkMchSyOm2i8+az9bf327pG27ni9s=";
+  };
+
+  # nifty.re is the jax-backed version of nifty (the regular one uses numpy/cupy).
+  # It is not compatible with the latest jax update:
+  # https://gitlab.mpcdf.mpg.de/ift/nifty/-/issues/414
+  # While the issue is being fixed by upstream, we completely remove this package from the source and the tests.
+  postPatch = ''
+    rm -r nifty/re
+    rm -r test/test_re
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies =
+    [
+      ducc0
+      h5py
+      matplotlib
+      mpi4py
+      mpi
+      numpy
+      scipy
+    ]
+    ++ lib.optionals cudaSupport [
+      cupy
+      cudaPackages.cudatoolkit
+    ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+    mpiCheckPhaseHook
+    openssh
+  ];
+
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Fatal Python error: Aborted
+    # matplotlib/backend_bases.py", line 2654 in create_with_canvas
+    "test_optimize_kl_domain_expansion"
+    "test_plot_priorsamples"
+  ];
+
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Fatal Python error: Aborted
+    # matplotlib/backend_bases.py", line 2654 in create_with_canvas
+    "test/test_plot.py"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+  postCheck =
+    lib.optionalString
+      (
+        # Fails on aarch64-linux with:
+        # hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
+        # All nodes which are allocated for this job are already filled.
+        !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)
+      )
+      ''
+        ${lib.getExe' mpi "mpirun"} -n 2 --bind-to none python3 -m pytest test/test_cl/test_mpi
+      '';
+
+  pythonImportsCheck = [ "nifty" ];
+
+  meta = {
+    homepage = "https://gitlab.mpcdf.mpg.de/ift/nifty";
+    changelog = "https://gitlab.mpcdf.mpg.de/ift/nifty/-/blob/${version}/ChangeLog.md";
+    description = "Bayesian Imaging library for high-dimensional posteriors";
+    longDescription = ''
+      NIFTy, "Numerical Information Field Theory", is a Bayesian imaging library.
+      It is designed to infer the million to billion dimensional posterior
+      distribution in the image space from noisy input data.  At the core of
+      NIFTy lies a set of powerful Gaussian Process (GP) models and accurate
+      Variational Inference (VI) algorithms.
+    '';
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ parras ];
+  };
+}
diff --git a/pkgs/development/python-modules/nifty8/default.nix b/pkgs/development/python-modules/nifty8/default.nix
deleted file mode 100644
index d97ba353fca6..000000000000
--- a/pkgs/development/python-modules/nifty8/default.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitLab,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  astropy,
-  ducc0,
-  h5py,
-  jax,
-  jaxlib,
-  matplotlib,
-  mpi,
-  mpi4py,
-  numpy,
-  scipy,
-
-  # test
-  pytestCheckHook,
-  pytest-xdist,
-  mpiCheckPhaseHook,
-  openssh,
-}:
-
-buildPythonPackage rec {
-  pname = "nifty8";
-  version = "8.5.7";
-  pyproject = true;
-
-  src = fetchFromGitLab {
-    domain = "gitlab.mpcdf.mpg.de";
-    owner = "ift";
-    repo = "nifty";
-    tag = "v${version}";
-    hash = "sha256-5KPmM1UaXnS/ZEsnyFyxvDk4Nc4m6AT5FDgmCG6U6YU=";
-  };
-
-  # nifty8.re is the jax-backed version of nifty8 (the regular one uses numpy).
-  # It is not compatible with the latest jax update:
-  # https://gitlab.mpcdf.mpg.de/ift/nifty/-/issues/414
-  # While the issue is being fixed by upstream, we completely remove this package from the source and the tests.
-  postPatch = ''
-    rm -r src/re
-    rm -r test/test_re
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    astropy
-    ducc0
-    h5py
-    jax
-    jaxlib
-    matplotlib
-    mpi4py
-    mpi
-    numpy
-    scipy
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-xdist
-    mpiCheckPhaseHook
-    openssh
-  ];
-
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # Fatal Python error: Aborted
-    # matplotlib/backend_bases.py", line 2654 in create_with_canvas
-    "test_optimize_kl_domain_expansion"
-    "test_plot_priorsamples"
-  ];
-
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
-    # Fatal Python error: Aborted
-    # matplotlib/backend_bases.py", line 2654 in create_with_canvas
-    "test/test_plot.py"
-  ];
-
-  __darwinAllowLocalNetworking = true;
-  postCheck =
-    lib.optionalString
-      (
-        # Fails on aarch64-linux with:
-        # hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
-        # All nodes which are allocated for this job are already filled.
-        !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)
-      )
-      ''
-        ${lib.getExe' mpi "mpirun"} -n 2 --bind-to none python3 -m pytest test/test_mpi
-      '';
-
-  pythonImportsCheck = [ "nifty8" ];
-
-  meta = {
-    homepage = "https://gitlab.mpcdf.mpg.de/ift/nifty";
-    changelog = "https://gitlab.mpcdf.mpg.de/ift/nifty/-/blob/v${version}/ChangeLog.md";
-    description = "Bayesian Imaging library for high-dimensional posteriors";
-    longDescription = ''
-      NIFTy, "Numerical Information Field Theory", is a Bayesian imaging library.
-      It is designed to infer the million to billion dimensional posterior
-      distribution in the image space from noisy input data.  At the core of
-      NIFTy lies a set of powerful Gaussian Process (GP) models and accurate
-      Variational Inference (VI) algorithms.
-    '';
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ parras ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d231cd21957d..09e565965860 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10298,7 +10298,7 @@ self: super: with self; {
 
   nidaqmx = callPackage ../development/python-modules/nidaqmx { };
 
-  nifty8 = callPackage ../development/python-modules/nifty8 { };
+  nifty = callPackage ../development/python-modules/nifty { };
 
   nikola = callPackage ../development/python-modules/nikola { };
 
