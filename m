From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] python3Packages.django-dbbackup: drop
Date: Mon, 16 Mar 2026 04:12:09 +0000
Message-ID: <500291.patch.760db6bcb880@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291/commits/760db6bcb880aa2ab7b12b3eeb478e410452c7e6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-dbbackup/default.nix               | 80 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 82 deletions(-)
 delete mode 100644 pkgs/development/python-modules/django-dbbackup/default.nix

diff --git a/pkgs/development/python-modules/django-dbbackup/default.nix b/pkgs/development/python-modules/django-dbbackup/default.nix
deleted file mode 100644
index 3e9fe5a9a379..000000000000
--- a/pkgs/development/python-modules/django-dbbackup/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  buildPythonPackage,
-  coverage,
-  django,
-  django-storages,
-  fetchFromGitHub,
-  flake8,
-  gnupg,
-  lib,
-  pep8,
-  psycopg2,
-  pylint,
-  pytest-django,
-  pytestCheckHook,
-  python-dotenv,
-  python-gnupg,
-  pytz,
-  setuptools,
-  testfixtures,
-  tox,
-  pythonOlder,
-}:
-buildPythonPackage rec {
-  pname = "django-dbbackup";
-  version = "4.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "django-dbbackup";
-    repo = "django-dbbackup";
-    tag = version;
-    hash = "sha256-w+LfU5I7swnCJpwqBqoCTRUCZjKoIxK3OC+8CrihLEI=";
-  };
-
-  disabled = pythonOlder "3.9";
-
-  dependencies = [
-    django
-    python-gnupg
-    pytz
-  ];
-
-  build-system = [ setuptools ];
-  doCheck = true;
-  preCheck = ''
-    tempDir=$(mktemp -d)
-    export HOME=$tempDir
-    export DJANGO_SETTINGS_MODULE=dbbackup.tests.settings
-  '';
-  pythonImportsCheck = [ "dbbackup" ];
-  disabledTestPaths = [
-    # Specific gnupg version required, which aren't provided in upstream
-    "dbbackup/tests/commands/test_dbrestore.py::DbrestoreCommandRestoreBackupTest::test_decrypt"
-    "dbbackup/tests/test_connectors/test_base.py::BaseCommandDBConnectorTest::test_run_command_with_parent_env"
-    "dbbackup/tests/test_utils.py::Encrypt_FileTest::test_func"
-    "dbbackup/tests/test_utils.py::Compress_FileTest::test_func"
-  ];
-  nativeCheckInputs = [
-    coverage
-    django-storages
-    flake8
-    gnupg
-    pep8
-    psycopg2
-    pylint
-    pytest-django
-    pytestCheckHook
-    python-dotenv
-    testfixtures
-    tox
-  ];
-
-  meta = with lib; {
-    description = "Management commands to help backup and restore your project database and media files";
-    homepage = "https://github.com/Archmonger/django-dbbackup";
-    changelog = "https://github.com/Archmonger/django-dbbackup/releases/tag/${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ kurogeek ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d1d597dc0282..e91916b918c2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4160,8 +4160,6 @@ self: super: with self; {
 
   django-currentuser = callPackage ../development/python-modules/django-currentuser { };
 
-  django-dbbackup = callPackage ../development/python-modules/django-dbbackup { };
-
   django-debug-toolbar = callPackage ../development/python-modules/django-debug-toolbar { };
 
   django-dynamic-preferences =
