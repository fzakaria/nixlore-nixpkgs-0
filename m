From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchtitan: init at 0.2.2
Date: Fri, 06 Mar 2026 22:57:32 +0000
Message-ID: <497391.patch.d593889ef180@nixpkgs.nixlore.dev>
In-Reply-To: <497391@nixpkgs.nixlore.dev>
References: <497391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497391/commits/d593889ef1804f41de5f09e520e93b8f4f2b1fd8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchtitan/default.nix     | 82 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/development/python-modules/torchtitan/default.nix

diff --git a/pkgs/development/python-modules/torchtitan/default.nix b/pkgs/development/python-modules/torchtitan/default.nix
new file mode 100644
index 000000000000..44bb493de581
--- /dev/null
+++ b/pkgs/development/python-modules/torchtitan/default.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  datasets,
+  einops,
+  fsspec,
+  pillow,
+  tensorboard,
+  tokenizers,
+  tomli,
+  torch,
+  torchdata,
+  transformers,
+  tyro,
+
+  # tests
+  pytestCheckHook,
+  tomli-w,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "torchtitan";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pytorch";
+    repo = "torchtitan";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YXbbqNjmPBIFDRbvagHRIy5ph1pZmSerUxlqaF6f4cY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    datasets
+    einops
+    fsspec
+    pillow
+    tensorboard
+    tokenizers
+    tomli
+    torch
+    torchdata
+    tyro
+  ];
+
+  pythonImportsCheck = [ "torchtitan" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    tomli-w
+    transformers
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTests = [
+    # Require internet access
+    "test_list_files"
+  ];
+
+  disabledTestPaths = [
+    # Require internet access
+    "tests/unit_tests/test_tokenizer.py"
+  ];
+
+  meta = {
+    description = "PyTorch native platform for training generative AI models";
+    homepage = "https://github.com/pytorch/torchtitan";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07f3805cb669..678dcdc55d6f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19385,6 +19385,8 @@ self: super: with self; {
 
   torchsummary = callPackage ../development/python-modules/torchsummary { };
 
+  torchtitan = callPackage ../development/python-modules/torchtitan { };
+
   torchtnt = callPackage ../development/python-modules/torchtnt { };
 
   torchtune = callPackage ../development/python-modules/torchtune { };
