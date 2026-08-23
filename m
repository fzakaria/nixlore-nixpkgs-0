From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3Packages.sse-starlette: 3.2.0 -> 3.4.5
Date: Sun, 23 Aug 2026 23:51:51 +0000
Message-ID: <555900.patch.b56a00969970@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/b56a0096997086ddb3f4114acf35bca21abdc2eb
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sysid/sse-starlette/compare/v3.2.0...v3.4.5

Changelog: https://github.com/sysid/sse-starlette/blob/v3.4.5/CHANGELOG.md
---
 .../python-modules/sse-starlette/default.nix       | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sse-starlette/default.nix b/pkgs/development/python-modules/sse-starlette/default.nix
index 745ec3a2ce79..4491375e6c19 100644
--- a/pkgs/development/python-modules/sse-starlette/default.nix
+++ b/pkgs/development/python-modules/sse-starlette/default.nix
@@ -12,6 +12,7 @@
   httpx,
   portend,
   psutil,
+  pydantic,
   pytest-asyncio,
   pytestCheckHook,
   setuptools,
@@ -24,30 +25,33 @@
 
 buildPythonPackage rec {
   pname = "sse-starlette";
-  version = "3.2.0";
+  version = "3.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sysid";
     repo = "sse-starlette";
     tag = "v${version}";
-    hash = "sha256-SqYLwbl+AyeqgYIwAd/Z39BSPXaYSXMnM6DAGUv3vQ8=";
+    hash = "sha256-b0iNu9CN4Tca2hGU0Rpr/v0Q4KWNPQNCp9BY5YnzjzA=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     anyio
+    starlette
   ];
 
   optional-dependencies = {
     daphne = [ daphne ];
     examples = [
-      aiosqlite
       fastapi
-      sqlalchemy
-      starlette
+      pydantic
       uvicorn
+    ];
+    examples_db = [
+      aiosqlite
+      sqlalchemy
     ]
     ++ sqlalchemy.optional-dependencies.asyncio;
     granian = [ granian ];
