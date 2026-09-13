From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.starlette-admin: 0.17.1 -> 1.0.1
Date: Sun, 13 Sep 2026 15:44:41 +0000
Message-ID: <562924.patch.d9ec84a6d1db@nixpkgs.nixlore.dev>
In-Reply-To: <562924@nixpkgs.nixlore.dev>
References: <562924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562924/commits/d9ec84a6d1dbee9e0ad247ed378a297dfcc43807
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
* https://jowilf.github.io/starlette-admin/changelog/

releases:
* https://github.com/jowilf/starlette-admin/releases#release-0.17.0
* https://github.com/jowilf/starlette-admin/releases#release-0.17.1
* https://github.com/jowilf/starlette-admin/releases#release-1.0.0
* https://github.com/jowilf/starlette-admin/releases#release-1.0.1

Migration guide:
* https://jowilf.github.io/starlette-admin/migration/#from-017x-to-100

Part of:
* https://github.com/NixOS/nixpkgs/issues/562880
---
 doc/release-notes/rl-2611.section.md          |   2 +
 .../0001-fix-pytest-pyproject-collision.patch |  14 --
 .../starlette-admin/default.nix               | 134 ++++++++++--------
 3 files changed, 74 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/development/python-modules/starlette-admin/0001-fix-pytest-pyproject-collision.patch

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index b18f1bbb6646..2141cb721c96 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -98,6 +98,8 @@
 
 - `bosun` has been removed as it is no longer maintained upstream. the corresponding monitoring options has been removed.
 
