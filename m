From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.dotwiz: modernize
Date: Thu, 28 Aug 2025 10:40:07 +0000
Message-ID: <437879.patch.44cc89fd2f23@nixpkgs.nixlore.dev>
In-Reply-To: <437879@nixpkgs.nixlore.dev>
References: <437879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437879/commits/44cc89fd2f23c823d599e5f1d0a50d2f8c03db81
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dotwiz/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/dotwiz/default.nix b/pkgs/development/python-modules/dotwiz/default.nix
index ab11cac578f0..da48a045c9ca 100644
--- a/pkgs/development/python-modules/dotwiz/default.nix
+++ b/pkgs/development/python-modules/dotwiz/default.nix
@@ -5,12 +5,13 @@
   pyheck,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "dotwiz";
   version = "0.4.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -21,21 +22,20 @@ buildPythonPackage rec {
     hash = "sha256-ABmkwpJ40JceNJieW5bhg0gqWNrR6Wxj84nLCjKU11A=";
   };
 
-  propagatedBuildInputs = [ pyheck ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pyheck ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "dotwiz" ];
 
-  disabledTestPaths = [
-    "benchmarks"
-    "integration*"
-  ];
+  disabledTestPaths = [ "benchmarks" ];
 
   meta = with lib; {
     description = "Dict subclass that supports dot access notation";
     homepage = "https://github.com/rnag/dotwiz";
-    changelog = "https://github.com/rnag/dotwiz/blob/v${version}/HISTORY.rst";
+    changelog = "https://github.com/rnag/dotwiz/blob/v${src.tag}/HISTORY.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
