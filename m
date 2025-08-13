From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.sphinxcontrib-fulltoc: 1.2 -> 1.3
Date: Wed, 13 Aug 2025 15:54:20 +0000
Message-ID: <433428.patch.fad6bbe34743@nixpkgs.nixlore.dev>
In-Reply-To: <433428@nixpkgs.nixlore.dev>
References: <433428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433428/commits/fad6bbe3474394aa6b98c48cbddb5be182930079
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sphinx-contrib/fulltoc/releases/tag/1.3
---
 .../sphinxcontrib-fulltoc/default.nix         | 33 ++++++++++---------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix b/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix
index 1d2850bb20b2..b8f93d1ad6f6 100644
--- a/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix
@@ -1,32 +1,32 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
-  sphinx,
+  fetchFromGitHub,
   pbr,
+  sphinx,
 }:
 
 buildPythonPackage rec {
   pname = "sphinxcontrib-fulltoc";
-  version = "1.2.0";
-  format = "setuptools";
-
-  # pkgutil namespaces are broken in nixpkgs (because they can't scan multiple
-  # directories). But python2 is EOL, so not supporting it, should be ok.
-  disabled = pythonOlder "3";
+  version = "1.3";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1nbwflv9szyh37yr075xhck8b4gg2c7g3sa38mfi7wv7qhpxcif8";
+  src = fetchFromGitHub {
+    owner = "sphinx-contrib";
+    repo = "fulltoc";
+    tag = version;
+    hash = "sha256-rpzKiZgsuAqhLDEYURv77SDJny3eqfj0VtJ1tqT29IQ=";
   };
 
-  nativeBuildInputs = [ pbr ];
-  propagatedBuildInputs = [ sphinx ];
+  env.PBR_VERSION = version;
 
-  # There are no unit tests
+  build-system = [ pbr ];
+
+  dependencies = [ sphinx ];
+
+  # Module has no unit tests
   doCheck = false;
-  # Ensure package importing works
+
   pythonImportsCheck = [ "sphinxcontrib.fulltoc" ];
 
   pythonNamespaces = [ "sphinxcontrib" ];
@@ -34,6 +34,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Include a full table of contents in your Sphinx HTML sidebar";
     homepage = "https://sphinxcontrib-fulltoc.readthedocs.org/";
+    changelog = "https://github.com/sphinx-contrib/fulltoc/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = with maintainers; [ jluttine ];
   };
