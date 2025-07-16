From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pandera: 0.24.0 -> 0.25.0
Date: Wed, 16 Jul 2025 20:10:41 +0000
Message-ID: <425899.patch.59f4f1cd0c78@nixpkgs.nixlore.dev>
In-Reply-To: <425899@nixpkgs.nixlore.dev>
References: <425899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425899/commits/59f4f1cd0c78784b1f38f541b316b697e7250e64
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Ibis support

changelog: https://github.com/unionai-oss/pandera/releases/tag/v0.25.0
diff: https://github.com/unionai-oss/pandera/compare/v0.24.0...v0.25.0
---
 .../python-modules/pandera/default.nix        | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pandera/default.nix b/pkgs/development/python-modules/pandera/default.nix
index a5c37022473d..dd2276a7909d 100644
--- a/pkgs/development/python-modules/pandera/default.nix
+++ b/pkgs/development/python-modules/pandera/default.nix
@@ -14,6 +14,7 @@
   pandas,
   pydantic,
   typeguard,
+  typing-extensions,
   typing-inspect,
 
   # optional-dependencies
@@ -22,6 +23,7 @@
   fastapi,
   geopandas,
   hypothesis,
+  ibis-framework,
   pandas-stubs,
   polars,
   pyyaml,
@@ -29,8 +31,10 @@
   shapely,
 
   # tests
+  duckdb,
   joblib,
   pyarrow,
+  pyarrow-hotfix,
   pytestCheckHook,
   pytest-asyncio,
   pythonAtLeast,
@@ -38,14 +42,14 @@
 
 buildPythonPackage rec {
   pname = "pandera";
-  version = "0.24.0";
+  version = "0.25.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "unionai-oss";
     repo = "pandera";
     tag = "v${version}";
-    hash = "sha256-S5y717M3rGGO39TOh1X5yePvdcF6ct1Jk51/bbM6X6M=";
+    hash = "sha256-0YeLeGpunjHRWFvSvz0r2BokM4/eJKXuBajgcGquca4=";
   };
 
   build-system = [
@@ -56,11 +60,10 @@ buildPythonPackage rec {
   env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
   dependencies = [
-    numpy
     packaging
-    pandas
     pydantic
     typeguard
+    typing-extensions
     typing-inspect
   ];
 
@@ -96,6 +99,14 @@ buildPythonPackage rec {
           geopandas
           shapely
         ];
+        ibis = [
+          ibis-framework
+          duckdb
+        ];
+        pandas = [
+          numpy
+          pandas
+        ];
         polars = [ polars ];
       };
     in
@@ -106,6 +117,7 @@ buildPythonPackage rec {
     pytest-asyncio
     joblib
     pyarrow
+    pyarrow-hotfix
   ] ++ optional-dependencies.all;
 
   pytestFlagsArray = [
@@ -145,7 +157,7 @@ buildPythonPackage rec {
   meta = {
     description = "Light-weight, flexible, and expressive statistical data testing library";
     homepage = "https://pandera.readthedocs.io";
-    changelog = "https://github.com/unionai-oss/pandera/releases/tag/v${version}";
+    changelog = "https://github.com/unionai-oss/pandera/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
