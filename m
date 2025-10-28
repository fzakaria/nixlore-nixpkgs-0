From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-postgres-extra: init at 2.0.9
Date: Tue, 28 Oct 2025 12:00:50 +0000
Message-ID: <456433.patch.5d09bd3b7115@nixpkgs.nixlore.dev>
In-Reply-To: <456433@nixpkgs.nixlore.dev>
References: <456433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456433/commits/5d09bd3b71150d79651a6927ebe7eac02a414d58
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-postgres-extra/default.nix         | 107 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 109 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-postgres-extra/default.nix

diff --git a/pkgs/development/python-modules/django-postgres-extra/default.nix b/pkgs/development/python-modules/django-postgres-extra/default.nix
new file mode 100644
index 000000000000..2dd99612fe02
--- /dev/null
+++ b/pkgs/development/python-modules/django-postgres-extra/default.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  django,
+  python-dateutil,
+  # test dependencies
+  coverage,
+  dj-database-url,
+  freezegun,
+  postgresql,
+  psycopg2,
+  pytest,
+  pytest-benchmark,
+  pytest-cov,
+  pytest-django,
+  pytest-freezegun,
+  pytest-lazy-fixture,
+  pytestCheckHook,
+  syrupy,
+  tox,
+  types-psycopg2,
+}:
+buildPythonPackage rec {
+  pname = "django-postgres-extra";
+  version = "2.0.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SectorLabs";
+    repo = "django-postgres-extra";
+    rev = "v${version}";
+    hash = "sha256-/2qoXZ2f3un2cgJFAGMnQWBraJ7urkb0kHtcKKJsh6w=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    python-dateutil
+  ];
+
+  nativeCheckInputs = [
+    coverage
+    dj-database-url
+    freezegun
+    postgresql
+    psycopg2
+    pytest
+    pytest-benchmark
+    pytest-cov
+    pytest-django
+    pytest-freezegun
+    pytest-lazy-fixture
+    pytestCheckHook
+    syrupy
+    tox
+    types-psycopg2
+  ];
+
+  preCheck = ''
+    # Start Postgres.
+    export PGDATA="$NIX_BUILD_TOP/.postgres"
+    export PGHOST="$PGDATA/run"
+    export DATABASE_URL=postgresql://''${PGHOST//\//%2F}/psqlextra
+    initdb -E UTF8
+    mkdir -p "$PGDATA/run"
+    cat <<EOF >> "$PGDATA/postgresql.conf"
+    unix_socket_directories = '$PGDATA/run'
+    EOF
+    echo "CREATE DATABASE psqlextra" | postgres --single -E postgres
+    echo "Starting Postgres at $PGDATA" >&2
+    pg_ctl start -w
+  '';
+
+  postCheck = ''
+    echo "Stopping Postgres at $PGDATA" >&2
+    pg_ctl stop -w
+  '';
+
+  disabledTests = [
+    "test_management_command_partition_auto_confirm"
+    "test_management_command_partition_confirm_no"
+    "test_management_command_partition_confirm_yes"
+    "test_management_command_partition_dry_run"
+  ]
+  # tests incompatible with django>=5
+  ++ lib.optionals (lib.versionAtLeast django.version "5") [
+    "test_schema_editor_clone_model_to_schema"
+    "test_schema_editor_clone_model_to_schema_custom_constraint_names"
+  ]
+  # tests incompatible with django>=5.2
+  ++ lib.optionals (lib.versionAtLeast django.version "5.2") [
+    "test_query_annotate_rename_chain"
+  ];
+
+  pythonImportsCheck = [ "psqlextra" ];
+
+  meta = with lib; {
+    description = "Bringing all of PostgreSQL's awesomeness to Django";
+    homepage = "https://github.com/SectorLabs/django-postgres-extra";
+    changelog = "https://github.com/SectorLabs/django-postgres-extra/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ b4dm4n ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 41059f238981..bc27f3326078 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4096,6 +4096,8 @@ self: super: with self; {
 
   django-polymorphic = callPackage ../development/python-modules/django-polymorphic { };
 
+  django-postgres-extra = callPackage ../development/python-modules/django-postgres-extra { };
+
   django-postgres-partition = callPackage ../development/python-modules/django-postgres-partition { };
 
   django-postgresql-netfields =
