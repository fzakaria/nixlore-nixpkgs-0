From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.django-async-backend: init at 6.0.7
Date: Thu, 18 Jun 2026 16:59:09 +0000
Message-ID: <533031.patch.5387d9270224@nixpkgs.nixlore.dev>
In-Reply-To: <533031@nixpkgs.nixlore.dev>
References: <533031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533031/commits/5387d9270224edf8b9098bcd3103489731e557ea
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-async-backend/default.nix          | 74 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-async-backend/default.nix

diff --git a/pkgs/development/python-modules/django-async-backend/default.nix b/pkgs/development/python-modules/django-async-backend/default.nix
new file mode 100644
index 000000000000..404ecff96939
--- /dev/null
+++ b/pkgs/development/python-modules/django-async-backend/default.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  buildPythonPackage,
+  django,
+  fetchFromGitHub,
+  poetry-core,
+  postgresql,
+  postgresqlTestHook,
+  psycopg,
+  psycopg-pool,
+  pytest-django,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "django-async-backend";
+  version = "6.0.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Arfey";
+    repo = "django-async-backend";
+    tag = "v${version}";
+    hash = "sha256-4zaXPfHIE9RwkSbHPt1DHFInn8LP+JXiBiMJYkZeR6M=";
+  };
+
+  postPatch = ''
+    substituteInPlace tests/settings.py \
+      --replace-fail '"HOST": "localhost"' '"HOST": "/build/run/postgresql"'
+
+    substituteInPlace tests/db/backends/postgresql/test_async_backend.py \
+      --replace-fail "new_connection.get_database_version())[0], 15" "new_connection.get_database_version())[0], ${lib.versions.major postgresql.version}"
+  '';
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    django
+    psycopg
+  ];
+
+  pythonImportsCheck = [ "django_async_backend" ];
+
+  env = {
+    DJANGO_SETTINGS_MODULE = "settings";
+    PGDATABASE = "postgres";
+    PGUSER = "postgres";
+  };
+
+  preCheck = ''
+    export PYTHONPATH=$PYTHONPATH:$PWD/tests
+  '';
+
+  nativeCheckInputs = [
+    django # must come first as vtasks only works with django 6
+
+    postgresql
+    postgresqlTestHook
+    psycopg-pool
+    pytest-django
+    pytestCheckHook
+  ];
+
+  pytestFlags = [ "./tests" ];
+
+  meta = {
+    description = "Django extension providing async capabilities for database and other components";
+    homepage = "https://github.com/Arfey/django-async-backend";
+    changelog = "https://github.com/Arfey/django-async-backend/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    broken = lib.versionOlder (lib.versions.major django.version) "6";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b46df1489f11..d541bce8d91e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4138,6 +4138,8 @@ self: super: with self; {
 
   django-apscheduler = callPackage ../development/python-modules/django-apscheduler { };
 
+  django-async-backend = callPackage ../development/python-modules/django-async-backend { };
+
   django-auditlog = callPackage ../development/python-modules/django-auditlog { };
 
   django-auth-ldap = callPackage ../development/python-modules/django-auth-ldap {
