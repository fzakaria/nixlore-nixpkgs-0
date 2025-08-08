From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] pyhton3Packages.azure-mgmt-resource-templatespecs: init at 1.0.0b1
Date: Fri, 08 Aug 2025 13:44:59 +0000
Message-ID: <432016.patch.e387cef82693@nixpkgs.nixlore.dev>
In-Reply-To: <432016@nixpkgs.nixlore.dev>
References: <432016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432016/commits/e387cef826933cff6d9cf72e677a2bc35d3e769f
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../default.nix                               | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-mgmt-resource-templatespecs/default.nix

diff --git a/pkgs/development/python-modules/azure-mgmt-resource-templatespecs/default.nix b/pkgs/development/python-modules/azure-mgmt-resource-templatespecs/default.nix
new file mode 100644
index 000000000000..890dc87417d9
--- /dev/null
+++ b/pkgs/development/python-modules/azure-mgmt-resource-templatespecs/default.nix
@@ -0,0 +1,47 @@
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
+  pname = "azure-mgmt-resource-templatespecs";
+  version = "1.0.0b1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "azure_mgmt_resource_templatespecs";
+    inherit version;
+    hash = "sha256-D55zmrQ9sq2HDq5d8bXEv6BQC76hxuWKpeLpw4X6y8U=";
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
+    "azure.mgmt.resource.templatespecs"
+  ];
+
+  meta = {
+    description = "Microsoft Azure Resource Templatespecs Management Client Library for Python";
+    homepage = "https://pypi.org/project/azure-mgmt-resource-templatespecs/";
+    license = lib.licenses.mit;
+    maintainers = azure-cli.meta.maintainers;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7457cb63d539..a9746052eded 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1518,6 +1518,10 @@ self: super: with self; {
 
   azure-mgmt-resource = callPackage ../development/python-modules/azure-mgmt-resource { };
 
+  azure-mgmt-resource-templatespecs =
+    callPackage ../development/python-modules/azure-mgmt-resource-templatespecs
+      { };
+
   azure-mgmt-scheduler = callPackage ../development/python-modules/azure-mgmt-scheduler { };
 
   azure-mgmt-search = callPackage ../development/python-modules/azure-mgmt-search { };
