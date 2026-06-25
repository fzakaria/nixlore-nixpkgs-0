From: "LodWKobku" <lodwkobku@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] python3Packages.bm25s: init at 0.3.9
Date: Thu, 25 Jun 2026 11:24:34 +0000
Message-ID: <535249.patch.0246fcf8f059@nixpkgs.nixlore.dev>
In-Reply-To: <535249@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249/commits/0246fcf8f059343334a60f33a366b53b94fd4914
X-GitHub-Login: LodWKobku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bm25s/default.nix          | 115 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 117 insertions(+)
 create mode 100644 pkgs/development/python-modules/bm25s/default.nix

diff --git a/pkgs/development/python-modules/bm25s/default.nix b/pkgs/development/python-modules/bm25s/default.nix
new file mode 100644
index 000000000000..85c36f4c2ed1
--- /dev/null
+++ b/pkgs/development/python-modules/bm25s/default.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  # Build system
+  setuptools,
+  # Dependencies
+  numpy,
+  # Optional dependencies
+  orjson,
+  tqdm,
+  pystemmer,
+  numba,
+  huggingface-hub,
+  black,
+  jax,
+  scipy,
+  pytrec-eval,
+  mcp,
+  rich,
+  # Tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bm25s";
+  version = "0.3.9";
+  pyproject = true;
+
+  # Set the version of the package in main.py
+  env.BM25S_VERSION = finalAttrs.version;
+
+  src = fetchFromGitHub {
+    owner = "xhluca";
+    repo = "bm25s";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-/aIQCJnOInjaxRTbAJgYMs20zEayWLz+uBKGhqX5ULM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+  ];
+
+  optional-dependencies = {
+    core = [
+      orjson
+      tqdm
+      pystemmer
+      numba
+    ];
+    stem = [
+      pystemmer
+    ];
+    hf = [
+      huggingface-hub
+    ];
+    dev = [
+      black
+    ];
+    selection = [
+      jax
+    ];
+    indexing = [
+      scipy
+    ];
+    evaluation = [
+      pytrec-eval
+    ];
+    mcp = [
+      mcp
+    ];
+    cli = [
+      rich
+    ];
+    full = [
+      orjson
+      tqdm
+      pystemmer
+      numba
+      huggingface-hub
+      black
+      jax
+      scipy
+      pytrec-eval
+      mcp
+      rich
+    ];
+  };
+
+  # Tests
+  pythonImportsCheck = [ "bm25s" ];
+  # Package tests require all optional dependencies
+  nativeCheckInputs = [ pytestCheckHook ] ++ finalAttrs.passthru.optional-dependencies.full;
+  enabledTestPaths = [
+    "tests"
+  ];
+  disabledTestPaths = [
+    # Tests under tests/comparison and tests/comparison_full require additional data
+    "tests/comparison"
+    "tests/comparison_full"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "An ultra-fast implementation of BM25 based on sparse matrices";
+    homepage = "https://github.com/xhluca/bm25s/";
+    changelog = "https://github.com/xhluca/bm25s/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ LodWKobku ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71bd78fd3bf8..80263ceaccea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2601,6 +2601,8 @@ self: super: with self; {
 
   blurhash-python = callPackage ../development/python-modules/blurhash-python { };
 
+  bm25s = callPackage ../development/python-modules/bm25s { };
+
   bme280spi = callPackage ../development/python-modules/bme280spi { };
 
   bme680 = callPackage ../development/python-modules/bme680 { };
