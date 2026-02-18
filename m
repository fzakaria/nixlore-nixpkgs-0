From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.a2a-sdk: 0.3.22 -> 0.3.23
Date: Wed, 18 Feb 2026 09:10:10 +0000
Message-ID: <491685.patch.5075bfe78b3c@nixpkgs.nixlore.dev>
In-Reply-To: <491685@nixpkgs.nixlore.dev>
References: <491685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491685/commits/5075bfe78b3cc728e738c1ace3f226ae5ebcafdd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/a2aproject/a2a-python/blob/v0.3.23/CHANGELOG.md
---
 .../python-modules/a2a-sdk/default.nix        | 28 +++++++++++++++----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/a2a-sdk/default.nix b/pkgs/development/python-modules/a2a-sdk/default.nix
index d352cc2f5bfd..960b7d04ee19 100644
--- a/pkgs/development/python-modules/a2a-sdk/default.nix
+++ b/pkgs/development/python-modules/a2a-sdk/default.nix
@@ -18,6 +18,9 @@
   pydantic,
   pyjwt,
   pytest-asyncio,
+  pytest-cov-stub,
+  pytest-timeout,
+  pytest-xdist,
   pytestCheckHook,
   pythonAtLeast,
   respx,
@@ -30,14 +33,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "a2a-sdk";
-  version = "0.3.22";
+  version = "0.3.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "a2aproject";
     repo = "a2a-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RGD55BGxWSPJXKqDPcTYW3pIzlOVPoOqd3hyTArifqc=";
+    hash = "sha256-F7tu+coSNNrLT36DFaHdoFe7hBG5lA69O5ktnxfJlZI=";
   };
 
   build-system = [
@@ -65,10 +68,22 @@ buildPythonPackage (finalAttrs: {
       sse-starlette
       starlette
     ];
-    mysql = [ sqlalchemy ];
-    postgresql = [ sqlalchemy ];
+    mysql = [
+      sqlalchemy
+    ]
+    ++ sqlalchemy.optional-dependencies.asyncio
+    ++ sqlalchemy.optional-dependencies.postgresql_asyncpg;
+    postgresql = [
+      sqlalchemy
+    ]
+    ++ sqlalchemy.optional-dependencies.asyncio
+    ++ sqlalchemy.optional-dependencies.postgresql_asyncpg;
     signing = [ pyjwt ];
-    sqlite = [ sqlalchemy ];
+    sqlite = [
+      sqlalchemy
+    ]
+    ++ sqlalchemy.optional-dependencies.asyncio
+    ++ sqlalchemy.optional-dependencies.aiosqlite;
     telemetry = [
       opentelemetry-api
       opentelemetry-sdk
@@ -78,6 +93,9 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     aiosqlite
     pytest-asyncio
+    pytest-cov-stub
+    pytest-timeout
+    pytest-xdist
     pytestCheckHook
     respx
     uvicorn
