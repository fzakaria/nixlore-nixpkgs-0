From: "Gautier DI FOLCO" <foss@difolco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.bm25s: init at 0.3.9
Date: Thu, 11 Jun 2026 19:32:25 +0000
Message-ID: <530834.patch.4c90fb4fd16f@nixpkgs.nixlore.dev>
In-Reply-To: <530834@nixpkgs.nixlore.dev>
References: <530834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530834/commits/4c90fb4fd16f7f1ffdce4cd8e98854bcc894258d
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ultrafast implementation of BM25 in pure Python, powered by Numpy.

Assisted-by: Z.Ai/GLM
---
 .../python-modules/bm25s/default.nix          | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/bm25s/default.nix

diff --git a/pkgs/development/python-modules/bm25s/default.nix b/pkgs/development/python-modules/bm25s/default.nix
new file mode 100644
index 000000000000..3c49dafd62fc
--- /dev/null
+++ b/pkgs/development/python-modules/bm25s/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  numpy,
+  orjson,
+  tqdm,
+  pystemmer,
+  huggingface-hub,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bm25s";
+  version = "0.3.9";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "xhluca";
+    repo = "bm25s";
+    tag = finalAttrs.version;
+    hash = "sha256-/aIQCJnOInjaxRTbAJgYMs20zEayWLz+uBKGhqX5ULM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  env.BM25S_VERSION = finalAttrs.version;
+
+  dependencies = [
+    numpy
+  ];
+
+  pythonImportsCheck = [ "bm25s" ];
+
+  passthru.optional-dependencies = {
+    core = [
+      orjson
+      tqdm
+    ];
+    stem = [ pystemmer ];
+    hf = [ huggingface-hub ];
+  };
+
+  meta = {
+    description = "Ultrafast implementation of BM25 in pure Python, powered by Numpy";
+    homepage = "https://github.com/xhluca/bm25s";
+    changelog = "https://github.com/xhluca/bm25s/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.gdifolco ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c122dea17c44..94beef98c37b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2292,6 +2292,8 @@ self: super: with self; {
 
   blurhash-python = callPackage ../development/python-modules/blurhash-python { };
 
+  bm25s = callPackage ../development/python-modules/bm25s { };
+
   bme280spi = callPackage ../development/python-modules/bme280spi { };
 
   bme680 = callPackage ../development/python-modules/bme680 { };
