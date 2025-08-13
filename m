From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.azure-mgmt-advisor: refactor
Date: Wed, 13 Aug 2025 17:03:23 +0000
Message-ID: <433438.patch.5f672f1a9999@nixpkgs.nixlore.dev>
In-Reply-To: <433438@nixpkgs.nixlore.dev>
References: <433438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433438/commits/5f672f1a999940cda728dfdfaa33c182c57b5c82
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-mgmt-advisor/default.nix            | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-advisor/default.nix b/pkgs/development/python-modules/azure-mgmt-advisor/default.nix
index 9ea2d0267b64..a7f68b3d1186 100644
--- a/pkgs/development/python-modules/azure-mgmt-advisor/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-advisor/default.nix
@@ -1,35 +1,35 @@
 {
   lib,
+  azure-common,
+  azure-mgmt-core,
   buildPythonPackage,
   fetchPypi,
   msrest,
   msrestazure,
-  azure-common,
-  isPy3k,
-  azure-mgmt-core,
-  azure-mgmt-nspkg,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "azure-mgmt-advisor";
   version = "9.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
-    sha256 = "fc408b37315fe84781b519124f8cb1b8ac10b2f4241e439d0d3e25fd6ca18d7b";
+    hash = "sha256-/ECLNzFf6EeBtRkST4yxuKwQsvQkHkOdDT4l/WyhjXs=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     msrest
     msrestazure
     azure-common
     azure-mgmt-core
-  ]
-  ++ lib.optionals (!isPy3k) [ azure-mgmt-nspkg ];
+  ];
 
-  # has no tests
+  # Module has no tests
   doCheck = false;
 
   meta = with lib; {
