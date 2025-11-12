From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytorch-tokenizers: init at 1.0.1
Date: Wed, 12 Nov 2025 13:49:57 +0000
Message-ID: <460929.patch.ce042502defb@nixpkgs.nixlore.dev>
In-Reply-To: <460929@nixpkgs.nixlore.dev>
References: <460929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460929/commits/ce042502defbb1faa60802586610fc3bc43c38ef
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytorch-tokenizers/default.nix            | 94 +++++++++++++++++++
 .../dont-fetch-pybind11.patch                 | 14 +++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 110 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytorch-tokenizers/default.nix
 create mode 100644 pkgs/development/python-modules/pytorch-tokenizers/dont-fetch-pybind11.patch

diff --git a/pkgs/development/python-modules/pytorch-tokenizers/default.nix b/pkgs/development/python-modules/pytorch-tokenizers/default.nix
new file mode 100644
index 000000000000..e87b613b887a
--- /dev/null
+++ b/pkgs/development/python-modules/pytorch-tokenizers/default.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  replaceVars,
+
+  # build-system
+  cmake,
+  pybind11,
+  setuptools,
+
+  # dependencies
+  sentencepiece,
+  tiktoken,
+  tokenizers,
+
+  # tests
+  pytestCheckHook,
+  transformers,
+}:
+
+let
+  # https://github.com/meta-pytorch/tokenizers/blob/v1.0.1/CMakeLists.txt#L174-L175
+  pybind11-src = fetchFromGitHub {
+    owner = "pybind";
+    repo = "pybind11";
+    tag = "v2.13.6";
+    hash = "sha256-SNLdtrOjaC3lGHN9MAqTf51U9EzNKQLyTMNPe0GcdrU=";
+  };
+in
+buildPythonPackage rec {
+  pname = "pytorch-tokenizers";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "meta-pytorch";
+    repo = "tokenizers";
+    tag = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-1BGazimbauNBN/VfLiuhk21VEhbP07GEpPc+GAfKTQY=";
+  };
+
+  patches = [
+    (replaceVars ./dont-fetch-pybind11.patch {
+      pybind11 = pybind11-src;
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"pip>=23",' "" \
+      --replace-fail '"pytest",' ""
+  '';
+
+  build-system = [
+    cmake
+    pybind11
+    setuptools
+  ];
+  dontUseCmakeConfigure = true;
+
+  dependencies = [
+    sentencepiece
+    tiktoken
+    tokenizers
+  ];
+
+  pythonImportsCheck = [
+    "pytorch_tokenizers"
+    "pytorch_tokenizers.pytorch_tokenizers_cpp"
+  ];
+
+  preCheck = ''
+    rm -rf pytorch_tokenizers
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    transformers
+  ];
+
+  disabledTestPaths = [
+    # Require downloading models from huggingface
+    "test/test_hf_tokenizer.py"
+  ];
+
+  meta = {
+    description = "C++ implementations for various tokenizers (sentencepiece, tiktoken, etc.)";
+    homepage = "https://github.com/meta-pytorch/tokenizers";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/development/python-modules/pytorch-tokenizers/dont-fetch-pybind11.patch b/pkgs/development/python-modules/pytorch-tokenizers/dont-fetch-pybind11.patch
new file mode 100644
index 000000000000..16e97c243671
--- /dev/null
+++ b/pkgs/development/python-modules/pytorch-tokenizers/dont-fetch-pybind11.patch
@@ -0,0 +1,14 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 97f0fe6..8c78f85 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -171,8 +171,7 @@ if(TOKENIZERS_BUILD_PYTHON)
+   include(FetchContent)
+   FetchContent_Declare(
+     pybind11
+-    GIT_REPOSITORY https://github.com/pybind/pybind11.git
+-    GIT_TAG v2.13.6
++    URL @pybind11@
+   )
+   FetchContent_MakeAvailable(pybind11)
+ 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ba89f00430b1..4f04e6f9878a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15434,6 +15434,8 @@ self: super: with self; {
 
   pytorch-tabnet = callPackage ../development/python-modules/pytorch-tabnet { };
 
+  pytorch-tokenizers = callPackage ../development/python-modules/pytorch-tokenizers { };
+
   pytorch3d = callPackage ../development/python-modules/pytorch3d { };
 
   pytorchviz = callPackage ../development/python-modules/pytorchviz { };