+- `python3Packages.starlette-admin` v1.0.0 has released, which mainly refactors internals and adds a large set of new features. The high-level API is mostly unchanged, but users migrating from v0.17 may want to view [the migration guide](https://jowilf.github.io/starlette-admin/migration/#from-017x-to-100).
+
 - `uhttpmock` providing 0.0 ABI was removed. `uhttpmock_1_0` providing 1.0 ABI was renamed to `uhttpmock` and `uhttpmock_1_0` was kept as an alias.
 
 - `himalaya` has been updated from `v1.2.0` to `v2.0.0`, which introduces breaking changes. See the [release notes](https://github.com/pimalaya/himalaya/releases/tag/v2.0.0) and the [migration guide](https://github.com/pimalaya/himalaya/blob/master/MIGRATION.md).
diff --git a/pkgs/development/python-modules/starlette-admin/0001-fix-pytest-pyproject-collision.patch b/pkgs/development/python-modules/starlette-admin/0001-fix-pytest-pyproject-collision.patch
deleted file mode 100644
index 90dd46dc2cad..000000000000
--- a/pkgs/development/python-modules/starlette-admin/0001-fix-pytest-pyproject-collision.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/pyproject.toml b/pyproject.toml
-index 3e170b4..e2c6c77 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -183,9 +183,6 @@ parallel = true
- concurrency = ["thread", "greenlet"]
- source = ["starlette_admin", "tests"]
- 
--[tool.pytest]
--asyncio_mode = "auto"
--
- [tool.pytest.ini_options]
- asyncio_mode="auto"
- asyncio_default_fixture_loop_scope="function"
diff --git a/pkgs/development/python-modules/starlette-admin/default.nix b/pkgs/development/python-modules/starlette-admin/default.nix
index ca71b4500aa5..18236ab251b4 100644
--- a/pkgs/development/python-modules/starlette-admin/default.nix
+++ b/pkgs/development/python-modules/starlette-admin/default.nix
@@ -3,136 +3,146 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
 
   # build-system
   hatchling,
 
   # dependencies
+  itsdangerous,
   jinja2,
   python-multipart,
   starlette,
 
   # optional-dependencies
+  aiobotocore,
   babel,
+  email-validator,
+  nh3,
+  reportlab,
 
   # tests
-  aiosqlite,
   arrow,
-  cacert,
-  colour,
-  fasteners,
-  httpx,
+  boto3,
+  httpx2,
+  markdown,
+  minio,
   mongoengine,
-  motor,
-  passlib,
-  phonenumbers,
+  openpyxl,
   pillow,
-  psycopg2,
   pydantic,
   pytest-asyncio,
   pytestCheckHook,
-  requests,
   sqlalchemy,
   sqlalchemy-file,
   sqlalchemy-utils,
-  sqlmodel,
+  tablib,
+  testcontainers,
+  tinydb,
 }:
 
 buildPythonPackage rec {
   pname = "starlette-admin";
-  version = "0.17.1";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jowilf";
     repo = "starlette-admin";
     tag = version;
-    hash = "sha256-oywqivKpvGujk5VMAbNY7fg5evfec9rL+wUccPeCUoc=";
+    hash = "sha256-Gc5CGQhJx55BJmbcxDO8M5JpQULWtXQqQv/9+7J0X6A=";
   };
 
-  patches = [
-    # "Cannot use both [tool.pytest] (native TOML types) and [tool.pytest.ini_options] (string-based INI format) simultaneously"
-    ./0001-fix-pytest-pyproject-collision.patch
-  ];
-
   build-system = [ hatchling ];
 
   dependencies = [
+    itsdangerous
     jinja2
     python-multipart
     starlette
   ];
 
   optional-dependencies = {
+    email = [ email-validator ];
     i18n = [ babel ];
+    pdf = [ reportlab ];
+    s3 = [ aiobotocore ];
+    tinymce = [ nh3 ];
   };
 
   nativeCheckInputs = [
-    aiosqlite
+    aiobotocore
     arrow
     babel
-    cacert
-    colour
-    fasteners
-    httpx
+    boto3
+    email-validator
+    httpx2
+    markdown
+    minio
     mongoengine
-    motor
-    passlib
-    phonenumbers
+    openpyxl
     pillow
-    psycopg2
     pydantic
     pytest-asyncio
     pytestCheckHook
-    requests
     sqlalchemy
     sqlalchemy-file
     sqlalchemy-utils
-    sqlmodel
+    tablib
+    testcontainers
+    tinydb
+    reportlab
+  ]
+  ++ tablib.optional-dependencies.all;
+
+  # exclude cookicutter tests
+  pytestFlags = [ "tests/" ];
+
+  disabledTests = [
+    # requires docker
+    "test_build_response_with_file_field_returns_zip"
+    "test_storage_save_returns_file_info"
+    "test_storage_save_never_overwrites"
+    "test_storage_delete_is_idempotent"
+    "test_storage_url_contains_key"
+    "test_storage_serve_returns_response"
+    "test_storage_serve_returns_response"
+    "test_s3_presigned_url"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # flaky, depends on test order
+    "test_ensuring_pk"
+    # flaky, of-by-one
+    "test_api"
   ];
 
-  preCheck = ''
-    # used in get_test_container in tests/sqla/utils.py
-    # fixes FileNotFoundError: [Errno 2] No such file or directory: '/tmp/storage/...'
-    mkdir .storage
-    export LOCAL_PATH="$PWD/.storage"
-  '';
-
-  disabledTests =
-    lib.optionals (pythonAtLeast "3.14") [
-      # AssertionError: Regex pattern did not match
-      "test_not_supported_annotation"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # flaky, depends on test order
-      "test_ensuring_pk"
-      # flaky, of-by-one
-      "test_api"
-    ];
-
   disabledTestPaths = [
-    # odmantic is not packaged
-    "tests/odmantic"
-    # beanie is not packaged
-    "tests/beanie"
-    # needs mongodb running on port 27017
-    "tests/mongoengine"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # very flaky, sandbox issues?
-    # libcloud.storage.types.ContainerDoesNotExistError
-    # sqlite3.OperationalError: attempt to write a readonly database
-    "tests/sqla/test_sync_engine.py"
-    "tests/sqla/test_async_engine.py"
+    # not packaged
+    "tests/unit/beanie"
+    "tests/unit/tortoise"
+    # slow, requires a huge build closure
+    "tests/integration"
+    # requires various services running or docker
+    "tests/e2e"
   ];
 
   pythonImportsCheck = [
     "starlette_admin"
     "starlette_admin.actions"
+    "starlette_admin.auth"
     "starlette_admin.base"
+    "starlette_admin.converters"
+    "starlette_admin.cookies"
+    "starlette_admin.events"
+    "starlette_admin.exceptions"
+    "starlette_admin.export"
     "starlette_admin.fields"
+    "starlette_admin.filters"
+    "starlette_admin.flash"
     "starlette_admin.i18n"
+    "starlette_admin.routing"
+    "starlette_admin.security"
+    "starlette_admin.storage"
+    "starlette_admin.theme"
     "starlette_admin.tools"
     "starlette_admin.views"
   ];
