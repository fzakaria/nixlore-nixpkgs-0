From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/37] python3Packages.azure-mgmt-recoveryservicesbackup-passivestamp: init at 1.0.0b1
Date: Tue, 06 Oct 2026 09:05:06 +0000
Message-ID: <570816.patch.6bc4d36f7113@nixpkgs.nixlore.dev>
In-Reply-To: <570816@nixpkgs.nixlore.dev>
References: <570816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570816/commits/6bc4d36f71135960e8aafbfdd7648c5a9f88f4ea
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../default.nix                               | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-mgmt-recoveryservicesbackup-passivestamp/default.nix

diff --git a/pkgs/development/python-modules/azure-mgmt-recoveryservicesbackup-passivestamp/default.nix b/pkgs/development/python-modules/azure-mgmt-recoveryservicesbackup-passivestamp/default.nix
new file mode 100644
index 000000000000..04eda082c4ba
--- /dev/null
+++ b/pkgs/development/python-modules/azure-mgmt-recoveryservicesbackup-passivestamp/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  azure-mgmt-core,
+  buildPythonPackage,
+  fetchPypi,
+  msrest,
+  setuptools,
+  typing-extensions,
+  azure-cli,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "azure-mgmt-recoveryservicesbackup-passivestamp";
+  version = "1.0.0b1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "azure_mgmt_recoveryservicesbackup_passivestamp";
+    inherit (finalAttrs) version;
+    hash = "sha256-ri2UBG9Z3PdDxxaIRlxf4rvNGpaDoKHWhLVJ/lbBh9U=";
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
+  # Tests require network access
+  doCheck = false;
+
+  pythonImportsCheck = [ "azure.mgmt.recoveryservicesbackup.passivestamp" ];
+
+  meta = {
+    description = "Microsoft Azure Passivestamp Management Client Library for Python";
+    homepage = "https://github.com/Azure/azure-sdk-for-python";
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-recoveryservicesbackup-passivestamp_${finalAttrs.version}/sdk/recoveryservices/azure-mgmt-recoveryservicesbackup-passivestamp/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = azure-cli.meta.maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8517f8a53971..1ae3cadeb625 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1992,6 +1992,10 @@ self: super: with self; {
     callPackage ../development/python-modules/azure-mgmt-recoveryservicesbackup
       { };
 
+  azure-mgmt-recoveryservicesbackup-passivestamp =
+    callPackage ../development/python-modules/azure-mgmt-recoveryservicesbackup-passivestamp
+      { };
+
   azure-mgmt-redhatopenshift =
     callPackage ../development/python-modules/azure-mgmt-redhatopenshift
       { };
