From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.optimum-onnx: init at 0.0.2
Date: Thu, 11 Dec 2025 19:42:16 +0000
Message-ID: <469957.patch.4a77c965ddb7@nixpkgs.nixlore.dev>
In-Reply-To: <469957@nixpkgs.nixlore.dev>
References: <469957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469957/commits/4a77c965ddb7057081bf204558376f464c4d36d6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/optimum-onnx/default.nix   | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/optimum-onnx/default.nix

diff --git a/pkgs/development/python-modules/optimum-onnx/default.nix b/pkgs/development/python-modules/optimum-onnx/default.nix
new file mode 100644
index 000000000000..f596ed96e0c2
--- /dev/null
+++ b/pkgs/development/python-modules/optimum-onnx/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  onnx,
+  optimum,
+  transformers,
+
+  # optional-dependencies
+  onnxruntime,
+  # onnxruntime-gpu, unpackaged
+  ruff,
+}:
+
+buildPythonPackage rec {
+  pname = "optimum-onnx";
+  version = "0.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "huggingface";
+    repo = "optimum-onnx";
+    tag = "v${version}";
+    hash = "sha256-wT3yqS64LMuq76Yxs6V6nHfD8vgSfPoJm3hbW7E2zpk=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "transformers"
+  ];
+  dependencies = [
+    onnx
+    optimum
+    transformers
+  ];
+
+  optional-dependencies = {
+    onnxruntime = [
+      onnxruntime
+    ];
+    # onnxruntime-gpu = [ onnxruntime-gpu ];
+    quality = [
+      ruff
+    ];
+  };
+
+  pythonImportsCheck = [ "optimum.onnxruntime" ];
+
+  # Almost all tests need internet access
+  doCheck = false;
+
+  meta = {
+    description = "Export your model to ONNX and run inference with ONNX Runtime";
+    homepage = "https://github.com/huggingface/optimum-onnx";
+    changelog = "https://github.com/huggingface/optimum-onnx/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4518f9bb5f45..ed2e88068c74 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11436,6 +11436,8 @@ self: super: with self; {
 
   optimum = callPackage ../development/python-modules/optimum { };
 
+  optimum-onnx = callPackage ../development/python-modules/optimum-onnx { };
+
   optree = callPackage ../development/python-modules/optree { };
 
   optuna = callPackage ../development/python-modules/optuna { };
