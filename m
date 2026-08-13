From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.azure-mgmt-mysqlflexibleservers: modernize
Date: Thu, 13 Aug 2026 06:32:27 +0000
Message-ID: <552140.patch.2eead2d3dc61@nixpkgs.nixlore.dev>
In-Reply-To: <552140@nixpkgs.nixlore.dev>
References: <552140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552140/commits/2eead2d3dc614cc0a5fbd85bafbb45d328f9c130
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-mgmt-mysqlflexibleservers/default.nix  | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-mysqlflexibleservers/default.nix b/pkgs/development/python-modules/azure-mgmt-mysqlflexibleservers/default.nix
index b2524c5286b3..0cb952c414b9 100644
--- a/pkgs/development/python-modules/azure-mgmt-mysqlflexibleservers/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-mysqlflexibleservers/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
-  wheel,
   azure-common,
   azure-mgmt-core,
   isodate,
@@ -11,21 +10,18 @@
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "azure-mgmt-mysqlflexibleservers";
   version = "1.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_mysqlflexibleservers";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-0HemVoiKXFl39HmiRKZKxKHTUQAumaft2vakmoIZLlY=";
   };
 
-  build-system = [
-    setuptools
-    wheel
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
     azure-common
@@ -35,9 +31,7 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  pythonImportsCheck = [
-    "azure.mgmt.mysqlflexibleservers"
-  ];
+  pythonImportsCheck = [ "azure.mgmt.mysqlflexibleservers" ];
 
   meta = {
     description = "Microsoft Azure Mysqlflexibleservers Management Client Library for Python";
@@ -45,4 +39,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
