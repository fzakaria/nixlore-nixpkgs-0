From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-structlog: init at 10.0.0
Date: Mon, 23 Mar 2026 10:55:11 +0000
Message-ID: <502515.patch.8b242b9fc77c@nixpkgs.nixlore.dev>
In-Reply-To: <502515@nixpkgs.nixlore.dev>
References: <502515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502515/commits/8b242b9fc77cf12b01fddf86a676af912aa2d2aa
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 .../django-structlog/default.nix              | 86 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-structlog/default.nix

diff --git a/pkgs/development/python-modules/django-structlog/default.nix b/pkgs/development/python-modules/django-structlog/default.nix
new file mode 100644
index 000000000000..e65243d69722
--- /dev/null
+++ b/pkgs/development/python-modules/django-structlog/default.nix
@@ -0,0 +1,86 @@
+{
+  asgiref,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+  django,
+  django-allauth,
+  crispy-bootstrap5,
+  django-environ,
+  django-extensions,
+  django-ipware,
+  django-ninja,
+  django-redis,
+  djangorestframework,
+  structlog,
+  celery,
+  factory-boy,
+  pytest-asyncio,
+  pytest-django,
+  pytest-mock,
+  redisTestHook,
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "django-structlog";
+  version = "10.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jrobichaud";
+    repo = "django-structlog";
+    tag = finalAttrs.version;
+    hash = "sha256-BNZ+nk2NK5x2YsTDZjH5BVizXAyLZhKp8zRvkWi068k=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    asgiref
+    django
+    structlog
+    django-ipware
+  ];
+
+  optional-dependencies = {
+    celery = [ celery ];
+    commands = [ django-extensions ];
+  };
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=config.settings.test_demo_app
+  '';
+
+  enabledTestPaths = [ "django_structlog_demo_project" ];
+
+  pythonImportsCheck = [
+    "django_structlog"
+  ];
+
+  nativeCheckInputs = [
+    redisTestHook
+    factory-boy
+    pytest-asyncio
+    pytest-django
+    pytest-mock
+    pytestCheckHook
+    django-allauth
+    crispy-bootstrap5
+    django-environ
+    django-ninja
+    django-redis
+    djangorestframework
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Structured Logging for Django";
+    homepage = "https://github.com/jrobichaud/django-structlog";
+    changelog = "https://github.com/jrobichaud/django-structlog/blob/${finalAttrs.src.tag}/docs/changelog.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kurogeek ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4ecc61a632d..628482368f2e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4382,6 +4382,8 @@ self: super: with self; {
 
   django-storages = callPackage ../development/python-modules/django-storages { };
 
+  django-structlog = callPackage ../development/python-modules/django-structlog { };
+
   django-stubs = callPackage ../development/python-modules/django-stubs { };
 
   django-stubs-ext = callPackage ../development/python-modules/django-stubs-ext { };
