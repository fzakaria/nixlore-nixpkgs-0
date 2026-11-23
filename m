From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-databricks: 2.0.0 -> 3.0.0
Date: Mon, 23 Nov 2026 08:22:01 +0000
Message-ID: <592016.patch.5161648b459c@nixpkgs.nixlore.dev>
In-Reply-To: <592016@nixpkgs.nixlore.dev>
References: <592016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592016/commits/5161648b459cf52810096d12700a153c4089795c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-databricks_3.0.0/sdk/databricks/azure-mgmt-databricks/CHANGELOG.md
---
 .../azure-mgmt-databricks/default.nix              | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-databricks/default.nix b/pkgs/development/python-modules/azure-mgmt-databricks/default.nix
index f3a5e224210f..4bee7003deea 100644
--- a/pkgs/development/python-modules/azure-mgmt-databricks/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-databricks/default.nix
@@ -8,15 +8,15 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "azure-mgmt-databricks";
-  version = "2.0.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    extension = "zip";
-    hash = "sha256-cNETYtwtF/X7HbDP5lwa9VuPE28aDbmltR56z3YM9bk=";
+    pname = "azure_mgmt_databricks";
+    inherit (finalAttrs) version;
+    hash = "sha256-/eeIbyV4EU8/W5S9P33VOPLK8J9xSUzKMjU0qJNbOf8=";
   };
 
   build-system = [ setuptools ];
@@ -33,8 +33,8 @@ buildPythonPackage rec {
   meta = {
     description = "Microsoft Azure Data Bricks Management Client Library";
     homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/databricks/azure-mgmt-databricks";
-    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-databricks_${version}/sdk/databricks/azure-mgmt-databricks/CHANGELOG.md";
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-databricks_${finalAttrs.version}/sdk/databricks/azure-mgmt-databricks/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
