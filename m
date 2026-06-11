From: "Gautier DI FOLCO" <foss@difolco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.model2vec: init at 0.8.2
Date: Thu, 11 Jun 2026 19:32:24 +0000
Message-ID: <530834.patch.9c189a90c077@nixpkgs.nixlore.dev>
In-Reply-To: <530834@nixpkgs.nixlore.dev>
References: <530834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530834/commits/9c189a90c077468b019c76a0f7b643e625987b3a
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fast State-of-the-Art Static Embeddings.

Assisted-by: Z.Ai/GLM
---
 .../python-modules/model2vec/default.nix      | 75 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/model2vec/default.nix

diff --git a/pkgs/development/python-modules/model2vec/default.nix b/pkgs/development/python-modules/model2vec/default.nix
new file mode 100644
index 000000000000..2e52f6517da4
--- /dev/null
+++ b/pkgs/development/python-modules/model2vec/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  setuptools-scm,
+  jinja2,
+  joblib,
+  numpy,
+  safetensors,
+  tokenizers,
+  tqdm,
+  torch,
+  transformers,
+  scikit-learn,
+  onnx,
+  skops,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "model2vec";
+  version = "0.8.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "MinishLab";
+    repo = "model2vec";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hDNDvx2kbvJE3eR8UDgWIQYa7ZUWbtuzX76i+kpDJx4=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+
+  dependencies = [
+    jinja2
+    joblib
+    numpy
+    safetensors
+    tokenizers
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "model2vec" ];
+
+  passthru.optional-dependencies = {
+    distill = [
+      torch
+      transformers
+      scikit-learn
+    ];
+    onnx = [
+      onnx
+      torch
+    ];
+    inference = [
+      scikit-learn
+      skops
+    ];
+    quantization = [ scikit-learn ];
+  };
+
+  meta = {
+    description = "Fast State-of-the-Art Static Embeddings";
+    homepage = "https://github.com/MinishLab/model2vec";
+    changelog = "https://github.com/MinishLab/model2vec/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.gdifolco ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 989c926efd82..c122dea17c44 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10459,6 +10459,8 @@ self: super: with self; {
 
   model-signing = callPackage ../development/python-modules/model-signing { };
 
+  model2vec = callPackage ../development/python-modules/model2vec { };
+
   modelcif = callPackage ../development/python-modules/modelcif { };
 
   modelscope = callPackage ../development/python-modules/modelscope { };
