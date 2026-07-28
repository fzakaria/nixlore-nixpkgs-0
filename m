From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.modelscope-hub: init at 0.1.8
Date: Tue, 28 Jul 2026 05:37:32 +0000
Message-ID: <546556.patch.fc678451e463@nixpkgs.nixlore.dev>
In-Reply-To: <546556@nixpkgs.nixlore.dev>
References: <546556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546556/commits/fc678451e463ed22d57274fbda93790c3aeed452
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/modelscope-hub/default.nix | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/modelscope-hub/default.nix

diff --git a/pkgs/development/python-modules/modelscope-hub/default.nix b/pkgs/development/python-modules/modelscope-hub/default.nix
new file mode 100644
index 000000000000..038efc4081b7
--- /dev/null
+++ b/pkgs/development/python-modules/modelscope-hub/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  tqdm,
+  filelock,
+  urllib3,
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
+    requests
+    tqdm
+    urllib3
+  ];
+
+  disabledTests = [
+    # datetime identity check (is) — always fails upstream
+    "test_datetime_passthrough"
+  ];
+
+  pytestFlags = [
+    # deploy/undeploy use different call signature in this version
+    "--deselect=tests/cli/test_mcp.py::TestMcpDeployExecute::test_deploy"
+    "--deselect=tests/cli/test_mcp.py::TestMcpUndeployExecute::test_undeploy"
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
+    maintainers = with lib.maintainers; [ kyehn ];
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
