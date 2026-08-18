From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] python3Packages.webargs: add pkg-resources-backport
Date: Tue, 18 Aug 2026 15:18:16 +0000
Message-ID: <553966.patch.cbec3a50aefa@nixpkgs.nixlore.dev>
In-Reply-To: <553966@nixpkgs.nixlore.dev>
References: <553966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553966/commits/cbec3a50aefaddd2cd86e461896ee66e6b583a4e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/webargs/default.nix        | 49 ++++++++++++-------
 1 file changed, 30 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/webargs/default.nix b/pkgs/development/python-modules/webargs/default.nix
index 46e2101ef2e7..f4e6020d3b7d 100644
--- a/pkgs/development/python-modules/webargs/default.nix
+++ b/pkgs/development/python-modules/webargs/default.nix
@@ -1,20 +1,22 @@
 {
+  lib,
+  aiohttp,
+  bottle,
   buildPythonPackage,
+  django,
+  falcon,
   fetchPypi,
-  lib,
+  flask,
   flit-core,
   marshmallow,
-  pytestCheckHook,
+  packaging,
+  pkg-resources-backport,
+  pyramid,
   pytest-aiohttp,
-  webtest,
-  webtest-aiohttp,
-  flask,
-  django,
-  bottle,
+  pytestCheckHook,
   tornado,
-  pyramid,
-  falcon,
-  aiohttp,
+  webtest-aiohttp,
+  webtest,
 }:
 
 buildPythonPackage rec {
@@ -29,24 +31,33 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
-  dependencies = [ marshmallow ];
+  dependencies = [
+    marshmallow
+    packaging
+    pkg-resources-backport
+  ];
 
   nativeCheckInputs = [
-    pytestCheckHook
+    aiohttp
+    bottle
+    django
+    falcon
+    flask
+    pyramid
     pytest-aiohttp
+    pytestCheckHook
+    tornado
     webtest
     webtest-aiohttp
-    flask
-    django
-    bottle
-    tornado
-    pyramid
-    falcon
-    aiohttp
   ];
 
   pythonImportsCheck = [ "webargs" ];
 
+  disabledTests = [
+    # Tests is outdated
+    "test_it_should_handle_type_error_on_load_json"
+  ];
+
   meta = {
     description = "Declarative parsing and validation of HTTP request objects, with built-in support for popular web frameworks";
     homepage = "https://github.com/marshmallow-code/webargs";
