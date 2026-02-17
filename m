From: "MrTipson" <mr@tipson.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] python3Packages.django-migration-linter: init at 6.0.0
Date: Tue, 17 Feb 2026 11:57:04 +0000
Message-ID: <491371.patch.65852ee61d94@nixpkgs.nixlore.dev>
In-Reply-To: <491371@nixpkgs.nixlore.dev>
References: <491371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491371/commits/65852ee61d9480f9a578b9f36945d4f6c37a521b
X-GitHub-Login: MrTipson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-migration-linter/default.nix       | 83 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-migration-linter/default.nix

diff --git a/pkgs/development/python-modules/django-migration-linter/default.nix b/pkgs/development/python-modules/django-migration-linter/default.nix
new file mode 100644
index 000000000000..10c2503c47ef
--- /dev/null
+++ b/pkgs/development/python-modules/django-migration-linter/default.nix
@@ -0,0 +1,83 @@
+{
+  appdirs,
+  buildPythonPackage,
+  django,
+  fetchFromGitHub,
+  lib,
+  mysqlclient,
+  nix-update-script,
+  psycopg2,
+  postgresql,
+  postgresqlTestHook,
+  setuptools,
+  toml,
+  unittestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+buildPythonPackage rec {
+  pname = "django-migration-linter";
+  version = "6.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "3YOURMIND";
+    repo = "django-migration-linter";
+    tag = "v${version}";
+    hash = "sha256-cicDAD3KZoU6UG+T/4BBv4nPMJf2gFT8+sAGOFVCV5Q=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    appdirs
+    toml
+  ];
+
+  env = {
+    PGUSER = "postgres";
+    PGDATABASE = "django_migration_linter_test_project";
+  };
+
+  prePatch = builtins.concatStringsSep "\n" [
+    # these two tests use django_add_default_value, which will be obsolete soon
+    ''
+      substituteInPlace tests/test_project/settings.py --replace-fail '"tests.test_project.app_add_not_null_column_followed_by_default",' ""
+      substituteInPlace tests/test_project/settings.py --replace-fail '"tests.test_project.app_make_not_null_with_lib_default",' ""
+    ''
+    # these tests require a running mysql server
+    "rm tests/unit/test_sql_analyser.py tests/unit/test_linter.py tests/functional/test_cache.py tests/functional/test_migration_linter.py tests/functional/test_makemigrations_command.py"
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    python manage.py test --no-input
+
+    runHook postCheck
+  '';
+
+  nativeCheckInputs = [
+    postgresql
+    postgresqlTestHook
+    unittestCheckHook
+    writableTmpDirAsHomeHook
+  ]
+  ++ optional-dependencies.test;
+  optional-dependencies = {
+    test = [
+      mysqlclient
+      psycopg2
+    ];
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Detect backward incompatible migrations for your Django project";
+    homepage = "https://github.com/3YOURMIND/django-migration-linter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mrtipson ];
+    changelog = "https://github.com/3YOURMIND/django-migration-linter/releases/tag/${src.tag}";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b1a5af707b92..c868c4b44762 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4215,6 +4215,8 @@ self: super: with self; {
 
   django-mfa3 = callPackage ../development/python-modules/django-mfa3 { };
 
+  django-migration-linter = callPackage ../development/python-modules/django-migration-linter { };
+
   django-minify-html = callPackage ../development/python-modules/django-minify-html { };
 
   django-model-utils = callPackage ../development/python-modules/django-model-utils { };
