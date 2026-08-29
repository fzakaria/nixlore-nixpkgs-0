From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.azure-mgmt-resource-subscriptions: init at 1.0.0
Date: Sat, 29 Aug 2026 17:04:53 +0000
Message-ID: <557752.patch.fb36d759e875@nixpkgs.nixlore.dev>
In-Reply-To: <557752@nixpkgs.nixlore.dev>
References: <557752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557752/commits/fb36d759e87510596731d9902ac09499b948c4ed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-mgmt-resource-subscriptions/default.nix

diff --git a/pkgs/development/python-modules/azure-mgmt-resource-subscriptions/default.nix b/pkgs/development/python-modules/azure-mgmt-resource-subscriptions/default.nix
new file mode 100644
index 000000000000..2ac00472bd85
--- /dev/null
+++ b/pkgs/development/python-modules/azure-mgmt-resource-subscriptions/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  azure-mgmt-core,
+  azure-common,
+  isodate,
+  setuptools,
+  typing-extensions,
+  azure-cli,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "azure-mgmt-resource-subscriptions";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "azure_mgmt_resource_subscriptions";
+    inherit (finalAttrs) version;
+    hash = "sha256-jBJRxU70+phR/M9KrlMA9Nq9MZNXeDFSuTD9lh9NBOs=";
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
+    "azure.mgmt"
+    "azure.mgmt.resource"
+  ];
+
+  pythonImportsCheck = [
+    "azure.mgmt.resource.subscriptions"
+    "azure.mgmt.resource.subscriptions.models"
+  ];
+
+  meta = {
+    description = "Microsoft Azure SDK for Python";
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/resources/azure-mgmt-resource-subscriptions";
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-resource-subscriptions_${finalAttrs.version}/sdk/resources/azure-mgmt-resource-subscriptions/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = azure-cli.meta.maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7866ac047f7b..219095db991c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2000,6 +2000,10 @@ self: super: with self; {
     callPackage ../development/python-modules/azure-mgmt-resource-deploymentstacks
       { };
 
+  azure-mgmt-resource-subscriptions =
+    callPackage ../development/python-modules/azure-mgmt-resource-subscriptions
+      { };
+
   azure-mgmt-resource-templatespecs =
     callPackage ../development/python-modules/azure-mgmt-resource-templatespecs
       { };
