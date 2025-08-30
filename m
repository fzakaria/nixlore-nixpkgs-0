From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.syne-tune: init at 0.14.2
Date: Sat, 30 Aug 2025 07:07:05 +0000
Message-ID: <438533.patch.036b471cb6bc@nixpkgs.nixlore.dev>
In-Reply-To: <438533@nixpkgs.nixlore.dev>
References: <438533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438533/commits/036b471cb6bc50b3ae59f699a812aea4799c75ab
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/syne-tune/default.nix      | 146 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 148 insertions(+)
 create mode 100644 pkgs/development/python-modules/syne-tune/default.nix

diff --git a/pkgs/development/python-modules/syne-tune/default.nix b/pkgs/development/python-modules/syne-tune/default.nix
new file mode 100644
index 000000000000..00058a4ae46d
--- /dev/null
+++ b/pkgs/development/python-modules/syne-tune/default.nix
@@ -0,0 +1,146 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  dill,
+  numpy,
+  pandas,
+  sortedcontainers,
+  typing-extensions,
+
+  # optional-dependencies
+  autograd,
+  botorch,
+  # configspace,
+  fastparquet,
+  h5py,
+  huggingface-hub,
+  matplotlib,
+  onnxruntime,
+  pymoo,
+  pyyaml,
+  scikit-learn,
+  scipy,
+  # smac,
+  statsmodels,
+  swig,
+  xgboost,
+  # yahpo-gym,
+
+  # tests
+  pytestCheckHook,
+  pytest-timeout,
+  ray,
+  writableTmpDirAsHomeHook,
+}:
+buildPythonPackage rec {
+  pname = "syne-tune";
+  version = "0.14.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "syne-tune";
+    repo = "syne-tune";
+    tag = "v${version}";
+    hash = "sha256-51QyfJ0XOcXTeE95YOhtUmhat23joaEYvUnk7hYfksY=";
+  };
+
+  postPatch = ''
+    substituteInPlace syne_tune/optimizer/schedulers/synchronous/hyperband.py \
+     --replace-fail 'metric_val=np.NAN' 'metric_val=np.nan'
+    substituteInPlace syne_tune/optimizer/schedulers/synchronous/dehb.py \
+     --replace-fail 'result_failed.metric_val = np.NAN' 'result_failed.metric_val = np.nan'
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "numpy"
+  ];
+
+  dependencies = [
+    dill
+    numpy
+    pandas
+    sortedcontainers
+    typing-extensions
+  ];
+
+  optional-dependencies = lib.fix (self: {
+    blackbox-repository = [
+      fastparquet
+      h5py
+      huggingface-hub
+      numpy
+      pandas
+      scikit-learn
+      xgboost
+    ];
+    bore = [
+      scikit-learn
+      xgboost
+    ];
+    botorch = [ botorch ];
+    gpsearchers = [
+      autograd
+      scipy
+    ];
+    kde = [ statsmodels ];
+    moo = [
+      pymoo
+      scipy
+    ];
+    sklearn = [ scikit-learn ];
+    # smac = [ smac swig ]; # smac unavailable on nixpkgs
+    visual = [ matplotlib ];
+    # yahpo = [ configspace onnxruntime pandas pyyaml yahpo-gym ]; # yahpo-gym unavailable on nixpkgs
+  });
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-timeout
+    ray
+    writableTmpDirAsHomeHook
+  ]
+  ++ ray.optional-dependencies.tune
+  ++ optional-dependencies.blackbox-repository
+  ++ optional-dependencies.bore
+  ++ optional-dependencies.botorch
+  ++ optional-dependencies.gpsearchers
+  ++ optional-dependencies.kde
+  ++ optional-dependencies.sklearn;
+
+  disabledTests = [
+    # NameError: name 'HV' is not defined
+    # these require pkg `pymoo` and adding `pymoo` raises:
+    # setuptools.errors.PackageDiscoveryError: Multiple top-level packages discovered in a flat-layout: ['cma', 'notebooks'].
+    "test_append_hypervolume_indicator"
+    "test_hypervolume"
+    "test_hypervolume_progress"
+    "test_hypervolume_simple"
+  ];
+
+  disabledTestPaths = [
+    # legacy test
+    "tst/schedulers/test_legacy_schedulers_api.py"
+  ];
+
+  pythonImportsCheck = [
+    "syne_tune"
+  ];
+
+  meta = {
+    description = "Large scale asynchronous hyperparameter and architecture optimization library";
+    homepage = "https://github.com/syne-tune/syne-tune";
+    changelog = "https://github.com/syne-tune/syne-tune/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ daspk04 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1f45c475922e..bd6c516449d1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17740,6 +17740,8 @@ self: super: with self; {
     }
   );
 
+  syne-tune = callPackage ../development/python-modules/syne-tune { };
+
   synergy = callPackage ../development/python-modules/synergy { };
 
   synology-srm = callPackage ../development/python-modules/synology-srm { };
