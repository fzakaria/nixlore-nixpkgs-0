From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.djangorestframework-gis: init at 1.3.0
Date: Thu, 17 Sep 2026 23:51:56 +0000
Message-ID: <564380.patch.9ac1a6ba695b@nixpkgs.nixlore.dev>
In-Reply-To: <564380@nixpkgs.nixlore.dev>
References: <564380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564380/commits/9ac1a6ba695b87897902e0cebfe41f7dac1a7c6b
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../djangorestframework-gis/default.nix       | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/djangorestframework-gis/default.nix

diff --git a/pkgs/development/python-modules/djangorestframework-gis/default.nix b/pkgs/development/python-modules/djangorestframework-gis/default.nix
new file mode 100644
index 000000000000..9497e01c7e83
--- /dev/null
+++ b/pkgs/development/python-modules/djangorestframework-gis/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  djangorestframework,
+  django-filter,
+  pytestCheckHook,
+  pytest-django,
+  psycopg2,
+  gdal,
+  contexttimer,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-rest-framework-gis";
+  version = "1.3.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "openwisp";
+    repo = "django-rest-framework-gis";
+    tag = finalAttrs.version;
+    hash = "sha256-6mSSWlECaoiRUWd7h0t9lJCwrPYSw8gn6ln1ZRULuqw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    djangorestframework
+    django-filter
+    gdal
+  ];
+
+  preCheck = ''
+    substituteInPlace tests/settings.py --replace-fail \
+      'django_restframework_gis_tests' 'tests.django_restframework_gis_tests'
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+    psycopg2
+    contexttimer
+  ];
+
+  env.GDAL_LIBRARY_PATH = "${gdal}/lib/libgdal.so"; # TODO not working
+  env.DJANGO_SETTINGS_MODULE = "tests.settings";
+
+  # pname is different from python package name
+  dontCheckPythonMetadata = true;
+  pythonImportsCheck = [ "rest_framework_gis" ];
+
+  meta = {
+    description = "Geographic add-ons for Django REST Framework";
+    homepage = "https://github.com/openwisp/django-rest-framework-gis";
+    changelog = "https://github.com/openwisp/django-rest-framework-gis/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 38c9e74c71e9..018cac243a88 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4980,6 +4980,8 @@ self: super: with self; {
     callPackage ../development/python-modules/djangorestframework-dataclasses
       { };
 
+  djangorestframework-gis = callPackage ../development/python-modules/djangorestframework-gis { };
+
   djangorestframework-guardian =
     callPackage ../development/python-modules/djangorestframework-guardian
       { };
