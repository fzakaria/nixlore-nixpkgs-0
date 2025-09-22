From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.bitlist: 1.2.0 -> 2.0.0
Date: Mon, 22 Sep 2025 09:57:04 +0000
Message-ID: <445183.patch.33fde3aa45bb@nixpkgs.nixlore.dev>
In-Reply-To: <445183@nixpkgs.nixlore.dev>
References: <445183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445183/commits/33fde3aa45bb5839adf8fc6fb671de36d73ab652
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bitlist/default.nix        | 23 +++++++------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/bitlist/default.nix b/pkgs/development/python-modules/bitlist/default.nix
index 0744302e4af5..c4c715c4a959 100644
--- a/pkgs/development/python-modules/bitlist/default.nix
+++ b/pkgs/development/python-modules/bitlist/default.nix
@@ -2,38 +2,31 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  setuptools,
-  wheel,
   parts,
-  pytestCheckHook,
   pytest-cov-stub,
-  pythonOlder,
+  pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "bitlist";
-  version = "1.2.0";
+  version = "2.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-+/rBno+OH7yEiN4K9VC6BCEPuOv8nNp0hU+fWegjqPw=";
+    hash = "sha256-mbXSvIUYsnZy/pmZLFXa1bqrwK+JZ2eySuDRCVAs1zk=";
   };
 
-  build-system = [
-    setuptools
-    wheel
-  ];
-
   pythonRelaxDeps = [ "parts" ];
 
+  build-system = [ setuptools ];
+
   dependencies = [ parts ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     pytest-cov-stub
+    pytestCheckHook
   ];
 
   pythonImportsCheck = [ "bitlist" ];
@@ -41,7 +34,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python library for working with little-endian list representation of bit strings";
     homepage = "https://github.com/lapets/bitlist";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
