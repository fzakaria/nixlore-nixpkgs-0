From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.drf-spectacular: clean up
Date: Fri, 21 Aug 2026 15:34:07 +0000
Message-ID: <555105.patch.d9d7af33810d@nixpkgs.nixlore.dev>
In-Reply-To: <555105@nixpkgs.nixlore.dev>
References: <555105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555105/commits/d9d7af33810dc3a784b942be44ba6a49ebda60ab
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../drf-spectacular/default.nix               | 20 ++++++-------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/drf-spectacular/default.nix b/pkgs/development/python-modules/drf-spectacular/default.nix
index b82bbaaaefdc..965013938ae3 100644
--- a/pkgs/development/python-modules/drf-spectacular/default.nix
+++ b/pkgs/development/python-modules/drf-spectacular/default.nix
@@ -18,7 +18,6 @@
   drf-nested-routers,
   drf-spectacular-sidecar,
   fetchFromGitHub,
-  fetchpatch,
   inflection,
   jsonschema,
   psycopg2,
@@ -52,6 +51,8 @@ buildPythonPackage rec {
     uritemplate
   ];
 
+  optional-dependencies.sidecar = [ drf-spectacular-sidecar ];
+
   nativeCheckInputs = [
     dj-rest-auth
     django-allauth
@@ -73,26 +74,17 @@ buildPythonPackage rec {
   ]
   ++ django-allauth.optional-dependencies.socialaccount;
 
-  disabledTests = [
-    # Test requires django with gdal
-    "test_rest_framework_gis"
-    # Outdated test artifact
-    "test_callbacks"
-    # django-rest-knox is not packaged
-    "test_knox_auth_token"
-    # slightly different error messages which get asserted
-    "test_model_choice_display_method_on_readonly"
-  ];
-
   disabledTestPaths = [
+    # django-rest-knox is not packaged
+    "tests/contrib/test_knox_auth_token.py"
     # Outdated test artifact
     "tests/contrib/test_pydantic.py"
+    # Test requires django with gdal
+    "tests/contrib/test_rest_framework_gis.py"
   ];
 
   pythonImportsCheck = [ "drf_spectacular" ];
 
-  optional-dependencies.sidecar = [ drf-spectacular-sidecar ];
-
   meta = {
     description = "Sane and flexible OpenAPI 3 schema generation for Django REST framework";
     homepage = "https://github.com/tfranzel/drf-spectacular";
