From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.emmiai-noether: init at 2026.4.0
Date: Thu, 28 May 2026 12:43:18 +0000
Message-ID: <525203.patch.937f5208c73b@nixpkgs.nixlore.dev>
In-Reply-To: <525203@nixpkgs.nixlore.dev>
References: <525203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525203/commits/937f5208c73bdc86700c57352362082790fc0570
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/emmiai-noether/default.nix | 105 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 107 insertions(+)
 create mode 100644 pkgs/development/python-modules/emmiai-noether/default.nix

diff --git a/pkgs/development/python-modules/emmiai-noether/default.nix b/pkgs/development/python-modules/emmiai-noether/default.nix
new file mode 100644
index 000000000000..0568a24f7acd
--- /dev/null
+++ b/pkgs/development/python-modules/emmiai-noether/default.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  aistore,
+  boto3,
+  einops,
+  fsspec,
+  h5py,
+  huggingface-hub,
+  hydra-core,
+  loguru,
+  numpy,
+  pandas,
+  psutil,
+  pyvista,
+  rtree,
+  submitit,
+  torch,
+  trimesh,
+  typer,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "emmiai-noether";
+  version = "2026.4.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Emmi-AI";
+    repo = "noether";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ySQxI0n4mPKio7tlRkRRdSq/ieIigznur2CZhJfbyLs=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonRelaxDeps = [
+    "numpy"
+  ];
+  dependencies = [
+    aistore
+    boto3
+    einops
+    fsspec
+    h5py
+    huggingface-hub
+    hydra-core
+    loguru
+    numpy
+    pandas
+    psutil
+    pyvista
+    rtree
+    submitit
+    torch
+    trimesh
+    typer
+  ];
+
+  pythonImportsCheck = [ "noether" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Checks if code.tar.gz exists
+    "test_train_pipeline_copies_code"
+
+    # Fails to properly count the number of cores in the sandbox
+    "test_total_cpu_count_fallback"
+    "test_total_cpu_count_linux"
+    "test_total_cpu_count_mac"
+    "test_total_cpu_count_windows"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # flaky: assert 0.32007395901018754 == 0.3 ± 0.02
+    "test_real_time_accuracy"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Deep-Learning framework for Engineering AI";
+    homepage = "https://github.com/Emmi-AI/noether";
+    changelog = "https://github.com/Emmi-AI/noether/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.enpl;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9cbd730c2751..a383a1dd9650 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5042,6 +5042,8 @@ self: super: with self; {
 
   emcee = callPackage ../development/python-modules/emcee { };
 
+  emmiai-noether = callPackage ../development/python-modules/emmiai-noether { };
+
   emoji = callPackage ../development/python-modules/emoji { };
 
   emoji-country-flag = callPackage ../development/python-modules/emoji-country-flag { };
