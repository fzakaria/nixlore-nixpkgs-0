From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dbt-postgres: 1.9.0 -> 1.11.0
Date: Sun, 08 Nov 2026 22:10:15 +0000
Message-ID: <585143.patch.b298dab36ef8@nixpkgs.nixlore.dev>
In-Reply-To: <585143@nixpkgs.nixlore.dev>
References: <585143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585143/commits/b298dab36ef8ba56790f0e3b91551f18936b774d
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbt-postgres/default.nix   | 83 +++++++++++++++++--
 1 file changed, 76 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-postgres/default.nix b/pkgs/development/python-modules/dbt-postgres/default.nix
index 546a9c7783d3..26983259c435 100644
--- a/pkgs/development/python-modules/dbt-postgres/default.nix
+++ b/pkgs/development/python-modules/dbt-postgres/default.nix
@@ -6,24 +6,39 @@
   dbt-adapters,
   dbt-common,
   dbt-core,
+  dbt-tests-adapter,
   hatchling,
   psycopg2,
+  pyprojectVersionPatchHook,
+  pytestCheckHook,
+  pytest-dotenv,
+  pytest-mock,
+  pytest-xdist,
+  postgresql,
+  postgresqlTestHook,
 }:
 
 buildPythonPackage rec {
   pname = "dbt-postgres";
-  version = "1.9.0";
+  version = "1.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dbt-labs";
-    repo = "dbt-postgres";
-    tag = "v${version}";
-    hash = "sha256-lywWf78rluX17D5bcfehHd7X18tAdw3HZ65v440jETc=";
+    repo = "dbt-adapters";
+    # Check https://pypi.org/project/dbt-postgres/#history for version to revision mapping
+    rev = "a375bd590133e6756952c82ea0652c3e62a6562a";
+    hash = "sha256-7UoJnWwrjFXNMyssbdzG4bWgsRz2ajQsZhfYSuZjyNE=";
   };
 
+  sourceRoot = "${src.name}/dbt-postgres";
+
   build-system = [ hatchling ];
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   pythonRemoveDeps = [ "psycopg2-binary" ];
 
   dependencies = [
@@ -34,14 +49,68 @@ buildPythonPackage rec {
     psycopg2
   ];
 
-  # tests exist for the dbt tool but not for this package specifically
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-dotenv
+    pytest-mock
+    pytest-xdist
+    dbt-tests-adapter
+    postgresql
+    postgresqlTestHook
+  ];
+
+  postgresqlEnableTCP = true;
+  postgresqlTestSetupCommands = ''
+    cat ./scripts/setup_test_database.sql | PGUSER=postgres psql postgres
+  '';
+
+  enabledTestPaths = [
+    "tests/unit"
+    # selection of integration tests (full test suite takes hours)
+    "tests/functional/basic"
+    "tests/functional/compile"
+    "tests/functional/statements"
+    "tests/functional/postgres"
+  ];
+
+  disabledTestPaths = [
+    # duplicate file name
+    "tests/functional/materializations/materialized_view_tests/test_materialized_view.py"
+  ];
+
+  disabledTests = [
+    # require network connection
+    "test_deps_fail"
+    "test_deps"
+    "test_working_macros"
+    # fail due to test configuration issues
+    "test_ok"
+    "test_seed_empty_creates_table_with_zero_rows"
+    "test_seed_empty_preserves_column_types"
+    "test_build_empty_with_seed"
+    "test_seed_grants"
+    "test_incremental_grants"
+  ];
+
+  env = {
+    "DBT_TEST_USER_1" = "dbt_test_user_1";
+    "DBT_TEST_USER_2" = "dbt_test_user_2";
+    "DBT_TEST_USER_3" = "dbt_test_user_3";
+  };
+
+  pytestFlags = [ "--exitfirst" ];
+
+  # parallel tests interfere with each other
+  preInstallCheck = ''
+    export NIX_BUILD_CORES=1
+  '';
 
   pythonImportsCheck = [ "dbt.adapters.postgres" ];
 
   meta = {
     description = "Plugin enabling dbt to work with a Postgres database";
-    homepage = "https://github.com/dbt-labs/dbt-core";
+    homepage = "https://github.com/dbt-labs/dbt-adapters/tree/main/dbt-postgres";
+    changelog = "https://github.com/dbt-labs/dbt-adapters/blob/main/dbt-postgres/CHANGELOG.md";
     license = lib.licenses.asl20;
   };
 }
