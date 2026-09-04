From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skggm: init at 0.2.8-unstable-2025-06-14
Date: Fri, 04 Sep 2026 14:23:38 +0000
Message-ID: <559907.patch.354437665531@nixpkgs.nixlore.dev>
In-Reply-To: <559907@nixpkgs.nixlore.dev>
References: <559907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559907/commits/354437665531f3b3a2c4c83524964d5e18f16ebb
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 4.6 <noreply@anthropic.com>
---
 .../python-modules/skggm/default.nix          | 129 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 131 insertions(+)
 create mode 100644 pkgs/development/python-modules/skggm/default.nix

diff --git a/pkgs/development/python-modules/skggm/default.nix b/pkgs/development/python-modules/skggm/default.nix
new file mode 100644
index 000000000000..92f413566514
--- /dev/null
+++ b/pkgs/development/python-modules/skggm/default.nix
@@ -0,0 +1,129 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  cython,
+  joblib,
+  lapack,
+  nilearn,
+  numpy,
+  scikit-learn,
+  scipy,
+  seaborn,
+  tabulate,
+
+  # tests
+  pytestCheckHook,
+
+  # passthru
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "skggm";
+  # Last official release was made in 2018, but there are several dependency
+  # bumps and compat fixes in development since then which makes this easier
+  # to package:
+  version = "0.2.8-unstable-2025-06-14";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "skggm";
+    repo = "skggm";
+    rev = "6792fe7d0079bb7c62e701921e37782a209234cb";
+    hash = "sha256-+9XxvmcWo4GMv4n+/NV/3J+pQbMkktEoy5U1c19DsEg=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace-fail \
+        "description-file = README.md" \
+        "description_file = README.md"
+  ''
+  # Don't try to build with SSE2 instructions on Aarch64:
+  + lib.optionalString stdenv.hostPlatform.isAarch64 ''
+    substituteInPlace setup.py \
+      --replace-fail "'-msse2', " ""
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "numpy"
+    "tabulate"
+  ];
+  pythonRemoveDeps = [
+    "nose"
+  ];
+  dependencies = [
+    cython
+    joblib
+    lapack
+    nilearn
+    numpy
+    scikit-learn
+    scipy
+    seaborn
+    tabulate
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Test against the _installed_ package, not the sources in the current workdir.
+  preCheck = ''
+    rm -f inverse_covariance/__init__.py
+    rm -f inverse_covariance/profiling/__init__.py
+  '';
+
+  # Disable tests that depend on outdated dependencies
+  disabledTestPaths = [
+    # Imports assert_raises/assert_allclose from sklearn.utils._testing (private module removed in
+    # scikit-learn 1.3); fails at collection time
+    "inverse_covariance/tests/quic_graph_lasso_test.py"
+
+    # QuicGraphicalLassoCV/AdaptiveGraphicalLasso use sklearn.utils.as_float_array (removed in
+    # scikit-learn 1.2); fails at import time
+    "inverse_covariance/tests/adaptive_graph_lasso_test.py"
+
+    # Calls check_estimator on all skggm estimators; they fail because
+    # QuicGraphicalLasso/ModelAverage use sklearn.utils.as_float_array (removed in scikit-learn 1.2)
+    "inverse_covariance/tests/common_test.py"
+
+    # ModelAverage imports sklearn.utils.as_float_array (removed in scikit-learn 1.2); fails at
+    # import time
+    "inverse_covariance/tests/model_average_test.py"
+
+    # MonteCarloProfile's default estimator is QuicGraphicalLasso, which uses
+    # sklearn.utils.as_float_array (removed in scikit-learn 1.2); fails at runtime
+    "inverse_covariance/profiling/tests/monte_carlo_profile_test.py"
+  ];
+
+  disabledTests = [
+    # Uses numpy.in1d which was removed in numpy 2.0
+    "test_has_approx_support"
+  ];
+
+  pythonImportsCheck = [ "inverse_covariance" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Gaussian graphical models using the scikit-learn API";
+    homepage = "https://github.com/skggm/skggm";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jherland ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac53973c897e..60a290a9a247 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19022,6 +19022,8 @@ self: super: with self; {
 
   skein = callPackage ../development/python-modules/skein { };
 
+  skggm = callPackage ../development/python-modules/skggm { };
+
   skia-pathops = callPackage ../development/python-modules/skia-pathops { };
 
   skidl = callPackage ../development/python-modules/skidl { };
