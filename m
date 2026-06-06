From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] python3Packages.azure-mgmt-domainregistration: init at 1.0.0b1
Date: Sat, 06 Jun 2026 11:22:25 +0000
Message-ID: <528758.patch.be59fc82760a@nixpkgs.nixlore.dev>
In-Reply-To: <528758@nixpkgs.nixlore.dev>
References: <528758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528758/commits/be59fc82760a4bbc5a56144010372eb1dda5173a
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../azure-mgmt-domainregistration/default.nix | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-mgmt-domainregistration/default.nix

diff --git a/pkgs/development/python-modules/azure-mgmt-domainregistration/default.nix b/pkgs/development/python-modules/azure-mgmt-domainregistration/default.nix
new file mode 100644
index 000000000000..605ad5a8e97e
--- /dev/null
+++ b/pkgs/development/python-modules/azure-mgmt-domainregistration/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  azure-mgmt-core,
+  isodate,
+  typing-extensions,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "azure-mgmt-domainregistration";
+  version = "1.0.0b1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "azure_mgmt_domainregistration";
+    inherit (finalAttrs) version;
+    hash = "sha256-9ayRrmCqmTY8yMLtrj/IIUb5xONb9SQoz8wvN29Wvy0=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    azure-mgmt-core
+    isodate
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [
+    "azure.mgmt.domainregistration"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "This package will be released in the near future. Stay tuned";
+    homepage = "https://pypi.org/project/azure-mgmt-domainregistration";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 135ff46d3ec3..5731cb8982bc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1551,6 +1551,10 @@ self: super: with self; {
 
   azure-mgmt-dns = callPackage ../development/python-modules/azure-mgmt-dns { };
 
+  azure-mgmt-domainregistration =
+    callPackage ../development/python-modules/azure-mgmt-domainregistration
+      { };
+
   azure-mgmt-eventgrid = callPackage ../development/python-modules/azure-mgmt-eventgrid { };
 
   azure-mgmt-eventhub = callPackage ../development/python-modules/azure-mgmt-eventhub { };
