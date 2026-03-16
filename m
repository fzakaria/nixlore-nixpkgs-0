From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] python3Packages.django-markdownify: drop
Date: Mon, 16 Mar 2026 04:12:14 +0000
Message-ID: <500291.patch.fe5521b728b4@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291/commits/fe5521b728b415e911d315e1454a61348a7d948c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-markdownify/default.nix            | 53 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 55 deletions(-)
 delete mode 100644 pkgs/development/python-modules/django-markdownify/default.nix

diff --git a/pkgs/development/python-modules/django-markdownify/default.nix b/pkgs/development/python-modules/django-markdownify/default.nix
deleted file mode 100644
index 5adb99e29c1f..000000000000
--- a/pkgs/development/python-modules/django-markdownify/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  buildPythonPackage,
-  django,
-  fetchFromGitHub,
-  lib,
-  pytest-django,
-  pytestCheckHook,
-  setuptools,
-  markdown,
-  bleach,
-  tinycss2,
-}:
-buildPythonPackage rec {
-  pname = "django-markdownify";
-  version = "0.9.6";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "erwinmatijsen";
-    repo = "django-markdownify";
-    tag = version;
-    hash = "sha256-L/N0jjxBz7aQletOg+qairgq4utifPz4oqjT9AcljLI=";
-  };
-
-  dependencies = [
-    django
-    markdown
-    bleach
-  ];
-
-  build-system = [ setuptools ];
-  doCheck = true;
-  preCheck = ''
-    export DJANGO_SETTINGS_MODULE=markdownify.checks
-  '';
-  nativeCheckInputs = [
-    tinycss2
-    pytest-django
-    pytestCheckHook
-  ];
-  pythonImportsCheck = [ "markdownify" ];
-  disabledTests = [
-    # Test settings didn't setup DjangoTemplates
-    "test_markdownify_nodelist"
-  ];
-
-  meta = with lib; {
-    description = "Markdown template filter for Django";
-    homepage = "https://github.com/erwinmatijsen/django-markdownify";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kurogeek ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 023e3bc066a8..893d2b7551f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4248,8 +4248,6 @@ self: super: with self; {
 
   django-maintenance-mode = callPackage ../development/python-modules/django-maintenance-mode { };
 
-  django-markdownify = callPackage ../development/python-modules/django-markdownify { };
-
   django-markdownx = callPackage ../development/python-modules/django-markdownx { };
 
   django-markup = callPackage ../development/python-modules/django-markup { };
