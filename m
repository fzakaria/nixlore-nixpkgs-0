From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.azure-mgmt-resourcegraph: init at 8.0.1
Date: Thu, 08 Oct 2026 13:02:06 +0000
Message-ID: <571719.patch.421fec627b3b@nixpkgs.nixlore.dev>
In-Reply-To: <571719@nixpkgs.nixlore.dev>
References: <571719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571719/commits/421fec627b3b6628fce3295c1c89e82ea06da25f
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../azure-mgmt-resourcegraph/default.nix      | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-mgmt-resourcegraph/default.nix

diff --git a/pkgs/development/python-modules/azure-mgmt-resourcegraph/default.nix b/pkgs/development/python-modules/azure-mgmt-resourcegraph/default.nix
new file mode 100644
index 000000000000..38b5ace92a67
--- /dev/null
+++ b/pkgs/development/python-modules/azure-mgmt-resourcegraph/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  azure-mgmt-core,
+  msrest,
+  setuptools,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "azure-mgmt-resourcegraph";
+  version = "8.0.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "azure_mgmt_resourcegraph";
+    inherit (finalAttrs) version;
+    hash = "sha256-VaIdZtprKKCA2QPsoZLQL8HP0HdeE5sw1EEXykumrR8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    azure-mgmt-core
+    msrest
+    typing-extensions
+  ];
+
+  # Tests are only available in mono repo
+  doCheck = false;
+
+  pythonNamespaces = [ "azure.mgmt" ];
+
+  pythonImportsCheck = [ "azure.mgmt.resourcegraph" ];
+
+  meta = {
+    description = "Microsoft Azure Resource Graph Client Library for Python";
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/resources/azure-mgmt-resourcegraph";
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-resourcegraph_${finalAttrs.version}/sdk/resources/azure-mgmt-resourcegraph/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bryanhonof ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b3e7e30d9ce7..ff53efd28e8d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2032,6 +2032,8 @@ self: super: with self; {
     callPackage ../development/python-modules/azure-mgmt-resource-templatespecs
       { };
 
+  azure-mgmt-resourcegraph = callPackage ../development/python-modules/azure-mgmt-resourcegraph { };
+
   azure-mgmt-scheduler = callPackage ../development/python-modules/azure-mgmt-scheduler { };
 
   azure-mgmt-search = callPackage ../development/python-modules/azure-mgmt-search { };
