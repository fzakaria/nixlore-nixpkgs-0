From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python314Packages.pyopenjtalk-plus: init at 0.4.1.post9
Date: Tue, 25 Aug 2026 13:08:07 +0000
Message-ID: <556403.patch.947cde199384@nixpkgs.nixlore.dev>
In-Reply-To: <556403@nixpkgs.nixlore.dev>
References: <556403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556403/commits/947cde1993845f56b8ef046cb46a25dec27be6d2
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: dirge/0.24+ollama/library/qwen3.8
---
 .../pyopenjtalk-plus/default.nix              | 91 +++++++++++++++++++
 .../pyopenjtalk-plus/tsqyomi_model_dir.patch  | 14 +++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 107 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyopenjtalk-plus/default.nix
 create mode 100644 pkgs/development/python-modules/pyopenjtalk-plus/tsqyomi_model_dir.patch

diff --git a/pkgs/development/python-modules/pyopenjtalk-plus/default.nix b/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
new file mode 100644
index 000000000000..bfb8bbf8b5c6
--- /dev/null
+++ b/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  replaceVars,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchgit,
+  cmake,
+  cython,
+  numpy,
+  setuptools,
+  pydantic,
+  sudachipy,
+  sudachidict-core,
+  typing-extensions,
+  pytestCheckHook,
+  onnxruntime,
+  tokenizers,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "pyopenjtalk-plus";
+  version = "0.4.1.post9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tsukumijima";
+    repo = "pyopenjtalk-plus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-o/NC8/XBGegpNaVToFmnQRID1XrsEBAuZjjgLxhniyU=";
+    fetchSubmodules = true;
+  };
+
+  # logic to download these if not present is built in, but won't work in the sandbox, and the files are required for tests
+  tsqyomiModelDir = fetchgit {
+    url = "https://huggingface.co/tsukumijima/tsqyomi-models";
+    rev = "680596dd2ad2bad59ee5db3741e197cfce79f9b4";
+    fetchLFS = true;
+    rootDir = "v4";
+    hash = "sha256-pOUnXml1QlpTthC48DBPb2iziOmAu4/9gb0trGItNTE=";
+  };
+
+  patches = [
+    (replaceVars ./tsqyomi_model_dir.patch {
+      model_dir = finalAttrs.tsqyomiModelDir;
+    })
+  ];
+
+  postPatch = ''
+    grep -q ${finalAttrs.tsqyomiModelDir.rev} pyopenjtalk/tsqyomi/model.py || (echo "wrong model rev in nix package" && exit 1)
+  '';
+
+  build-system = [
+    cmake
+    cython
+    numpy
+    setuptools
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  dependencies = [
+    numpy
+    pydantic
+    sudachipy
+    sudachidict-core
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    onnxruntime
+    tokenizers
+  ];
+
+  preCheck = ''
+    # the built extension modules are only present in $out
+    # so we make sure to resolve pyopenjtalk from $out
+    mv pyopenjtalk _pyopenjtalk
+    # not all files in the dictionary dir are installed into $out
+    # however, the tests still need them, so we specify the original dictionary dir
+    export OPEN_JTALK_DICT_DIR=_pyopenjtalk/dictionary
+  '';
+
+  pythonImportsCheck = [ "pyopenjtalk" ];
+
+  meta = {
+    description = "Python wrapper for OpenJTalk with additional improvements";
+    homepage = "https://github.com/tsukumijima/pyopenjtalk-plus";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jcaesar ];
+  };
+})
diff --git a/pkgs/development/python-modules/pyopenjtalk-plus/tsqyomi_model_dir.patch b/pkgs/development/python-modules/pyopenjtalk-plus/tsqyomi_model_dir.patch
new file mode 100644
index 000000000000..552425d27360
--- /dev/null
+++ b/pkgs/development/python-modules/pyopenjtalk-plus/tsqyomi_model_dir.patch
@@ -0,0 +1,14 @@
+diff --git a/pyopenjtalk/tsqyomi/model.py b/pyopenjtalk/tsqyomi/model.py
+index 5bbdb0a..ffd2853 100644
+--- a/pyopenjtalk/tsqyomi/model.py
++++ b/pyopenjtalk/tsqyomi/model.py
+@@ -636,6 +636,9 @@ def load_model(
+         _is_model_loading = True
+ 
+     try:
++        # next two lines are patched in by nixpkgs:
++        if model_dir is None:
++            model_dir = "@model_dir@";
+         # ローカル配置のモデルも Hub 配布のモデルも同じ ONNX 検証を行う
+         if model_dir is not None:
+             directory = Path(model_dir)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 268e12aa78c0..a1a9540c8dc4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15655,6 +15655,8 @@ self: super: with self; {
 
   pyopenjtalk = callPackage ../development/python-modules/pyopenjtalk { };
 
+  pyopenjtalk-plus = callPackage ../development/python-modules/pyopenjtalk-plus { };
+
   pyopensprinkler = callPackage ../development/python-modules/pyopensprinkler { };
 
   pyopenssl = callPackage ../development/python-modules/pyopenssl { };
