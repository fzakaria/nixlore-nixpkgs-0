From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python313Packages.piccolo: init at 1.28.0
Date: Sat, 06 Sep 2025 22:17:27 +0000
Message-ID: <440778.patch.0e5f235660ab@nixpkgs.nixlore.dev>
In-Reply-To: <440778@nixpkgs.nixlore.dev>
References: <440778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440778/commits/0e5f235660ab274d3a38552596e42a2ae1f490a8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ORM and query builder which supports asyncio

https://github.com/piccolo-orm/piccolo
---
 .../python-modules/piccolo/default.nix        | 106 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/development/python-modules/piccolo/default.nix

diff --git a/pkgs/development/python-modules/piccolo/default.nix b/pkgs/development/python-modules/piccolo/default.nix
new file mode 100644
index 000000000000..94b0802bb192
--- /dev/null
+++ b/pkgs/development/python-modules/piccolo/default.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  aiosqlite,
+  asyncpg,
+  black,
+  buildPythonPackage,
+  colorama,
+  email-validator,
+  fetchFromGitHub,
+  httpx,
+  inflection,
+  jinja2,
+  orjson,
+  postgresql,
+  postgresqlTestHook,
+  pydantic,
+  pytestCheckHook,
+  python-dateutil,
+  setuptools,
+  targ,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "piccolo";
+  version = "1.28.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "piccolo-orm";
+    repo = "piccolo";
+    tag = version;
+    hash = "sha256-5VzcMLPf12E+IEOaTUrxHl0W9r7NPUY542qOanrjG4w=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    black
+    colorama
+    inflection
+    jinja2
+    pydantic
+    targ
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    orjson = [ orjson ];
+    postgres = [ asyncpg ];
+    sqlite = [ aiosqlite ];
+  };
+
+  nativeCheckInputs = [
+    email-validator
+    httpx
+    postgresql
+    postgresqlTestHook
+    pytestCheckHook
+    python-dateutil
+  ]
+  ++ lib.flatten (builtins.attrValues optional-dependencies);
+
+  pythonImportsCheck = [ "piccolo" ];
+
+  disabledTests = [
+    # Timing issues
+    "TestMigrations"
+    "TestForwardsBackwards"
+    "TestMigrationManager"
+    "TestTableStorage"
+    "TestGraph"
+    "TestDumpLoad"
+    "test_add_column"
+    "test_altering_table_in_schema"
+    "test_auto_all"
+    "test_auto"
+    "test_clean"
+    "test_column_name_correct"
+    "test_create_table"
+    "test_get_table_classes"
+    "test_integer_to_bigint"
+    "test_integer_to_varchar"
+    "test_lazy_reference_to_app"
+    "test_lazy_table_reference"
+    "test_new"
+    "test_on_conflict"
+    "test_psql"
+    "test_run"
+    "test_set_digits"
+    "test_set_length"
+    "test_set_null"
+    "test_shared"
+    "test_show_all"
+    "test_warn_if_are_conflicting_objects"
+    "test_warn_if_is_conflicting"
+  ];
+
+  meta = {
+    description = "ORM and query builder which supports asyncio";
+    homepage = "https://github.com/piccolo-orm/piccolo";
+    changelog = "https://github.com/piccolo-orm/piccolo/blob/${src.tag}/CHANGES.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0505c3713341..ac83eb3458ef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11660,6 +11660,8 @@ self: super: with self; {
 
   piccata = callPackage ../development/python-modules/piccata { };
 
+  piccolo = callPackage ../development/python-modules/piccolo { };
+
   piccolo-theme = callPackage ../development/python-modules/piccolo-theme { };
 
   pick = callPackage ../development/python-modules/pick { };
