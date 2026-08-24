From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] azurefox: init at 1.5.0
Date: Mon, 24 Aug 2026 09:34:28 +0000
Message-ID: <556004.patch.2384b261c38b@nixpkgs.nixlore.dev>
In-Reply-To: <556004@nixpkgs.nixlore.dev>
References: <556004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556004/commits/2384b261c38b6f1ae6a394a85625345485d8d693
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Azure situational awareness and management-plane reconnaissance tool

https://github.com/TacoRocket/AzureFox
---
 pkgs/by-name/az/azurefox/package.nix | 70 ++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/az/azurefox/package.nix

diff --git a/pkgs/by-name/az/azurefox/package.nix b/pkgs/by-name/az/azurefox/package.nix
new file mode 100644
index 000000000000..4c46a8f7310b
--- /dev/null
+++ b/pkgs/by-name/az/azurefox/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "azurefox";
+  version = "1.5.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "TacoRocket";
+    repo = "AzureFox";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Uyw5+tD/+jucgKKihBeVP0AJY7hUf0Sk2776rbTTrRE=";
+  };
+
+  pythonRelaxDeps = true;
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    azure-identity
+    azure-keyvault-secrets
+    azure-mgmt-apimanagement
+    azure-mgmt-authorization
+    azure-mgmt-automation
+    azure-mgmt-compute
+    azure-mgmt-containerregistry
+    azure-mgmt-containerservice
+    azure-mgmt-keyvault
+    azure-mgmt-mysqlflexibleservers
+    azure-mgmt-network
+    azure-mgmt-postgresqlflexibleservers
+    azure-mgmt-resource
+    azure-mgmt-resource-deployments
+    azure-mgmt-resource-subscriptions
+    azure-mgmt-sql
+    azure-mgmt-storage
+    azure-mgmt-web
+    certifi
+    pydantic
+    pyyaml
+    rich
+    six
+    typer
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "azurefox" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Azure situational awareness and management-plane reconnaissance tool";
+    homepage = "https://github.com/TacoRocket/AzureFox";
+    changelog = "https://github.com/TacoRocket/AzureFox/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "azurefox";
+  };
+})
