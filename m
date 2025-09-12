From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.flake8-import-order: fix license, refactor
Date: Fri, 12 Sep 2025 13:17:37 +0000
Message-ID: <442369.patch.c402e11ffb22@nixpkgs.nixlore.dev>
In-Reply-To: <442369@nixpkgs.nixlore.dev>
References: <442369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442369/commits/c402e11ffb226df670b0878be96edd521ae4d18a
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flake8-import-order/default.nix             | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/flake8-import-order/default.nix b/pkgs/development/python-modules/flake8-import-order/default.nix
index 52216802e8da..021db4025821 100644
--- a/pkgs/development/python-modules/flake8-import-order/default.nix
+++ b/pkgs/development/python-modules/flake8-import-order/default.nix
@@ -6,15 +6,13 @@
   pycodestyle,
   pylama,
   pytestCheckHook,
-  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "flake8-import-order";
   version = "0.19.2";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchPypi {
     inherit version;
@@ -22,7 +20,9 @@ buildPythonPackage rec {
     hash = "sha256-Ezs8VUl2MeQjUHT8mKlQeLuoF4MjefIqMfCtJFW8sLI=";
   };
 
-  propagatedBuildInputs = [ pycodestyle ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pycodestyle ];
 
   nativeCheckInputs = [
     flake8
@@ -33,14 +33,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "flake8_import_order" ];
 
-  meta = with lib; {
+  meta = {
     description = "Flake8 and pylama plugin that checks the ordering of import statements";
     homepage = "https://github.com/PyCQA/flake8-import-order";
     changelog = "https://github.com/PyCQA/flake8-import-order/blob/${version}/CHANGELOG.rst";
-    license = with licenses; [
-      lgpl3
-      mit
-    ];
+    license = lib.licenses.lgpl3Only;
     maintainers = [ ];
   };
 }
