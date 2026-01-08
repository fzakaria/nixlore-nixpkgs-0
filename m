From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.frictionless: disable tests failing to advencements in duckdb and sqlalchemy
Date: Thu, 08 Jan 2026 21:50:14 +0000
Message-ID: <478209.patch.0a399ebe8ce7@nixpkgs.nixlore.dev>
In-Reply-To: <478209@nixpkgs.nixlore.dev>
References: <478209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478209/commits/0a399ebe8ce7ad17cac55f5db65263cac744bb69
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/frictionless/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/frictionless/default.nix b/pkgs/development/python-modules/frictionless/default.nix
index 269670c7981f..599f8f0e8258 100644
--- a/pkgs/development/python-modules/frictionless/default.nix
+++ b/pkgs/development/python-modules/frictionless/default.nix
@@ -204,9 +204,15 @@ buildPythonPackage rec {
     "frictionless/formats/spss"
     # Console CLI tests fail due to typer/Click CliRunner output capture issues
     # result.stdout is empty when error messages are expected
-    # All 1690 functional tests pass (including duckdb adapter tests)
     "frictionless/console/__spec__/test_console.py"
     "frictionless/console/commands/__spec__/test_summary.py"
+    # We're well-ahead of requirements for duckdb and sqlalchemy
+    # https://github.com/frictionlessdata/frictionless-py/blob/be08dcf491781a565d230f47e08707e703292d85/pyproject.toml#L84
+    "frictionless/formats/sql/__spec__/duckdb/test_adapter.py"
+    "frictionless/formats/sql/__spec__/duckdb/test_parser.py"
+    "frictionless/indexer/__spec__/test_resource.py::test_resource_index_sqlite[duckdb_url]"
+    "frictionless/indexer/__spec__/test_resource.py::test_resource_index_sqlite_with_metadata[duckdb_url]"
+    "frictionless/indexer/__spec__/test_resource.py::test_resource_index_sqlite_on_progress[duckdb_url]"
   ];
 
   pythonImportsCheck = [
