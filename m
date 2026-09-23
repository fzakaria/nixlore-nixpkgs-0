From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.pytest-django_4_12: init at 4.12.0
Date: Wed, 23 Sep 2026 22:15:22 +0000
Message-ID: <566339.patch.cbe7aa8acab5@nixpkgs.nixlore.dev>
In-Reply-To: <566339@nixpkgs.nixlore.dev>
References: <566339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566339/commits/cbe7aa8acab5fe8b4307453432fc7f7981bde33e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 4.13.0/4.14.0 updates have breaking changes many applications need
to adjust their test suite around.
---
 .../pytest-django_4_12/default.nix            | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-django_4_12/default.nix

diff --git a/pkgs/development/python-modules/pytest-django_4_12/default.nix b/pkgs/development/python-modules/pytest-django_4_12/default.nix
new file mode 100644
index 000000000000..fc5cb01cf15d
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-django_4_12/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  django,
+  setuptools,
+  setuptools-scm,
+  django-configurations,
+  pytest,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytest-django";
+  version = "4.12.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "pytest_django";
+    inherit (finalAttrs) version;
+    hash = "sha256-35TsgZqDyJecj23hPZzfvnbowh05Rzz+K0DJ/Jvjx1g=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  buildInputs = [ pytest ];
+
+  dependencies = [ django ];
+
+  nativeCheckInputs = [
+    django-configurations
+    # pytest-xidst causes random errors in the form of: django.db.utils.OperationalError: no such table: app_item
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    # bring pytest_django_test module into PYTHONPATH
+    export PYTHONPATH="$PWD:$PYTHONPATH"
+
+    # test the lightweight sqlite flavor
+    export DJANGO_SETTINGS_MODULE="pytest_django_test.settings_sqlite"
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    changelog = "https://github.com/pytest-dev/pytest-django/blob/v${finalAttrs.version}/docs/changelog.rst";
+    description = "Pytest plugin for testing of Django applications";
+    homepage = "https://pytest-django.readthedocs.org/en/latest/";
+    license = lib.licenses.bsd3;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f292cc9afe5f..32a4f073a438 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16492,6 +16492,8 @@ self: super: with self; {
 
   pytest-django = callPackage ../development/python-modules/pytest-django { };
 
+  pytest-django_4_12 = callPackage ../development/python-modules/pytest-django_4_12 { };
+
   pytest-docker = callPackage ../development/python-modules/pytest-docker { };
 
   pytest-docker-tools = callPackage ../development/python-modules/pytest-docker-tools { };
