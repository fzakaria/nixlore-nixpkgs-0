From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] open-webui: 0.8.12 -> 0.9.1
Date: Sat, 16 May 2026 13:04:18 +0000
Message-ID: <520908.patch.e6fdc62c7ba6@nixpkgs.nixlore.dev>
In-Reply-To: <520908@nixpkgs.nixlore.dev>
References: <520908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520908/commits/e6fdc62c7ba66106556dfb78590dce0780ea8998
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-webui/open-webui/compare/v0.8.12...v0.9.1

Changelog: https://github.com/open-webui/open-webui/blob/v0.9.1/CHANGELOG.md
(cherry picked from commit ea18c327cb53a99be5c3dded9a8efc8957c1cf27)
---
 pkgs/by-name/op/open-webui/package.nix | 27 +++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index df7c7c319bef..db3ee11e75e2 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -9,13 +9,13 @@
 }:
 let
   pname = "open-webui";
-  version = "0.8.12";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-webui";
     tag = "v${version}";
-    hash = "sha256-ynWv/X4IBKO09+ira+NUwbzw51MK9aEvGkeaHzCngd0=";
+    hash = "sha256-INUxpLGN+Jn2oYggA9kkp1zGY+LPQNXuRop4DaOi9Ps=";
   };
 
   frontend = buildNpmPackage rec {
@@ -32,7 +32,7 @@ let
       url = "https://github.com/pyodide/pyodide/releases/download/${pyodideVersion}/pyodide-${pyodideVersion}.tar.bz2";
     };
 
-    npmDepsHash = "sha256-UeoU7UGQ+0ViEIjK/Ze7KazB/JCyFYljHyTmxuza4v8=";
+    npmDepsHash = "sha256-tn76LGDLRaR87VM0pHgkutsbg4X4Kco04HwgGSS8Uug=";
 
     # See https://github.com/open-webui/open-webui/issues/15880
     npmFlags = [
@@ -69,7 +69,7 @@ let
     '';
   };
 in
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   inherit pname version src;
   pyproject = true;
 
@@ -92,12 +92,14 @@ python3Packages.buildPythonApplication rec {
       aiocache
       aiofiles
       aiohttp
+      aiosqlite
       alembic
       anthropic
       apscheduler
       argon2-cffi
       asgiref
       async-timeout
+      asyncpg
       authlib
       azure-ai-documentintelligence
       azure-identity
@@ -156,7 +158,6 @@ python3Packages.buildPythonApplication rec {
       pandas
       peewee
       peewee-migrate
-      pgvector
       pillow
       psutil
       pyarrow
@@ -188,7 +189,6 @@ python3Packages.buildPythonApplication rec {
       starsessions
       tiktoken
       transformers
-      unstructured
       uvicorn
       validators
       xlrd
@@ -197,14 +197,18 @@ python3Packages.buildPythonApplication rec {
     ++ pyjwt.optional-dependencies.crypto
     ++ starsessions.optional-dependencies.redis;
 
-  optional-dependencies = with python3Packages; rec {
+  optional-dependencies = with python3Packages; {
     postgres = [
       pgvector
       psycopg2-binary
     ];
 
     mariadb = [
-      python3Packages.mariadb
+      mariadb
+    ];
+
+    unstructured = [
+      unstructured
     ];
 
     all = [
@@ -222,8 +226,9 @@ python3Packages.buildPythonApplication rec {
       qdrant-client
       weaviate-client
     ]
-    ++ mariadb
-    ++ postgres
+    ++ finalAttrs.passthru.optional-dependencies.mariadb
+    ++ finalAttrs.passthru.optional-dependencies.postgres
+    ++ finalAttrs.passthru.optional-dependencies.unstructured
     ++ moto.optional-dependencies.s3;
   };
 
@@ -266,4 +271,4 @@ python3Packages.buildPythonApplication rec {
       codgician
     ];
   };
-}
+})
