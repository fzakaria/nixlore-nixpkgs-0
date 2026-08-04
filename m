From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.standardwebhooks: 1.0.1 -> 1.1.0
Date: Tue, 04 Aug 2026 12:08:13 +0000
Message-ID: <549123.patch.429ed4411e8c@nixpkgs.nixlore.dev>
In-Reply-To: <549123@nixpkgs.nixlore.dev>
References: <549123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549123/commits/429ed4411e8ca7f47a65919f406a03eda0e4eb29
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/standardwebhooks/default.nix      | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/standardwebhooks/default.nix b/pkgs/development/python-modules/standardwebhooks/default.nix
index d2d248a51d7c..7107b34e853c 100644
--- a/pkgs/development/python-modules/standardwebhooks/default.nix
+++ b/pkgs/development/python-modules/standardwebhooks/default.nix
@@ -4,25 +4,24 @@
   buildPythonPackage,
   deprecated,
   fetchPypi,
+  hatchling,
   httpx,
-  pytestCheckHook,
   python-dateutil,
-  setuptools,
   types-deprecated,
   types-python-dateutil,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "standardwebhooks";
-  version = "1.0.1";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-tVe7LksWraF5pRfsD+bL7FrPl2xWGZIr8pxFf4mkUb0=";
+    hash = "sha256-5ctm4hpjVuu5N1rrV/E0hYMyMBWAjUdafBuqpLcYBoo=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
     attrs
@@ -33,7 +32,8 @@ buildPythonPackage (finalAttrs: {
     types-python-dateutil
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  # Tests are no shipped
+  doCheck = false;
 
   pythonImportsCheck = [ "standardwebhooks" ];
 
