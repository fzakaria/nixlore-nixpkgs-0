From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python3Packages.cripsy-bootstrap3: rename from django-crispy-bootstrap3
Date: Sun, 10 Aug 2025 09:45:14 +0000
Message-ID: <432476.patch.0edba32c84d1@nixpkgs.nixlore.dev>
In-Reply-To: <432476@nixpkgs.nixlore.dev>
References: <432476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432476/commits/0edba32c84d10b062fdbd09cd56109b56b062202
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The former is what the package is called on PyPI.

(cherry picked from commit 58996511f655c52d5f6c3cb990ce32b55dfd9922)
---
 pkgs/by-name/we/weblate/package.nix           |  2 +-
 .../crispy-bootstrap3/default.nix             | 45 +++++++++++++++++++
 .../django-crispy-bootstrap3/default.nix      | 45 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 49 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/development/python-modules/crispy-bootstrap3/default.nix
 delete mode 100644 pkgs/development/python-modules/django-crispy-bootstrap3/default.nix

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 1b670e1fd39d..18b6fda575ad 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -81,7 +81,7 @@ python.pkgs.buildPythonApplication rec {
       celery
       certifi
       charset-normalizer
-      django-crispy-bootstrap3
+      crispy-bootstrap3
       cryptography
       cssselect
       cython
diff --git a/pkgs/development/python-modules/crispy-bootstrap3/default.nix b/pkgs/development/python-modules/crispy-bootstrap3/default.nix
new file mode 100644
index 000000000000..f7f09e8e6962
--- /dev/null
+++ b/pkgs/development/python-modules/crispy-bootstrap3/default.nix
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
+  pname = "crispy-bootstrap3";
+  version = "2024.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "django-crispy-forms";
+    repo = "crispy-bootstrap3";
+    tag = version;
+    hash = "sha256-w5CGWf14Wa8hndpk5r4hlz6gGykvRL+1AhA5Pz5Ejtk=";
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
+  pythonImportsCheck = [ "crispy_bootstrap3" ];
+
+  meta = with lib; {
+    description = "Bootstrap 3 template pack for django-crispy-forms";
+    homepage = "https://github.com/django-crispy-forms/crispy-bootstrap3";
+    changelog = "https://github.com/django-crispy-forms/crispy-bootstrap3/blob/${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ erictapen ];
+  };
+}
diff --git a/pkgs/development/python-modules/django-crispy-bootstrap3/default.nix b/pkgs/development/python-modules/django-crispy-bootstrap3/default.nix
deleted file mode 100644
index b3ccbcac96cd..000000000000
--- a/pkgs/development/python-modules/django-crispy-bootstrap3/default.nix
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
-  pname = "django-crispy-bootstrap3";
-  version = "2024.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "django-crispy-forms";
-    repo = "crispy-bootstrap3";
-    tag = version;
-    hash = "sha256-w5CGWf14Wa8hndpk5r4hlz6gGykvRL+1AhA5Pz5Ejtk=";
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
-  pythonImportsCheck = [ "crispy_bootstrap3" ];
-
-  meta = with lib; {
-    description = "Bootstrap 3 template pack for django-crispy-forms";
-    homepage = "https://github.com/django-crispy-forms/crispy-bootstrap3";
-    changelog = "https://github.com/django-crispy-forms/crispy-bootstrap3/blob/${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ erictapen ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index bc93e38493d3..4d92f72513a3 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -196,6 +196,7 @@ mapAliases ({
   django_compat = django-compat; # added 2023-07-25
   django-compat = throw "django-compat has been removed. It provided forward/backport compat for django 1.x, which is long end of life."; # added 2023-07-26
   django_contrib_comments = django-contrib-comments; # added 2023-07-25
+  django-crispy-bootstrap3 = crispy-bootstrap3; # added 2025-06-11
   django-crontab = throw "django-crontabe has been removed beacause it is unmaintained since 2018"; # added 2024-08-21
   django-discover-runner = throw "django-discover-runner was removed because it is no longer maintained."; # added 2022-11-21
   django_environ = django-environ; # added 2021-12-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 840127c1e0e9..2132524dceb3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2949,6 +2949,8 @@ self: super: with self; {
 
   credstash = callPackage ../development/python-modules/credstash { };
 
+  crispy-bootstrap3 = callPackage ../development/python-modules/crispy-bootstrap3 { };
+
   crochet = callPackage ../development/python-modules/crochet { };
 
   crocoddyl = toPythonModule (
@@ -3703,8 +3705,6 @@ self: super: with self; {
 
   django-countries = callPackage ../development/python-modules/django-countries { };
 
-  django-crispy-bootstrap3 = callPackage ../development/python-modules/django-crispy-bootstrap3 { };
-
   django-crispy-bootstrap4 = callPackage ../development/python-modules/django-crispy-bootstrap4 { };
 
   django-crispy-bootstrap5 = callPackage ../development/python-modules/django-crispy-bootstrap5 { };
