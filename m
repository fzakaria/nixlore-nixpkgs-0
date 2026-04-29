From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.fastapi: 0.135.3 -> 0.136.1
Date: Wed, 29 Apr 2026 04:45:42 +0000
Message-ID: <514641.patch.89374c78b1fa@nixpkgs.nixlore.dev>
In-Reply-To: <514641@nixpkgs.nixlore.dev>
References: <514641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514641/commits/89374c78b1fa3fbae554247c544814d965775eeb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tiangolo/fastapi/compare/0.135.3...0.136.1

Changelog: https://github.com/fastapi/fastapi/releases/tag/0.136.1
---
 .../python-modules/fastapi/default.nix        | 46 ++++++++-----------
 1 file changed, 20 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index 9d5aea8559e5..dae8fa0f387b 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -11,6 +11,7 @@
   starlette,
   pydantic,
   typing-extensions,
+  typing-inspection,
 
   # tests
   anyio,
@@ -18,15 +19,11 @@
   dirty-equals,
   flask,
   inline-snapshot,
-  passlib,
   pwdlib,
   pyjwt,
-  pytest-asyncio,
   pytest-xdist,
   pytest-timeout,
   pytestCheckHook,
-  sqlalchemy,
-  trio,
 
   # optional-dependencies
   fastapi-cli,
@@ -35,8 +32,6 @@
   itsdangerous,
   python-multipart,
   pyyaml,
-  ujson,
-  orjson,
   email-validator,
   uvicorn,
   pydantic-settings,
@@ -45,28 +40,24 @@
 
 buildPythonPackage rec {
   pname = "fastapi";
-  version = "0.135.3";
+  version = "0.136.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tiangolo";
     repo = "fastapi";
     tag = version;
-    hash = "sha256-sE5d+MgmP9L+MUosRBsR+KSJkcC9i2EOOtKHq0sXjRM=";
+    hash = "sha256-0NMMCwmV9teA0QfwdKoXKLN9Oj7EZ53Z7EluQ+8/FbE=";
   };
 
   build-system = [ pdm-backend ];
 
-  pythonRelaxDeps = [
-    "anyio"
-    "starlette"
-  ];
-
   dependencies = [
     annotated-doc
     starlette
     pydantic
     typing-extensions
+    typing-inspection
   ];
 
   optional-dependencies = {
@@ -77,12 +68,8 @@ buildPythonPackage rec {
       python-multipart
       itsdangerous
       pyyaml
-      ujson
-      orjson
       email-validator
       uvicorn
-    ]
-    ++ lib.optionals (lib.versionAtLeast pydantic.version "2") [
       pydantic-settings
       pydantic-extra-types
     ]
@@ -90,34 +77,45 @@ buildPythonPackage rec {
     ++ uvicorn.optional-dependencies.standard;
     standard = [
       fastapi-cli
+      # FIXME package fastar
       httpx
       jinja2
       python-multipart
       email-validator
       uvicorn
+      pydantic-settings
+      pydantic-extra-types
     ]
     ++ fastapi-cli.optional-dependencies.standard
     ++ uvicorn.optional-dependencies.standard;
+    standard-no-fastapi-cloud-cli = [
+      fastapi-cli
+      httpx
+      jinja2
+      python-multipart
+      email-validator
+      uvicorn
+      pydantic-settings
+      pydantic-extra-types
+    ]
+    ++ fastapi-cli.optional-dependencies.standard-no-fastapi-cloud-cli
+    ++ uvicorn.optional-dependencies.standard;
   };
 
   nativeCheckInputs = [
+    a2wsgi
     anyio
     a2wsgi
     dirty-equals
     flask
     inline-snapshot
-    passlib
     pwdlib
     pyjwt
     pytestCheckHook
-    pytest-asyncio
     pytest-xdist
     pytest-timeout
-    trio
-    sqlalchemy
   ]
   ++ anyio.optional-dependencies.trio
-  ++ passlib.optional-dependencies.bcrypt
   ++ optional-dependencies.all;
 
   pytestFlags = [
@@ -130,16 +128,12 @@ buildPythonPackage rec {
   disabledTests = [
     # Coverage test
     "test_fastapi_cli"
-    # Likely pydantic compat issue
-    "test_exception_handler_body_access"
   ];
 
   disabledTestPaths = [
     # Don't test docs and examples
     "docs_src"
     "tests/test_tutorial/test_sql_databases"
-    "tests/test_tutorial/test_static_files"
-    "tests/test_tutorial/test_custom_docs_ui"
     # Infinite recursion with strawberry-graphql
     "tests/test_tutorial/test_graphql/test_tutorial001.py"
   ];
