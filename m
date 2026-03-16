From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] python3Packages.django-structlog: drop
Date: Mon, 16 Mar 2026 04:12:19 +0000
Message-ID: <500291.patch.1817eb9ba7a7@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291/commits/1817eb9ba7a79a5dbae8d50dce16a817b56c9f5d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-structlog/default.nix              | 81 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 83 deletions(-)
 delete mode 100644 pkgs/development/python-modules/django-structlog/default.nix

diff --git a/pkgs/development/python-modules/django-structlog/default.nix b/pkgs/development/python-modules/django-structlog/default.nix
deleted file mode 100644
index 55f207871db1..000000000000
--- a/pkgs/development/python-modules/django-structlog/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  buildPythonPackage,
-  fetchFromGitHub,
-  lib,
-  setuptools,
-  python,
-  pkgs,
-}:
-buildPythonPackage rec {
-  pname = "django-structlog";
-  version = "10.0.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "jrobichaud";
-    repo = "django-structlog";
-    tag = version;
-    hash = "sha256-BNZ+nk2NK5x2YsTDZjH5BVizXAyLZhKp8zRvkWi068k=";
-  };
-
-  dependencies = with python.pkgs; [
-    colorama
-    django
-    django-allauth
-    crispy-bootstrap5
-    django-crispy-forms
-    django-environ
-    django-extensions
-    django-ipware
-    django-model-utils
-    django-ninja
-    django-redis
-    djangorestframework
-    structlog
-  ];
-
-  optional-dependencies.celery = with python.pkgs; [ celery ];
-
-  build-system = [ setuptools ];
-  doCheck = true;
-  preCheck = ''
-    export DJANGO_SETTINGS_MODULE=config.settings.test_demo_app
-
-    ${pkgs.valkey}/bin/redis-server &
-    REDIS_PID=$!
-  '';
-  postCheck = ''
-    kill $REDIS_PID
-  '';
-
-  pytestFlags = [
-    "-x"
-    "--cov=./django_structlog_demo_project"
-    "--cov-append django_structlog_demo_project"
-  ];
-  pythonImportsCheck = [
-    "structlog"
-    "django_structlog"
-  ];
-
-  nativeCheckInputs = with python.pkgs; [
-    celery
-    factory-boy
-    pytest-asyncio
-    pytest-cov
-    pytest-django
-    pytest-mock
-    pytest-sugar
-    pytestCheckHook
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  meta = with lib; {
-    description = "Structured Logging for Django";
-    homepage = "https://github.com/jrobichaud/django-structlog";
-    changelog = "https://github.com/jrobichaud/django-structlog/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kurogeek ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6201e135d0ca..9980a978f563 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4380,8 +4380,6 @@ self: super: with self; {
 
   django-storages = callPackage ../development/python-modules/django-storages { };
 
-  django-structlog = callPackage ../development/python-modules/django-structlog { };
-
   django-stubs = callPackage ../development/python-modules/django-stubs { };
 
   django-stubs-ext = callPackage ../development/python-modules/django-stubs-ext { };
