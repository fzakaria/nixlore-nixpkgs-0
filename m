From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python3Packages.cripsy-bootstrap4: rename from django-crispy-bootstrap4
Date: Sun, 10 Aug 2025 09:45:16 +0000
Message-ID: <432476.patch.26f05010f125@nixpkgs.nixlore.dev>
In-Reply-To: <432476@nixpkgs.nixlore.dev>
References: <432476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432476/commits/26f05010f1255d073925ec1892641a0f47caf895
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The former is what the package is called on PyPI.

(cherry picked from commit dcf15c53377212aea4151a02ade6266a633e48df)
---
 pkgs/by-name/ta/tandoor-recipes/package.nix   |  2 +-
 .../crispy-bootstrap4/default.nix             | 45 +++++++++++++++++++
 .../django-crispy-bootstrap4/default.nix      | 45 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 49 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/development/python-modules/crispy-bootstrap4/default.nix
 delete mode 100644 pkgs/development/python-modules/django-crispy-bootstrap4/default.nix

diff --git a/pkgs/by-name/ta/tandoor-recipes/package.nix b/pkgs/by-name/ta/tandoor-recipes/package.nix
index fa463635a57b..bac94a1c5492 100644
--- a/pkgs/by-name/ta/tandoor-recipes/package.nix
+++ b/pkgs/by-name/ta/tandoor-recipes/package.nix
@@ -36,12 +36,12 @@ python.pkgs.buildPythonPackage {
     django-annoying
     django-cleanup
     django-crispy-forms
-    django-crispy-bootstrap4
     django-tables2
     djangorestframework
     drf-writable-nested
     django-oauth-toolkit
     bleach
+    crispy-bootstrap4
     gunicorn
     lxml
     markdown
diff --git a/pkgs/development/python-modules/crispy-bootstrap4/default.nix b/pkgs/development/python-modules/crispy-bootstrap4/default.nix
new file mode 100644
index 000000000000..18f8650edde2
--- /dev/null
+++ b/pkgs/development/python-modules/crispy-bootstrap4/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  django,
+  setuptools,
+  pytestCheckHook,
+  pytest-django,
+  django-crispy-forms,
+}:
+
+buildPythonPackage rec {
+  pname = "crispy-bootstrap4";
+  version = "2024.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "django-crispy-forms";
+    repo = "crispy-bootstrap4";
+    tag = version;
+    hash = "sha256-lBm48krF14WuUMX9lgx9a++UhJWHWPxOhj3R1j4QTOs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    django-crispy-forms
+  ];
+
+  nativeCheckInputs = [
+    pytest-django
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "crispy_bootstrap4" ];
+
+  meta = with lib; {
+    description = "Bootstrap 4 template pack for django-crispy-forms";
+    homepage = "https://github.com/django-crispy-forms/crispy-bootstrap4";
+    changelog = "https://github.com/django-crispy-forms/crispy-bootstrap4/blob/${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/development/python-modules/django-crispy-bootstrap4/default.nix b/pkgs/development/python-modules/django-crispy-bootstrap4/default.nix
deleted file mode 100644
index 66bde938bc62..000000000000
--- a/pkgs/development/python-modules/django-crispy-bootstrap4/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  django,
-  setuptools,
-  pytestCheckHook,
-  pytest-django,
-  django-crispy-forms,
-}:
-
-buildPythonPackage rec {
-  pname = "django-crispy-bootstrap4";
-  version = "2024.10";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "django-crispy-forms";
-    repo = "crispy-bootstrap4";
-    tag = version;
-    hash = "sha256-lBm48krF14WuUMX9lgx9a++UhJWHWPxOhj3R1j4QTOs=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    django
-    django-crispy-forms
-  ];
-
-  nativeCheckInputs = [
-    pytest-django
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "crispy_bootstrap4" ];
-
-  meta = with lib; {
-    description = "Bootstrap 4 template pack for django-crispy-forms";
-    homepage = "https://github.com/django-crispy-forms/crispy-bootstrap4";
-    changelog = "https://github.com/django-crispy-forms/crispy-bootstrap4/blob/${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ onny ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 4d92f72513a3..1d1d84a6a426 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -197,6 +197,7 @@ mapAliases ({
   django-compat = throw "django-compat has been removed. It provided forward/backport compat for django 1.x, which is long end of life."; # added 2023-07-26
   django_contrib_comments = django-contrib-comments; # added 2023-07-25
   django-crispy-bootstrap3 = crispy-bootstrap3; # added 2025-06-11
+  django-crispy-bootstrap4 = crispy-bootstrap4; # added 2025-06-11
   django-crontab = throw "django-crontabe has been removed beacause it is unmaintained since 2018"; # added 2024-08-21
   django-discover-runner = throw "django-discover-runner was removed because it is no longer maintained."; # added 2022-11-21
   django_environ = django-environ; # added 2021-12-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2132524dceb3..c933d9b0ebd1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2951,6 +2951,8 @@ self: super: with self; {
 
   crispy-bootstrap3 = callPackage ../development/python-modules/crispy-bootstrap3 { };
 
+  crispy-bootstrap4 = callPackage ../development/python-modules/crispy-bootstrap4 { };
+
   crochet = callPackage ../development/python-modules/crochet { };
 
   crocoddyl = toPythonModule (
@@ -3705,8 +3707,6 @@ self: super: with self; {
 
   django-countries = callPackage ../development/python-modules/django-countries { };
 
-  django-crispy-bootstrap4 = callPackage ../development/python-modules/django-crispy-bootstrap4 { };
-
   django-crispy-bootstrap5 = callPackage ../development/python-modules/django-crispy-bootstrap5 { };
 
   django-crispy-forms = callPackage ../development/python-modules/django-crispy-forms { };
