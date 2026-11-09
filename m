From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.geoalchemy2: 0.18.4 -> 0.21.0
Date: Mon, 09 Nov 2026 02:41:49 +0000
Message-ID: <585233.patch.b6f854c5a45a@nixpkgs.nixlore.dev>
In-Reply-To: <585233@nixpkgs.nixlore.dev>
References: <585233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585233/commits/b6f854c5a45ab2a7aa6cdf3238f8dfb1c5a5f676
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/geoalchemy/geoalchemy2/compare/0.18.4...0.21.0

Changelog: https://github.com/geoalchemy/geoalchemy2/releases/tag/0.21.0
---
 .../python-modules/geoalchemy2/default.nix    | 33 +++++++------------
 1 file changed, 11 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/geoalchemy2/default.nix b/pkgs/development/python-modules/geoalchemy2/default.nix
index 0d3c05c8f845..e9c46f3e47ba 100644
--- a/pkgs/development/python-modules/geoalchemy2/default.nix
+++ b/pkgs/development/python-modules/geoalchemy2/default.nix
@@ -7,21 +7,23 @@
   setuptools-scm,
   shapely,
   sqlalchemy,
-  alembic,
-  pytest-benchmark,
   pytestCheckHook,
+  pytest-benchmark,
+  alembic,
+  mysqlclient,
+  rasterio,
 }:
 
 buildPythonPackage rec {
   pname = "geoalchemy2";
-  version = "0.18.4";
+  version = "0.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "geoalchemy";
     repo = "geoalchemy2";
     tag = version;
-    hash = "sha256-kSsKud4/uL5ycPiuS+JPXJ6XH9ZgQ+kHOTC5RtG9C0I=";
+    hash = "sha256-09AYiFLlPalNDXUf1M+wQAulHMALeTsAJ4VEIJRRDXQ=";
   };
 
   build-system = [
@@ -35,34 +37,21 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    alembic
-    pytest-benchmark
     pytestCheckHook
+    pytest-benchmark
+    alembic
+    mysqlclient
+    rasterio
   ]
   ++ optional-dependencies.shapely;
 
   pytestFlags = [ "--benchmark-disable" ];
 
-  disabledTestPaths = [
-    # tests require live databases
-    "tests/gallery/test_decipher_raster.py"
-    "tests/gallery/test_length_at_insert.py"
-    "tests/gallery/test_insert_raster.py"
-    "tests/gallery/test_orm_mapped_v2.py"
-    "tests/gallery/test_specific_compilation.py"
-    "tests/gallery/test_summarystatsagg.py"
-    "tests/gallery/test_type_decorator.py"
-    "tests/test_functional.py"
-    "tests/test_functional_postgresql.py"
-    "tests/test_functional_mysql.py"
-    "tests/test_alembic_migrations.py"
-    "tests/test_pickle.py"
-  ];
-
   pythonImportsCheck = [ "geoalchemy2" ];
 
   optional-dependencies = {
     shapely = [ shapely ];
+    # wkb-wkt-converter = [ wkb-wkt-converter ];
   };
 
   meta = {
