From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.kubernetes-validate: move expression to python-modules
Date: Tue, 23 Dec 2025 17:21:28 +0000
Message-ID: <473624.patch.119b4e02350e@nixpkgs.nixlore.dev>
In-Reply-To: <473624@nixpkgs.nixlore.dev>
References: <473624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473624/commits/119b4e02350e74da076a2f94d576baa33e405f01
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a preparation for moving kubernetes-validate from by-name to
top-level
---
 .../ku/kubernetes-validate/unwrapped.nix      | 54 -------------------
 .../kubernetes-validate/default.nix           | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 55 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
 create mode 100644 pkgs/development/python-modules/kubernetes-validate/default.nix

diff --git a/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix b/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
deleted file mode 100644
index 7b55b7f76acf..000000000000
--- a/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  importlib-resources,
-  jsonschema,
-  packaging,
-  pyyaml,
-  referencing,
-  typing-extensions,
-  pytestCheckHook,
-  versionCheckHook,
-}:
-buildPythonPackage rec {
-  pname = "kubernetes-validate";
-  version = "1.34.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "kubernetes_validate";
-    inherit version;
-    hash = "sha256-uC2kR6QG/EdauD4PZ4tkQixZX8EHcN0nMyDCRMm0AxU=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    importlib-resources
-    jsonschema
-    packaging
-    pyyaml
-    referencing
-    typing-extensions
-  ];
-
-  nativeCheckInputs = [
-    versionCheckHook
-  ];
-  versionCheckProgramArg = "--version";
-
-  pythonImportsCheck = [ "kubernetes_validate" ];
-
-  meta = {
-    description = "Module to validate Kubernetes resource definitions against the declared Kubernetes schemas";
-    homepage = "https://github.com/willthames/kubernetes-validate";
-    changelog = "https://github.com/willthames/kubernetes-validate/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ lykos153 ];
-    mainProgram = "kubernetes-validate";
-  };
-}
diff --git a/pkgs/development/python-modules/kubernetes-validate/default.nix b/pkgs/development/python-modules/kubernetes-validate/default.nix
new file mode 100644
index 000000000000..7b55b7f76acf
--- /dev/null
+++ b/pkgs/development/python-modules/kubernetes-validate/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  importlib-resources,
+  jsonschema,
+  packaging,
+  pyyaml,
+  referencing,
+  typing-extensions,
+  pytestCheckHook,
+  versionCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "kubernetes-validate";
+  version = "1.34.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "kubernetes_validate";
+    inherit version;
+    hash = "sha256-uC2kR6QG/EdauD4PZ4tkQixZX8EHcN0nMyDCRMm0AxU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    importlib-resources
+    jsonschema
+    packaging
+    pyyaml
+    referencing
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+
+  pythonImportsCheck = [ "kubernetes_validate" ];
+
+  meta = {
+    description = "Module to validate Kubernetes resource definitions against the declared Kubernetes schemas";
+    homepage = "https://github.com/willthames/kubernetes-validate";
+    changelog = "https://github.com/willthames/kubernetes-validate/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ lykos153 ];
+    mainProgram = "kubernetes-validate";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eaf0c9d72d73..f5946927010f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8157,7 +8157,7 @@ self: super: with self; {
 
   kubernetes-asyncio = callPackage ../development/python-modules/kubernetes-asyncio { };
 
-  kubernetes-validate = callPackage ../by-name/ku/kubernetes-validate/unwrapped.nix { };
+  kubernetes-validate = callPackage ../development/python-modules/kubernetes-validate { };
 
   kurbopy = callPackage ../development/python-modules/kurbopy { };
 
