From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.azure-mgmt-resource-deployments: init at 1.0.0b1
Date: Fri, 08 Aug 2025 13:45:02 +0000
Message-ID: <432016.patch.824e83d32ce0@nixpkgs.nixlore.dev>
In-Reply-To: <432016@nixpkgs.nixlore.dev>
References: <432016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432016/commits/824e83d32ce0cb9df4b72279adb9e2f5c99aa583
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../default.nix                               | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-mgmt-resource-deployments/default.nix

diff --git a/pkgs/development/python-modules/azure-mgmt-resource-deployments/default.nix b/pkgs/development/python-modules/azure-mgmt-resource-deployments/default.nix
new file mode 100644
index 000000000000..801fca8e5a4f
--- /dev/null
+++ b/pkgs/development/python-modules/azure-mgmt-resource-deployments/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  azure-common,
+  azure-mgmt-core,
+  isodate,
+  typing-extensions,
+  azure-cli,
+}:
+
+buildPythonPackage rec {
+  pname = "azure-mgmt-resource-deployments";
+  version = "1.0.0b1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "azure_mgmt_resource_deployments";
+    inherit version;
+    hash = "sha256-c1m0JliCbn5/8T5tuwxJDpX8yV28oiTSuFz3GtdTXx0=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    azure-common
+    azure-mgmt-core
+    isodate
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [
+    "azure.mgmt.resource.deployments"
+    "azure.mgmt.resource.deployments.models"
+  ];
+
+  meta = {
+    description = "Microsoft Azure Resource Deployments Management Client Library for Python";
+    homepage = "https://pypi.org/project/azure-mgmt-resource-deployments/";
+    license = lib.licenses.mit;
+    maintainers = azure-cli.meta.maintainers;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 85b9b1b3553c..44552b56f24d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1530,6 +1530,10 @@ self: super: with self; {
     callPackage ../development/python-modules/azure-mgmt-resource-deploymentscripts
       { };
 
+  azure-mgmt-resource-deployments =
+    callPackage ../development/python-modules/azure-mgmt-resource-deployments
+      { };
+
   azure-mgmt-scheduler = callPackage ../development/python-modules/azure-mgmt-scheduler { };
 
   azure-mgmt-search = callPackage ../development/python-modules/azure-mgmt-search { };
