From: "Bruno Rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jmmpl_evaluator: init at 0.16.0
Date: Tue, 07 Apr 2026 09:12:59 +0000
Message-ID: <507541.patch.c76a5f5df3ea@nixpkgs.nixlore.dev>
In-Reply-To: <507541@nixpkgs.nixlore.dev>
References: <507541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507541/commits/c76a5f5df3ea01d11027f4716175b920cd2a41e6
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jpmml-evaluator-python/default.nix        | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/jpmml-evaluator-python/default.nix

diff --git a/pkgs/development/python-modules/jpmml-evaluator-python/default.nix b/pkgs/development/python-modules/jpmml-evaluator-python/default.nix
new file mode 100644
index 000000000000..8d5a8fb1a6aa
--- /dev/null
+++ b/pkgs/development/python-modules/jpmml-evaluator-python/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  jpype1,
+  pandas,
+  py4j,
+  pyjnius,
+  jre_minimal,
+}:
+
+let
+  jre = jre_minimal.override {
+    modules = [
+      "java.base"
+      "java.desktop"
+      "java.instrument"
+      "java.logging"
+      "java.net.http"
+      "java.sql"
+      "java.xml"
+    ];
+  };
+in
+buildPythonPackage (finalAttrs: {
+  pname = "jpmml-evaluator-python";
+  version = "0.16.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jpmml";
+    repo = "jpmml-evaluator-python";
+    tag = finalAttrs.version;
+    hash = "sha256-6B59C1bdHIwvKfI5/3WfP3tFq226vpeAMU0DlwTHhNQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    jpype1
+    pandas
+    py4j
+    pyjnius
+  ];
+
+  nativeBuildInputs = [ jre ];
+
+  pythonImportsCheck = [ "jpmml_evaluator" ];
+
+  meta = {
+    description = "PMML evaluator library for Python";
+    homepage = "https://github.com/jpmml/jpmml-evaluator-python";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.b-rodrigues ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f8c149f03c9..667f3690f538 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7915,6 +7915,8 @@ self: super: with self; {
 
   jplephem = callPackage ../development/python-modules/jplephem { };
 
+  jpmml-evaluator-python = callPackage ../development/python-modules/jpmml-evaluator-python { };
+
   jproperties = callPackage ../development/python-modules/jproperties { };
 
   jpylyzer = callPackage ../development/python-modules/jpylyzer { };
