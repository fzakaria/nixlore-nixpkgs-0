From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.sqlalchemy-file: 0.6.0 -> 0.7.0
Date: Sat, 24 Oct 2026 15:00:44 +0000
Message-ID: <578347.patch.95eb82fa4607@nixpkgs.nixlore.dev>
In-Reply-To: <578347@nixpkgs.nixlore.dev>
References: <578347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578347/commits/95eb82fa4607147df25b9bc29161ad0a16b2f096
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jowilf/sqlalchemy-file/blob/0.7.0/CHANGELOG.md
---
 .../sqlalchemy-file/default.nix               |  8 +++-
 .../disable-container-tests.patch             | 45 +++++++++++++++++++
 2 files changed, 51 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/sqlalchemy-file/disable-container-tests.patch

diff --git a/pkgs/development/python-modules/sqlalchemy-file/default.nix b/pkgs/development/python-modules/sqlalchemy-file/default.nix
index 9da6f92ed26e..23a96b6b5ca6 100644
--- a/pkgs/development/python-modules/sqlalchemy-file/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-file/default.nix
@@ -14,16 +14,20 @@
 
 buildPythonPackage rec {
   pname = "sqlalchemy-file";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jowilf";
     repo = "sqlalchemy-file";
     rev = version;
-    hash = "sha256-gtW7YA/rQ48tnqPdypMnSqqtwb90nhAkiQNhgEr1M3I=";
+    hash = "sha256-xnd1Y7gyh8Kz9Ns5BQTfWUUnlwC9xWqvGntLFUTdsOs=";
   };
 
+  patches = [
+    ./disable-container-tests.patch
+  ];
+
   build-system = [ hatchling ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/sqlalchemy-file/disable-container-tests.patch b/pkgs/development/python-modules/sqlalchemy-file/disable-container-tests.patch
new file mode 100644
index 000000000000..8cc7f49880fb
--- /dev/null
+++ b/pkgs/development/python-modules/sqlalchemy-file/disable-container-tests.patch
@@ -0,0 +1,45 @@
+diff --git a/tests/conftest.py b/tests/conftest.py
+index 930a5b4..fd3dc4c 100644
+--- a/tests/conftest.py
++++ b/tests/conftest.py
+@@ -40,6 +40,7 @@ def _selected_params(params: tuple[str, ...], subset_env: str) -> tuple[str, ...
+ @pytest.fixture(scope="session")
+ def mysql_container():
+     """MySQL container shared by the whole test session."""
++    pytest.xfail("no containers")
+     with MySqlContainer(  # pragma: no cover
+         "mysql:8.0", dialect="pymysql", username="test", password="test", dbname="test"
+     ) as container:
+@@ -49,6 +50,7 @@ def mysql_container():
+ @pytest.fixture(scope="session")
+ def postgres_container():
+     """PostgreSQL container shared by the whole test session."""
++    pytest.xfail("no containers")
+     with PostgresContainer(  # pragma: no cover
+         "postgres:15", username="test", password="test", dbname="test"
+     ) as container:
+@@ -58,6 +60,7 @@ def postgres_container():
+ @pytest.fixture(scope="session")
+ def minio_container():
+     """MinIO container shared by the whole test session."""
++    pytest.xfail("no containers")
+     with MinioContainer(  # pragma: no cover
+         image=_MINIO_IMAGE, access_key=_MINIO_KEY, secret_key=_MINIO_SECRET
+     ) as container:
+@@ -110,14 +113,14 @@ def engine(request: pytest.FixtureRequest, sqla_backend: str) -> Engine:
+
+
+ @pytest.fixture
+-def sqla_storage_factory(sqla_backend, tmp_path, _minio_libcloud_driver):
++def sqla_storage_factory(sqla_backend, tmp_path):
+     """Backend-aware storage factory.
+
+     SQLite tests exercise the MinIO code path; MySQL and PostgreSQL tests
+     use the local driver to avoid a second container.
+     """
+-    if sqla_backend == "sqlite":
++    if False:
+         driver = _minio_libcloud_driver
+     else:
+         driver = LocalStorageDriver(str(tmp_path))
+     yield lambda name: get_or_create_container(driver, name)
