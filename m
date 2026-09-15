From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.django-pgware: init at 1.0.0
Date: Tue, 15 Sep 2026 07:16:12 +0000
Message-ID: <563496.patch.8f5692f40859@nixpkgs.nixlore.dev>
In-Reply-To: <563496@nixpkgs.nixlore.dev>
References: <563496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563496/commits/8f5692f40859d3182ecd6b3d6078ebcf365a33b1
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed by NetBox 4.7.0
---
 .../python-modules/django-pgware/default.nix  | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-pgware/default.nix

diff --git a/pkgs/development/python-modules/django-pgware/default.nix b/pkgs/development/python-modules/django-pgware/default.nix
new file mode 100644
index 000000000000..f03fbcb1c98c
--- /dev/null
+++ b/pkgs/development/python-modules/django-pgware/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  django,
+  postgresql,
+  postgresqlTestHook,
+  pytestCheckHook,
+  pytest-django,
+  pytest-asyncio,
+  psycopg2,
+  psycopg,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-pgware";
+  version = "1.0.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Xof";
+    repo = "django-pgware";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OvdgqM0W6KPkszNrpeRjmg/powepPyKhfP1OsWaDMSE=";
+  };
+
+  build-system = [ hatchling ];
+  dependencies = [ django ];
+  nativeCheckInputs = [
+    postgresql
+    postgresqlTestHook
+    pytestCheckHook
+    pytest-django
+    pytest-asyncio
+    psycopg2
+  ];
+
+  optional-dependencies = {
+    psycopg2 = [
+      psycopg2
+    ];
+    psycopg3 = [
+      psycopg
+    ];
+  };
+
+  pythonImportsCheck = [ "django_pg_utils" ];
+
+  env.PGDATABASE = "django_pg_utils";
+
+  preCheck = ''
+    # Else we get:
+    #   django.core.exceptions.ImproperlyConfigured: Requested setting <SOMETHING>, but settings are not configured
+    export DJANGO_SETTINGS_MODULE="tests.django_settings"
+    export POSTGRES_HOST="$PGHOST"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Useful PostgreSQL-specific Django utiites";
+    homepage = "https://github.com/Xof/django-pgware";
+    changelog = "https://github.com/Xof/django-pgware/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = [ lib.licenses.postgresql ];
+    maintainers = with lib.maintainers; [ minijackson ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d61c14f995ef..bb149a0fd53d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4799,6 +4799,8 @@ self: super: with self; {
 
   django-pgtrigger = callPackage ../development/python-modules/django-pgtrigger { };
 
+  django-pgware = callPackage ../development/python-modules/django-pgware { };
+
   django-phonenumber-field = callPackage ../development/python-modules/django-phonenumber-field { };
 
   django-picklefield = callPackage ../development/python-modules/django-picklefield { };
