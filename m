From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.modelscope-hub: init at 0.1.8
Date: Wed, 29 Jul 2026 13:39:15 +0000
Message-ID: <547090.patch.c184fa73f943@nixpkgs.nixlore.dev>
In-Reply-To: <547090@nixpkgs.nixlore.dev>
References: <547090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547090/commits/c184fa73f94338393d19bae4b554aa77c61bb57a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/modelscope-hub/default.nix | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/modelscope-hub/default.nix

diff --git a/pkgs/development/python-modules/modelscope-hub/default.nix b/pkgs/development/python-modules/modelscope-hub/default.nix
new file mode 100644
index 000000000000..2ca9a4a50463
--- /dev/null
+++ b/pkgs/development/python-modules/modelscope-hub/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  tqdm,
+  filelock,
+  writableTmpDirAsHomeHook,
+  pytestCheckHook,
+  pytest-mock,
+  responses,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "modelscope-hub";
+  version = "0.1.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "modelscope";
+    repo = "modelscope_hub";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SYMgQGKBV+VzncDtQSCekDRfnLMUenbNbE2qGtAOO8w=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    filelock
+    tqdm
+  ];
+
+  disabledTestPaths = [
+    # Fail with `AssertionError`s, see:
+    # https://github.com/modelscope/modelscope_hub/issues/46
+    "tests/cli/test_mcp.py::TestMcpDeployExecute::test_deploy"
+    "tests/test_utils.py::TestParseTimestamp::test_datetime_passthrough"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+    responses
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "modelscope_hub" ];
+
+  meta = {
+    description = "Python client for the ModelScope Hub";
+    homepage = "https://github.com/modelscope/modelscope_hub";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 89cded2a4bcb..44d3486cae7f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10741,6 +10741,8 @@ self: super: with self; {
 
   modelscope = callPackage ../development/python-modules/modelscope { };
 
+  modelscope-hub = callPackage ../development/python-modules/modelscope-hub { };
+
   modelsearch = callPackage ../development/python-modules/modelsearch { };
 
   modern-colorthief = callPackage ../development/python-modules/modern-colorthief { };
