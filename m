From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] python3Packages.azure-mgmt-hybridcompute: init at 9.1.0b2
Date: Wed, 17 Sep 2025 16:20:46 +0000
Message-ID: <443796.patch.9595f50ed700@nixpkgs.nixlore.dev>
In-Reply-To: <443796@nixpkgs.nixlore.dev>
References: <443796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443796/commits/9595f50ed7005ad80fa83c8fb332f4868e139659
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-mgmt-hybridcompute/default.nix      | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-mgmt-hybridcompute/default.nix

diff --git a/pkgs/development/python-modules/azure-mgmt-hybridcompute/default.nix b/pkgs/development/python-modules/azure-mgmt-hybridcompute/default.nix
new file mode 100644
index 000000000000..6f8ffe084884
--- /dev/null
+++ b/pkgs/development/python-modules/azure-mgmt-hybridcompute/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  azure-common,
+  azure-mgmt-core,
+  buildPythonPackage,
+  fetchPypi,
+  isodate,
+  pythonOlder,
+  setuptools,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "azure-mgmt-hybridcompute";
+  version = "9.1.0b2";
+  format = "wheel";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    pname = "azure_mgmt_hybridcompute";
+    inherit version;
+    format = "wheel";
+    python = "py3";
+    dist = "py3";
+    hash = "sha256-bKv4A6PjN6fMpyso0JqewADcKGOK1wXlULtkZpzrilY=";
+  };
+
+  propagatedBuildInputs = [
+    azure-common
+    azure-mgmt-core
+    isodate
+    typing-extensions
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "azure.mgmt.hybridcompute" ];
+
+  meta = with lib; {
+    description = "Microsoft Azure Hybrid Compute Management Client Library for Python";
+    homepage = "https://github.com/Azure/azure-sdk-for-python";
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/main/sdk/hybridcompute/azure-mgmt-hybridcompute/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ techknowlogick ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 279564c32d32..5be7d73cf7bd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1449,6 +1449,8 @@ self: super: with self; {
 
   azure-mgmt-hdinsight = callPackage ../development/python-modules/azure-mgmt-hdinsight { };
 
+  azure-mgmt-hybridcompute = callPackage ../development/python-modules/azure-mgmt-hybridcompute { };
+
   azure-mgmt-imagebuilder = callPackage ../development/python-modules/azure-mgmt-imagebuilder { };
 
   azure-mgmt-iotcentral = callPackage ../development/python-modules/azure-mgmt-iotcentral { };
