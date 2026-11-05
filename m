From: "Mikael Siidorow" <mikael@siidorow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli: pin azure-mgmt-resource-deployments to 1.0.0b1
Date: Thu, 05 Nov 2026 10:40:27 +0000
Message-ID: <583568.patch.3731d8211488@nixpkgs.nixlore.dev>
In-Reply-To: <583568@nixpkgs.nixlore.dev>
References: <583568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583568/commits/3731d821148847cf9e5db2181988b28f68700c2b
X-GitHub-Login: MikaelSiidorow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

azure-cli 2.91.0 requires azure-mgmt-resource-deployments==1.0.0b1, but
the merged azure-mgmt-resource-all picks up 2.0.0 from the shared package
set. With 2.0.0, `az deployment sub create` and `az deployment sub
validate` fail with:

  InvalidRequestContent: After parsing a value an unexpected character
  was encountered: $. Path 'location'

`az deployment sub what-if` is unaffected.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/az/azure-cli/python-packages.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/python-packages.nix b/pkgs/by-name/az/azure-cli/python-packages.nix
index 5b13d293a9fa..d87f738d2cbf 100644
--- a/pkgs/by-name/az/azure-cli/python-packages.nix
+++ b/pkgs/by-name/az/azure-cli/python-packages.nix
@@ -187,6 +187,18 @@ let
         overrideAzureMgmtPackage super.azure-mgmt-rdbms "10.2.0b17" "tar.gz"
           "sha256-1nnRkyr4Im79B7DDqGz/FOrPAToFaGhE+a7r5bZMuOQ=";
 
+      # InvalidRequestContent: After parsing a value an unexpected character was encountered: $. Path 'location'
+      azure-mgmt-resource-deployments =
+        super.azure-mgmt-resource-deployments.overridePythonAttrs
+          (attrs: rec {
+            version = "1.0.0b1";
+            src = fetchPypi {
+              pname = "azure_mgmt_resource_deployments"; # Different from src.pname in the original package.
+              inherit version;
+              hash = "sha256-c1m0JliCbn5/8T5tuwxJDpX8yV28oiTSuFz3GtdTXx0=";
+            };
+          });
+
       # azure.mgmt.resource will shadow the other azure.mgmt.resource.* packages unless we merge them together
       azure-mgmt-resource-all = py.pkgs.buildPythonPackage {
         pname = "azure-mgmt-resource-all";
