From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sse-starlette: 3.2.0 -> 3.4.5
Date: Fri, 26 Jun 2026 20:23:02 +0000
Message-ID: <535798.patch.f7ce47eb470c@nixpkgs.nixlore.dev>
In-Reply-To: <535798@nixpkgs.nixlore.dev>
References: <535798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535798/commits/f7ce47eb470c9e6b1f368bdedff576149f804ff9
X-GitHub-Login: fabaff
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
