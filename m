From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.mace-torch: init at 0.3.16
Date: Thu, 11 Jun 2026 14:45:33 +0000
Message-ID: <530757.patch.f03ca2e04c77@nixpkgs.nixlore.dev>
In-Reply-To: <530757@nixpkgs.nixlore.dev>
References: <530757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530757/commits/f03ca2e04c7765cbefabfa49d97d67bdf33a08c7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mace-torch/default.nix     | 138 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 140 insertions(+)
 create mode 100644 pkgs/development/python-modules/mace-torch/default.nix

diff --git a/pkgs/development/python-modules/mace-torch/default.nix b/pkgs/development/python-modules/mace-torch/default.nix
new file mode 100644
index 000000000000..3c8b486f643b
--- /dev/null
+++ b/pkgs/development/python-modules/mace-torch/default.nix
@@ -0,0 +1,138 @@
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
+  ase,
+  configargparse,
+  e3nn,
+  gitpython,
+  h5py,
+  lmdb,
+  matplotlib,
+  matscipy,
+  numpy,
+  opt-einsum,
+  orjson,
+  pandas,
+  prettytable,
+  python-hostlist,
+  pyyaml,
+  torch,
+  torch-ema,
+  torchmetrics,
+  tqdm,
+
+  # tests
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mace-torch";
+  version = "0.3.16";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "acesuit";
+    repo = "mace";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sJ/3c7kPe99vkliixUMqqQi2OiL3CCUdlcgpDZ/PUHA=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "e3nn"
+  ];
+  dependencies = [
+    ase
+    configargparse
+    e3nn
+    gitpython
+    h5py
+    lmdb
+    matplotlib
+    matscipy
+    numpy
+    opt-einsum
+    orjson
+    pandas
+    prettytable
+    python-hostlist
+    pyyaml
+    torch
+    torch-ema
+    torchmetrics
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "mace" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTests = [
+    # _pickle.PickleError: ScriptFunction cannot be pickled
+    "test_run_eval_fail_with_wrong_model"
+
+    # ValueError: too many values to unpack (expected 2)
+    "test_mace_mp"
+
+    # AssertionError (tensors not close)
+    "test_run_train_dipole"
+    "test_run_train_dipole_polar"
+
+    # RuntimeError: Model download failed and no local model found
+    "test_calculator_descriptor"
+    "test_compile_foundation"
+    "test_extract_config"
+    "test_finite_difference_hessian"
+    "test_foundations"
+    "test_initial_metrics_replay_head_mh0"
+    "test_initial_metrics_replay_head_mh1"
+    "test_initial_metrics_replay_head_omol"
+    "test_mace_mh_1_elements_subset_reproduces_energy_forces"
+    "test_mace_mp_energies"
+    "test_mace_mp_stresses"
+    "test_mace_off"
+    "test_mace_omol_elements_subset_reproduces_energy_forces"
+    "test_multi_reference"
+    "test_multihead_finetuning_different_formats"
+    "test_multihead_finetuning_does_not_modify_default_keyspec"
+    "test_potential_energy_and_hessian"
+    "test_remove_pt_head_omol_multihead"
+    "test_run_train_foundation"
+    "test_run_train_foundation_elements"
+    "test_run_train_foundation_elements_multihead"
+    "test_run_train_foundation_multihead"
+    "test_run_train_foundation_multihead_json"
+    "test_run_train_foundation_multihead_pseudolabeling"
+    "test_run_train_freeze"
+    "test_run_train_mh_foundation"
+    "test_run_train_soft_freeze"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # symbol not found in flat namespace '___kmpc_barrier'
+    "test_mace"
+    "test_mace_compile_stress"
+  ];
+
+  meta = {
+    description = "Fast and accurate machine learning interatomic potentials with higher order equivariant message passing";
+    homepage = "https://github.com/acesuit/mace";
+    changelog = "https://github.com/acesuit/mace/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b38e2d759fb2..f1bfd4f84c93 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9578,6 +9578,8 @@ self: super: with self; {
 
   macaddress = callPackage ../development/python-modules/macaddress { };
 
+  mace-torch = callPackage ../development/python-modules/mace-torch { };
+
   macfsevents = callPackage ../development/python-modules/macfsevents { };
 
   macholib = callPackage ../development/python-modules/macholib { };
