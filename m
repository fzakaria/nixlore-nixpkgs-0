From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torchtune: init at 0.6.1
Date: Wed, 12 Nov 2025 13:57:09 +0000
Message-ID: <460933.patch.f81081372e42@nixpkgs.nixlore.dev>
In-Reply-To: <460933@nixpkgs.nixlore.dev>
References: <460933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460933/commits/f81081372e42280c2b6f57cd25fb88655bd31729
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchtune/default.nix      | 123 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 125 insertions(+)
 create mode 100644 pkgs/development/python-modules/torchtune/default.nix

diff --git a/pkgs/development/python-modules/torchtune/default.nix b/pkgs/development/python-modules/torchtune/default.nix
new file mode 100644
index 000000000000..d205aa25f51d
--- /dev/null
+++ b/pkgs/development/python-modules/torchtune/default.nix
@@ -0,0 +1,123 @@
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
+  blobfile,
+  datasets,
+  huggingface-hub,
+  kagglehub,
+  numpy,
+  omegaconf,
+  pillow,
+  psutil,
+  safetensors,
+  sentencepiece,
+  tiktoken,
+  tokenizers,
+  torch,
+  torchdata,
+  tqdm,
+  torchao,
+  torchvision,
+
+  # tests
+  comet-ml,
+  mlflow,
+  pytest-integration,
+  pytest-mock,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "torchtune";
+  version = "0.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "meta-pytorch";
+    repo = "torchtune";
+    tag = "v${version}";
+    hash = "sha256-evhQBpZiUXriL0PAYkEzGypH21iRs37Ix6Nl5YAyeQ0=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    blobfile
+    datasets
+    huggingface-hub
+    kagglehub
+    numpy
+    omegaconf
+    pillow
+    psutil
+    safetensors
+    sentencepiece
+    tiktoken
+    tokenizers
+    torch
+    torchdata
+    tqdm
+
+    # Not explicitly listed as requirements, but effectively imported at runtime
+    torchao
+    torchvision
+  ]
+  ++ huggingface-hub.optional-dependencies.hf_transfer;
+
+  pythonImportsCheck = [ "torchtune" ];
+
+  nativeCheckInputs = [
+    comet-ml
+    mlflow
+    pytest-integration
+    pytest-mock
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTests = [
+    # AssertionError (tensors are not equal)
+    "test_stop_tokens"
+    "test_stop_tokens_batched"
+    "test_stop_tokens_batched_uneven_stopping"
+    "test_stop_tokens_batched_uneven_stopping_left_padded"
+
+    # RuntimeError: not allowed to set torch.backends.cudnn flags after disable_global_flags;
+    # please use flags() context manager instead
+    "test_deterministic_false"
+    "test_deterministic_true"
+
+    # TypeError: exceptions must be derived from Warning, not <class 'NoneType'>
+    "test_deprecated"
+
+    # Flaky
+    # AssertionError: actual: -83.3048095703125, expected: -83.15229797363281
+    "test_forward"
+    "test_forward_kv_cache"
+    "test_forward_with_2d_pos_ids"
+    "test_forward_with_curr_pos"
+    "test_forward_with_packed_pos"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # Fatal Python error: Segmentation fault
+    "test_forward_gqa"
+  ];
+
+  meta = {
+    description = "PyTorch native post-training library";
+    homepage = "https://github.com/meta-pytorch/torchtune";
+    changelog = "https://github.com/meta-pytorch/torchtune/releases/tag/${src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a609834da981..36bab22a161e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18849,6 +18849,8 @@ self: super: with self; {
 
   torchtnt = callPackage ../development/python-modules/torchtnt { };
 
+  torchtune = callPackage ../development/python-modules/torchtune { };
+
   torchvision = callPackage ../development/python-modules/torchvision { };
 
   torchvision-bin = callPackage ../development/python-modules/torchvision/bin.nix { };
