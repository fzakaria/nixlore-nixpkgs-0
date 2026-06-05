From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.azure-keyvault: migrate to pyproject
Date: Fri, 05 Jun 2026 04:51:52 +0000
Message-ID: <528222.patch.6f24cc4a12b0@nixpkgs.nixlore.dev>
In-Reply-To: <528222@nixpkgs.nixlore.dev>
References: <528222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528222/commits/6f24cc4a12b005f586cd2fd7019bac1acd7e069d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-keyvault/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-keyvault/default.nix b/pkgs/development/python-modules/azure-keyvault/default.nix
index 1785c7193ebb..3c818e609bce 100644
--- a/pkgs/development/python-modules/azure-keyvault/default.nix
+++ b/pkgs/development/python-modules/azure-keyvault/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   azure-keyvault-certificates,
   azure-keyvault-keys,
   azure-keyvault-secrets,
@@ -10,7 +11,7 @@
 buildPythonPackage rec {
   pname = "azure-keyvault";
   version = "4.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -18,7 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-cxrdEIo+KatP1QGjxHclbChsNNCZazg/tqOUVGKTN2E=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     azure-keyvault-certificates
     azure-keyvault-keys
     azure-keyvault-secrets
