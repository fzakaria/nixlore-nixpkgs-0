From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.openapi-schema-validator: 0.6.3 -> 0.8.1
Date: Sun, 15 Mar 2026 18:31:39 +0000
Message-ID: <500171.patch.abb607be9214@nixpkgs.nixlore.dev>
In-Reply-To: <500171@nixpkgs.nixlore.dev>
References: <500171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500171/commits/abb607be92140394af5d6dec1071e24787558916
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/p1c2u/openapi-schema-validator/compare/0.6.3...0.8.1

Changelog: https://github.com/python-openapi/openapi-schema-validator/releases/tag/0.8.1
---
 .../openapi-schema-validator/default.nix      | 32 +++++++++++--------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/openapi-schema-validator/default.nix b/pkgs/development/python-modules/openapi-schema-validator/default.nix
index 0b2b95c7a625..af544f92e181 100644
--- a/pkgs/development/python-modules/openapi-schema-validator/default.nix
+++ b/pkgs/development/python-modules/openapi-schema-validator/default.nix
@@ -6,11 +6,17 @@
   # build-system
   poetry-core,
 
-  # propagates
+  # dependencies
   jsonschema,
   jsonschema-specifications,
+  pydantic,
+  pydantic-settings,
+  referencing,
   rfc3339-validator,
 
+  # optional-dependencies
+  regress,
+
   # tests
   pytestCheckHook,
   pytest-cov-stub,
@@ -18,41 +24,41 @@
 
 buildPythonPackage rec {
   pname = "openapi-schema-validator";
-  version = "0.6.3";
+  version = "0.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "p1c2u";
     repo = "openapi-schema-validator";
     tag = version;
-    hash = "sha256-1Y049W4TbqvKZRwnvPVwyLq6CH6NQDrEfJknuMn8dGo=";
+    hash = "sha256-XOtSnlJJGEa6pOQDHTFRF0zqNxJIB2VlZvFv5kxwUIM=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     jsonschema
     jsonschema-specifications
+    pydantic
+    pydantic-settings
+    referencing
     rfc3339-validator
   ];
 
+  optional-dependencies = {
+    ecma-regex = [ regress ];
+  };
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-cov-stub
   ];
 
-  disabledTests = [
-    # https://github.com/python-openapi/openapi-schema-validator/issues/153
-    "test_array_prefixitems_invalid"
-  ];
-
-  pytestFlags = [ "-vvv" ];
-
   pythonImportsCheck = [ "openapi_schema_validator" ];
 
   meta = {
     changelog = "https://github.com/python-openapi/openapi-schema-validator/releases/tag/${src.tag}";
-    description = "Validates OpenAPI schema against the OpenAPI Schema Specification v3.0";
+    description = "Validates OpenAPI schema against the OpenAPI Schema Specification v3.0 and v3.1";
     homepage = "https://github.com/python-openapi/openapi-schema-validator";
     license = lib.licenses.bsd3;
     maintainers = [ ];
