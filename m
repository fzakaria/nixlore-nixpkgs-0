From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.azure-multiapi-storage: 1.4.1 -> 1.5.0
Date: Thu, 14 Aug 2025 10:30:05 +0000
Message-ID: <433625.patch.e856597adcdb@nixpkgs.nixlore.dev>
In-Reply-To: <433625@nixpkgs.nixlore.dev>
References: <433625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433625/commits/e856597adcdb1614f48bad6d84f2d7cae6e0bea0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-multiapi-storage/default.nix    | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/azure-multiapi-storage/default.nix b/pkgs/development/python-modules/azure-multiapi-storage/default.nix
index 57ddf17de1ab..3888fbb0d58e 100644
--- a/pkgs/development/python-modules/azure-multiapi-storage/default.nix
+++ b/pkgs/development/python-modules/azure-multiapi-storage/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "azure-multiapi-storage";
-  version = "1.4.1";
+  version = "1.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "azure_multiapi_storage";
     inherit version;
-    hash = "sha256-INTvVn+1ysQHKRyI0Q4p43Ynyyj2BiBPVMcfaAEDCyg=";
+    hash = "sha256-g/5BOsU3OzvpxMnySPVNoaXLrmwjb8aq3hetC/jsEWY=";
   };
 
   build-system = [ setuptools ];
@@ -36,15 +36,12 @@ buildPythonPackage rec {
     python-dateutil
   ];
 
-  # fix namespace
   pythonNamespaces = [ "azure.multiapi" ];
 
   # no tests included
   doCheck = false;
 
-  pythonImportsCheck = [
-    "azure.multiapi.storage"
-  ];
+  pythonImportsCheck = [ "azure.multiapi.storagev2" ];
 
   meta = {
     description = "Microsoft Azure Storage Client Library for Python with multi API version support";
