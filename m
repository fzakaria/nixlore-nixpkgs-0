From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3Packages.databricks-sql-connector: 4.2.4 -> 4.9.0
Date: Sat, 21 Nov 2026 22:07:55 +0000
Message-ID: <591501.patch.ee099614abbd@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/ee099614abbd9fc4d340254856f195f2128b3ae4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/databricks/databricks-sql-python/blob/v4.9.0/CHANGELOG.md
---
 .../databricks-sql-connector/default.nix              | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/databricks-sql-connector/default.nix b/pkgs/development/python-modules/databricks-sql-connector/default.nix
index 11636858fa0b..557d8851f750 100644
--- a/pkgs/development/python-modules/databricks-sql-connector/default.nix
+++ b/pkgs/development/python-modules/databricks-sql-connector/default.nix
@@ -21,19 +21,20 @@
 
 buildPythonPackage rec {
   pname = "databricks-sql-connector";
-  version = "4.2.4";
+  version = "4.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "databricks";
     repo = "databricks-sql-python";
     tag = "v${version}";
-    hash = "sha256-QoauhA2Zx2UvlCuKe9mxaOFJKpglVHQmPVVS56np4A0=";
+    hash = "sha256-ostwH82yth1ho8gfWty33NoxU1KipYsMvXf7yHLDauc=";
   };
 
   pythonRelaxDeps = [
     "pandas"
     "pyarrow"
+    "python-dateutil"
     "thrift"
   ];
 
@@ -61,6 +62,12 @@ buildPythonPackage rec {
 
   enabledTestPaths = [ "tests/unit" ];
 
+  disabledTests = [
+    # AssertionError: A fake module is shadowing the native kernel
+    "test_async_cursor_refetch_preserves_session"
+    "test_async_cursor_reads_overlap_owner_poll"
+  ];
+
   pythonImportsCheck = [ "databricks" ];
 
   meta = {
