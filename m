From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: 0.8.12 -> 0.9.1
Date: Tue, 21 Apr 2026 14:20:42 +0000
Message-ID: <512099.patch.ea18c327cb53@nixpkgs.nixlore.dev>
In-Reply-To: <512099@nixpkgs.nixlore.dev>
References: <512099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512099/commits/ea18c327cb53a99be5c3dded9a8efc8957c1cf27
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-webui/open-webui/compare/v0.8.12...v0.9.1

Changelog: https://github.com/open-webui/open-webui/blob/v0.9.1/CHANGELOG.md
---
 pkgs/by-name/op/open-webui/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index a991041d96ed..3ceff3b61d16 100644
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
@@ -92,12 +92,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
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
@@ -155,7 +157,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       pandas
       peewee
       peewee-migrate
-      pgvector
       pillow
       psutil
       pyarrow
@@ -187,7 +188,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       starsessions
       tiktoken
       transformers
-      unstructured
       uvicorn
       validators
       xlrd
@@ -206,6 +206,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
       mariadb
     ];
 
+    unstructured = [
+      unstructured
+    ];
+
     all = [
       azure-search-documents
       colbert-ai
@@ -223,6 +227,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ]
     ++ finalAttrs.passthru.optional-dependencies.mariadb
     ++ finalAttrs.passthru.optional-dependencies.postgres
+    ++ finalAttrs.passthru.optional-dependencies.unstructured
     ++ moto.optional-dependencies.s3;
   };
 
