From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sse-starlette: 3.0.2 -> 3.0.3
Date: Sun, 09 Nov 2025 03:56:34 +0000
Message-ID: <459958.patch.a3f9f17062f8@nixpkgs.nixlore.dev>
In-Reply-To: <459958@nixpkgs.nixlore.dev>
References: <459958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459958/commits/a3f9f17062f89dbab9af4e42b23211788eacfbb7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sysid/sse-starlette/compare/v3.0.2...v3.0.3

Changelog: https://github.com/sysid/sse-starlette/blob/v3.0.3/CHANGELOG.md
---
 .../python-modules/sse-starlette/default.nix  | 28 +++++++++++--------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/sse-starlette/default.nix b/pkgs/development/python-modules/sse-starlette/default.nix
index 7298d302a41b..97227795ec1c 100644
--- a/pkgs/development/python-modules/sse-starlette/default.nix
+++ b/pkgs/development/python-modules/sse-starlette/default.nix
@@ -1,19 +1,21 @@
 {
   lib,
+  aiosqlite,
   anyio,
   asgi-lifespan,
   async-timeout,
   buildPythonPackage,
+  daphne,
   fastapi,
   fetchFromGitHub,
+  granian,
   httpx,
   portend,
   psutil,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
-  requests,
   setuptools,
+  sqlalchemy,
   starlette,
   tenacity,
   testcontainers,
@@ -22,27 +24,33 @@
 
 buildPythonPackage rec {
   pname = "sse-starlette";
-  version = "3.0.2";
+  version = "3.0.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "sysid";
     repo = "sse-starlette";
     tag = "v${version}";
-    hash = "sha256-9NI6CUcK5AqITKxtCMz9Z1+Ke87u2y2E0LlwsFUDhgw=";
+    hash = "sha256-2QCagK4OIVJJ54uedJFVjcGyRo2j1415iNjDIa67/mo=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     anyio
-    starlette
   ];
 
   optional-dependencies = {
-    examples = [ fastapi ];
+    daphne = [ daphne ];
+    examples = [
+      aiosqlite
+      fastapi
+      sqlalchemy
+      starlette
+      uvicorn
+    ]
+    ++ sqlalchemy.optional-dependencies.asyncio;
+    granian = [ granian ];
     uvicorn = [ uvicorn ];
   };
 
@@ -55,7 +63,6 @@ buildPythonPackage rec {
     psutil
     pytest-asyncio
     pytestCheckHook
-    requests
     tenacity
     testcontainers
     uvicorn
@@ -66,9 +73,6 @@ buildPythonPackage rec {
   disabledTests = [
     # AssertionError
     "test_stop_server_with_many_consumers"
-    "test_stop_server_conditional"
-    # require network access
-    "test_sse_multiple_consumers"
     # require docker
     "test_sse_server_termination"
   ];
