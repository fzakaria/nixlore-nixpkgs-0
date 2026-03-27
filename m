From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-stdimage: init at 6.0.2
Date: Fri, 27 Mar 2026 07:53:33 +0000
Message-ID: <503978.patch.9475c60015ca@nixpkgs.nixlore.dev>
In-Reply-To: <503978@nixpkgs.nixlore.dev>
References: <503978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503978/commits/9475c60015ca552de880fbda746cff4a4d0a1194
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 .../django-stdimage/default.nix               | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-stdimage/default.nix

diff --git a/pkgs/development/python-modules/django-stdimage/default.nix b/pkgs/development/python-modules/django-stdimage/default.nix
new file mode 100644
index 000000000000..7942c2388dac
--- /dev/null
+++ b/pkgs/development/python-modules/django-stdimage/default.nix
@@ -0,0 +1,70 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytest-django,
+  pytestCheckHook,
+  setuptools-scm,
+  pillow,
+  pytest-cov-stub,
+  django,
+  gettext,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "django-stdimage";
+  version = "6.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "codingjoe";
+    repo = "django-stdimage";
+    tag = finalAttrs.version;
+    hash = "sha256-uwVU3Huc5fitAweShJjcMW//GBeIpJcxqKKLGo/EdIs=";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
+    django
+    pillow
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=tests.settings
+  '';
+
+  disabledTestPaths = [
+    # These tests failed on Django 5 or later
+    "tests/test_commands.py"
+    "tests/test_models.py::TestModel::test_variations"
+    "tests/test_models.py::TestModel::test_cropping"
+    "tests/test_models.py::TestModel::test_custom_render_variations"
+    "tests/test_models.py::TestModel::test_defer"
+    "tests/test_models.py::TestModel::test_variations_deepcopy"
+    "tests/test_models.py::TestUtils::test_render_variations_callback"
+    "tests/test_models.py::TestUtils::test_render_variations_overwrite"
+    "tests/test_models.py::TestJPEGField::test_convert"
+    "tests/test_models.py::TestJPEGField::test_convert_multiple"
+  ];
+
+  pythonImportsCheck = [
+    "stdimage"
+    "stdimage.validators"
+    "stdimage.models"
+  ];
+
+  nativeCheckInputs = [
+    gettext
+    pytest-django
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Django Standardized Image Field";
+    homepage = "https://github.com/codingjoe/django-stdimage";
+    changelog = "https://github.com/codingjoe/django-stdimage/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kurogeek ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bffdd977ba0f..ef238c0f9664 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4376,6 +4376,8 @@ self: super: with self; {
 
   django-statici18n = callPackage ../development/python-modules/django-statici18n { };
 
+  django-stdimage = callPackage ../development/python-modules/django-stdimage { };
+
   django-storages = callPackage ../development/python-modules/django-storages { };
 
   django-stubs = callPackage ../development/python-modules/django-stubs { };
