From: "Ulrik Strid" <ulrik@strid.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pythonPackages.azure-mgmt-resource-deploymentscripts: init at 1.0.0b1
Date: Tue, 02 Sep 2025 12:06:03 +0000
Message-ID: <439522.patch.3a85b2c27b2d@nixpkgs.nixlore.dev>
In-Reply-To: <439522@nixpkgs.nixlore.dev>
References: <439522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439522/commits/3a85b2c27b2d622a76cfb4062470d2f7db5ed9d1
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-mgmt-resource-deploymentscripts/default.nix

diff --git a/pkgs/development/python-modules/azure-mgmt-resource-deploymentscripts/default.nix b/pkgs/development/python-modules/azure-mgmt-resource-deploymentscripts/default.nix
new file mode 100644
index 000000000000..3fbca5fec29b
--- /dev/null
+++ b/pkgs/development/python-modules/azure-mgmt-resource-deploymentscripts/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  azure-mgmt-core,
+  azure-common,
+  isodate,
+  pythonOlder,
+  setuptools,
+  typing-extensions,
+  azure-cli,
+}:
+
+buildPythonPackage rec {
+  pname = "azure-mgmt-resource-deploymentscripts";
+  version = "1.0.0b1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    pname = "azure_mgmt_resource_deploymentscripts";
+    inherit version;
+    hash = "sha256-Vm2FWVPpSbsrNMtD4ecwVKqnkoHHRhO3Rf/duCyAI3U=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    azure-common
+    azure-mgmt-core
+    isodate
+    typing-extensions
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonNamespaces = [
+    "azure.mgmt.resource.deploymentscripts"
+  ];
+
+  pythonImportsCheck = [
+    "azure.mgmt.resource.deploymentscripts"
+  ];
+
+  meta = with lib; {
+    description = "Microsoft Azure SDK for Python";
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/resources/azure-mgmt-resource-deploymentscripts";
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-resource-deploymentscripts_${version}/sdk/resources/azure-mgmt-resource-deploymentscripts/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = azure-cli.meta.maintainers;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index af04878e783f..2feb3ebf7f1c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1532,6 +1532,10 @@ self: super: with self; {
     callPackage ../development/python-modules/azure-mgmt-resource-deployments
       { };
 
+  azure-mgmt-resource-deploymentscripts =
+    callPackage ../development/python-modules/azure-mgmt-resource-deploymentscripts
+      { };
+
   azure-mgmt-scheduler = callPackage ../development/python-modules/azure-mgmt-scheduler { };
 
   azure-mgmt-search = callPackage ../development/python-modules/azure-mgmt-search { };
