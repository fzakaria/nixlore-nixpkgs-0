From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python314Packages.django-vtasks: init at 1.0.3
Date: Fri, 06 Mar 2026 16:41:27 +0000
Message-ID: <497264.patch.c17f09a1ce38@nixpkgs.nixlore.dev>
In-Reply-To: <497264@nixpkgs.nixlore.dev>
References: <497264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497264/commits/c17f09a1ce38179a554d8512d098c2ed6f339e71
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-vtasks/default.nix  | 90 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-vtasks/default.nix

diff --git a/pkgs/development/python-modules/django-vtasks/default.nix b/pkgs/development/python-modules/django-vtasks/default.nix
new file mode 100644
index 000000000000..ca0c1ec7e30e
--- /dev/null
+++ b/pkgs/development/python-modules/django-vtasks/default.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  buildPythonPackage,
+  croniter,
+  dj-database-url,
+  django-valkey,
+  django,
+  fetchFromGitLab,
+  hatchling,
+  orjson,
+  postgresql,
+  postgresqlTestHook,
+  prometheus-client,
+  psycopg,
+  pytest-asyncio,
+  pytest-django,
+  pytestCheckHook,
+  pythonOlder,
+  redisTestHook,
+  valkey,
+  zstandard,
+}:
+
+buildPythonPackage rec {
+  pname = "django-vtasks";
+  version = "1.0.3";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "glitchtip";
+    repo = "django-vtasks";
+    tag = "v${version}";
+    hash = "sha256-75W63HsLBT4EPQCiAXjd9qr6n07/2e5GCUNWeDzXUq0=";
+  };
+
+  postPatch = ''
+    # upstream does not use pytest to run the tests, but we just need to patch one async test to do so
+    substituteInPlace scripts/test_stale_conn.py \
+      --replace-fail "import asyncio" "import asyncio; import pytest" \
+      --replace-fail "async def test_async_stale_connection():" "@pytest.mark.asyncio
+    async def test_async_stale_connection():"
+  '';
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    django
+    orjson
+    croniter
+  ]
+  ++ lib.optional (pythonOlder "3.14") zstandard;
+
+  optional-dependencies = {
+    metrics = [ prometheus-client ];
+    valkey = [ valkey ] ++ valkey.optional-dependencies.libvalkey;
+  };
+
+  pythonImportsCheck = [ "django_vtasks" ];
+
+  env = {
+    DATABASE_URL = "postgresql://postgres@%2Fbuild%2Frun%2Fpostgresql";
+    VALKEY_URL = "redis://127.0.0.1:6379";
+  };
+
+  nativeCheckInputs = [
+    django # must come first as vtasks only works with django 6
+
+    dj-database-url
+    django-valkey
+    postgresql
+    postgresqlTestHook
+    psycopg
+    pytest-asyncio
+    pytest-django
+    pytestCheckHook
+    redisTestHook # contains valkey
+  ];
+
+  meta = {
+    description = "Very fast valkey/postgres django tasks backend";
+    homepage = "https://gitlab.com/glitchtip/django-vtasks";
+    changelog = "https://gitlab.com/glitchtip/django-vtasks/-/releases/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      defelo
+      felbinger
+    ];
+    broken = lib.versionOlder (lib.versions.major django.version) "6";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ce449e87b64..a6c74019826e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4434,6 +4434,8 @@ self: super: with self; {
 
   django-vite = callPackage ../development/python-modules/django-vite { };
 
+  django-vtasks = callPackage ../development/python-modules/django-vtasks { };
+
   django-waffle = callPackage ../development/python-modules/django-waffle { };
 
   django-weasyprint = callPackage ../development/python-modules/django-weasyprint { };
