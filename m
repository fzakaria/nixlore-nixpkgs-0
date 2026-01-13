From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensorflow-model-optimization: init at 0.8.0
Date: Tue, 13 Jan 2026 21:41:53 +0000
Message-ID: <479831.patch.5e3b02f53a32@nixpkgs.nixlore.dev>
In-Reply-To: <479831@nixpkgs.nixlore.dev>
References: <479831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479831/commits/5e3b02f53a329e5b88b8cdc5da5b8bd19547dba3
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tensorflow-model-optimization/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/tensorflow-model-optimization/default.nix

diff --git a/pkgs/development/python-modules/tensorflow-model-optimization/default.nix b/pkgs/development/python-modules/tensorflow-model-optimization/default.nix
new file mode 100644
index 000000000000..28fb5b350fcc
--- /dev/null
+++ b/pkgs/development/python-modules/tensorflow-model-optimization/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # dependencies
+  tensorflow,
+  tf-keras,
+}:
+
+buildPythonPackage rec {
+  pname = "tensorflow-model-optimization";
+  version = "0.8.0";
+  format = "wheel";
+
+  src = fetchPypi {
+    pname = "tensorflow_model_optimization";
+    inherit version format;
+    hash = "sha256-UDA+btbQfBp4ASFfXMhU2tOI6o3jGeRnRso1eJ5O57M=";
+  };
+
+  dependencies = [
+    tensorflow
+    tf-keras
+  ];
+
+  pythonImportsCheck = [ "tensorflow_model_optimization" ];
+
+  meta = with lib; {
+    description = "A toolkit to optimize ML models for deployment for Keras and TensorFlow, including quantization and pruning.";
+    homepage = "https://github.com/tensorflow/model-optimization";
+    changelog = "https://github.com/tensorflow/model-optimization/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bachp ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a2bbbc404c6b..82a4e9a07395 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18710,6 +18710,10 @@ self: super: with self; {
 
   tensorflow-metadata = callPackage ../development/python-modules/tensorflow-metadata { };
 
+  tensorflow-model-optimization =
+    callPackage ../development/python-modules/tensorflow-model-optimization
+      { };
+
   tensorflow-probability = callPackage ../development/python-modules/tensorflow-probability { };
 
   tensorflowWithCuda = self.tensorflow.override { cudaSupport = true; };
