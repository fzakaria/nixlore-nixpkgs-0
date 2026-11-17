From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.pytorch-ignite: rename from ignite; unbreak
Date: Tue, 17 Nov 2026 22:32:39 +0000
Message-ID: <589664.patch.93f3757b4673@nixpkgs.nixlore.dev>
In-Reply-To: <589664@nixpkgs.nixlore.dev>
References: <589664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589664/commits/93f3757b4673994e5ca12265f9a10e35377d1718
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ignite/default.nix         | 99 -------------------
 .../python-modules/pytorch-ignite/default.nix | 99 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 102 insertions(+), 101 deletions(-)
 delete mode 100644 pkgs/development/python-modules/ignite/default.nix
 create mode 100644 pkgs/development/python-modules/pytorch-ignite/default.nix

diff --git a/pkgs/development/python-modules/ignite/default.nix b/pkgs/development/python-modules/ignite/default.nix
deleted file mode 100644
index bb4e5237c410..000000000000
--- a/pkgs/development/python-modules/ignite/default.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
-  pytestCheckHook,
-  pytest-xdist,
-  torchvision,
-  matplotlib,
-  mock,
-  packaging,
-  torch,
-}:
-
-buildPythonPackage rec {
-  pname = "ignite";
-  version = "0.5.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pytorch";
-    repo = "ignite";
-    tag = "v${version}";
-    hash = "sha256-taf1T5zSX436Bn2qLL8ba/fXyFtu51uOvYcWerpEQ1E=";
-  };
-
-  build-system = [ hatchling ];
-
-  dependencies = [
-    packaging
-    torch
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    matplotlib
-    mock
-    pytest-xdist
-    torchvision
-  ];
-
-  # async isn't correctly closed so it will fail after test suite.
-  doCheck = false;
-
-  enabledTestPaths = [
-    "tests/"
-  ];
-
-  # Some packages are not in NixPkgs; other tests try to build distributed
-  # models, which doesn't work in the sandbox.
-  # avoid tests which need special packages
-  disabledTestPaths = [
-    "tests/ignite/contrib/handlers/test_clearml_logger.py"
-    "tests/ignite/contrib/handlers/test_lr_finder.py"
-    "tests/ignite/contrib/handlers/test_trains_logger.py"
-    "tests/ignite/metrics/nlp/test_bleu.py"
-    "tests/ignite/metrics/nlp/test_rouge.py"
-    "tests/ignite/metrics/gan" # requires pytorch_fid; tries to download model to $HOME
-    "tests/ignite/metrics/test_dill.py"
-    "tests/ignite/metrics/test_psnr.py"
-    "tests/ignite/metrics/test_ssim.py"
-  ];
-
-  # disable tests which need specific packages
-  disabledTests = [
-    "idist"
-    "mlflow"
-    "tensorboard"
-    "test_gpu_info" # needs pynvml
-    "test_integration"
-    "test_output_handler" # needs mlflow
-    "test_pbar" # slight output differences
-    "test_setup_clearml_logging"
-    "test_setup_neptune"
-    "test_setup_plx"
-    "test_write_results"
-    "trains"
-    "visdom"
-  ];
-
-  pythonImportsCheck = [
-    "ignite"
-    "ignite.engine"
-    "ignite.handlers"
-    "ignite.metrics"
-    "ignite.distributed"
-    "ignite.exceptions"
-    "ignite.utils"
-    "ignite.contrib"
-  ];
-
-  meta = {
-    description = "High-level training library for PyTorch";
-    homepage = "https://pytorch-ignite.ai";
-    changelog = "https://github.com/pytorch/ignite/releases/tag/${src.tag}";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.bcdarwin ];
-  };
-}
diff --git a/pkgs/development/python-modules/pytorch-ignite/default.nix b/pkgs/development/python-modules/pytorch-ignite/default.nix
new file mode 100644
index 000000000000..17e5edd50199
--- /dev/null
+++ b/pkgs/development/python-modules/pytorch-ignite/default.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  pytest-xdist,
+  torchvision,
+  matplotlib,
+  mock,
+  packaging,
+  torch,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytorch-ignite";
+  version = "0.5.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pytorch";
+    repo = "ignite";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-taf1T5zSX436Bn2qLL8ba/fXyFtu51uOvYcWerpEQ1E=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    packaging
+    torch
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    matplotlib
+    mock
+    pytest-xdist
+    torchvision
+  ];
+
+  # async isn't correctly closed so it will fail after test suite.
+  doCheck = false;
+
+  enabledTestPaths = [
+    "tests/"
+  ];
+
+  # Some packages are not in NixPkgs; other tests try to build distributed
+  # models, which doesn't work in the sandbox.
+  # avoid tests which need special packages
+  disabledTestPaths = [
+    "tests/ignite/contrib/handlers/test_clearml_logger.py"
+    "tests/ignite/contrib/handlers/test_lr_finder.py"
+    "tests/ignite/contrib/handlers/test_trains_logger.py"
+    "tests/ignite/metrics/nlp/test_bleu.py"
+    "tests/ignite/metrics/nlp/test_rouge.py"
+    "tests/ignite/metrics/gan" # requires pytorch_fid; tries to download model to $HOME
+    "tests/ignite/metrics/test_dill.py"
+    "tests/ignite/metrics/test_psnr.py"
+    "tests/ignite/metrics/test_ssim.py"
+  ];
+
+  # disable tests which need specific packages
+  disabledTests = [
+    "idist"
+    "mlflow"
+    "tensorboard"
+    "test_gpu_info" # needs pynvml
+    "test_integration"
+    "test_output_handler" # needs mlflow
+    "test_pbar" # slight output differences
+    "test_setup_clearml_logging"
+    "test_setup_neptune"
+    "test_setup_plx"
+    "test_write_results"
+    "trains"
+    "visdom"
+  ];
+
+  pythonImportsCheck = [
+    "ignite"
+    "ignite.engine"
+    "ignite.handlers"
+    "ignite.metrics"
+    "ignite.distributed"
+    "ignite.exceptions"
+    "ignite.utils"
+    "ignite.contrib"
+  ];
+
+  meta = {
+    description = "High-level training library for PyTorch";
+    homepage = "https://pytorch-ignite.ai";
+    changelog = "https://github.com/pytorch/ignite/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.bcdarwin ];
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d760c296947e..b19e5fbf8cfa 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -351,6 +351,7 @@ mapAliases {
   hypothesis_6_136 = throw "'hypothesis_6_136' has been removed as it's not needed anymore"; # Added 2026-08-26
   ibmiotf = throw "'ibmiotf' has been removed as it was unmaintained upstream and the corresponding home-assistant integration was removed"; # Added 2026-05-04
   idna-ssl = throw "'idna-ssl' has been removed as it was archived upstream"; # Added 2026-04-23
+  ignite = pytorch-ignite; # added 2026-11-17
   IMAPClient = throw "'IMAPClient' has been renamed to/replaced by 'imapclient'"; # Converted to throw 2025-10-29
   inlinestyler = throw "inlinestyler has been removed because it is no longer maintained"; # added 2025-08-09
   ionhash = throw "ionhash has been removed due to being unmaintained upstream"; # added 2025-07-30
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2d398202ea5..ce930fbefd63 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8381,8 +8381,6 @@ self: super: with self; {
 
   igloohome-api = callPackage ../development/python-modules/igloohome-api { };
 
-  ignite = callPackage ../development/python-modules/ignite { };
-
   ignorant = callPackage ../development/python-modules/ignorant { };
 
   igraph = callPackage ../development/python-modules/igraph { inherit (pkgs) igraph; };
@@ -17677,6 +17675,8 @@ self: super: with self; {
 
   pytorch-bench = callPackage ../development/python-modules/pytorch-bench { };
 
+  pytorch-ignite = callPackage ../development/python-modules/pytorch-ignite { };
+
   pytorch-lightning = callPackage ../development/python-modules/pytorch-lightning { };
 
   pytorch-memlab = callPackage ../development/python-modules/pytorch-memlab { };
