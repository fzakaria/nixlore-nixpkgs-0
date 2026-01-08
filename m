From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] python3Packages.django-structlog: init at 9.1.1
Date: Thu, 08 Jan 2026 09:39:51 +0000
Message-ID: <478011.patch.323d1be48ab0@nixpkgs.nixlore.dev>
In-Reply-To: <478011@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011/commits/323d1be48ab096548512b27e6083e39327fbe5ad
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-structlog/default.nix              | 82 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-structlog/default.nix

diff --git a/pkgs/development/python-modules/django-structlog/default.nix b/pkgs/development/python-modules/django-structlog/default.nix
new file mode 100644
index 000000000000..fb06e13cf991
--- /dev/null
+++ b/pkgs/development/python-modules/django-structlog/default.nix
@@ -0,0 +1,82 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+  python,
+  pkgs,
+  pythonOlder,
+}:
+buildPythonPackage rec {
+  pname = "django-structlog";
+  version = "9.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jrobichaud";
+    repo = "django-structlog";
+    tag = version;
+    hash = "sha256-SEigOdlXZtfLAgRgGkv/eDNDAiiHd7YthRJ/H6e1v5U=";
+  };
+
+  disabled = pythonOlder "3.9";
+
+  dependencies = with python.pkgs; [
+    colorama
+    django
+    django-allauth
+    crispy-bootstrap5
+    django-crispy-forms
+    django-environ
+    django-extensions
+    django-ipware
+    django-model-utils
+    django-ninja
+    django-redis
+    djangorestframework
+    structlog
+  ];
+
+  optional-dependencies.celery = with python.pkgs; [ celery ];
+
+  build-system = [ setuptools ];
+  doCheck = true;
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=config.settings.test_demo_app
+
+    ${pkgs.valkey}/bin/redis-server &
+    REDIS_PID=$!
+  '';
+  postCheck = ''
+    kill $REDIS_PID
+  '';
+
+  pytestFlags = [
+    "-x"
+    "--cov=./django_structlog_demo_project"
+    "--cov-append django_structlog_demo_project"
+  ];
+  pythonImportsCheck = [
+    "structlog"
+    "django_structlog"
+  ];
+
+  nativeCheckInputs = with python.pkgs; [
+    celery
+    factory-boy
+    pytest-asyncio
+    pytest-cov
+    pytest-django
+    pytest-mock
+    pytest-sugar
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "Structured Logging for Django";
+    homepage = "https://github.com/jrobichaud/django-structlog";
+    changelog = "https://github.com/jrobichaud/django-structlog/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kurogeek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fbafd297c7cb..6c33934cdd1b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4391,6 +4391,8 @@ self: super: with self; {
 
   django-storages = callPackage ../development/python-modules/django-storages { };
 
+  django-structlog = callPackage ../development/python-modules/django-structlog { };
+
   django-stubs = callPackage ../development/python-modules/django-stubs { };
 
   django-stubs-ext = callPackage ../development/python-modules/django-stubs-ext { };
