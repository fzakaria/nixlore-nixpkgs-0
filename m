From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python3Packages.svglib: 1.6.0 -> 2.2.0
Date: Wed, 07 Oct 2026 18:13:22 +0000
Message-ID: <571450.patch.438cf428064b@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/438cf428064b99daf2853487008687750857a95b
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/svglib/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/svglib/default.nix b/pkgs/development/python-modules/svglib/default.nix
index 60fef331ec3b..0c48b426b9d2 100644
--- a/pkgs/development/python-modules/svglib/default.nix
+++ b/pkgs/development/python-modules/svglib/default.nix
@@ -1,8 +1,9 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
   cssselect2,
+  fetchPypi,
+  hatchling,
   lxml,
   pillow,
   pytestCheckHook,
@@ -12,14 +13,16 @@
 
 buildPythonPackage rec {
   pname = "svglib";
-  version = "1.6.0";
-  format = "setuptools";
+  version = "2.2.0";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-TDiidKdE7w0Wd/VdXWL8D7eYgZ+BPlKHKnluYVdBcz0=";
+    hash = "sha256-veXF+bDgkfHiELiq/doHpJvY6/IcDpDWc4OmZcg1l6w=";
   };
 
+  build-system = [ hatchling ];
+
   propagatedBuildInputs = [
     cssselect2
     lxml
@@ -42,10 +45,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Pure-Python library for reading and converting SVG";
-    mainProgram = "svg2pdf";
     homepage = "https://github.com/deeplook/svglib";
     changelog = "https://github.com/deeplook/svglib/blob/v${version}/CHANGELOG.rst";
     license = lib.licenses.lgpl3Only;
     maintainers = [ ];
+    mainProgram = "svg2pdf";
   };
 }
