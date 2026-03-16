From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] python3Packages.django-money: drop
Date: Mon, 16 Mar 2026 04:12:15 +0000
Message-ID: <500291.patch.0810d732fefb@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291/commits/0810d732fefb2b94a00cf86be8008d5e9d2e1c3b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-money/default.nix   | 52 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 54 deletions(-)
 delete mode 100644 pkgs/development/python-modules/django-money/default.nix

diff --git a/pkgs/development/python-modules/django-money/default.nix b/pkgs/development/python-modules/django-money/default.nix
deleted file mode 100644
index 698cab66fe54..000000000000
--- a/pkgs/development/python-modules/django-money/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  fetchFromGitHub,
-  buildPythonPackage,
-  setuptools,
-  lib,
-  django,
-  py-moneyed,
-  certifi,
-  pytestCheckHook,
-  pytest-django,
-  pytest-cov,
-}:
-buildPythonPackage rec {
-  pname = "django-money";
-  version = "3.6.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "django-money";
-    repo = "django-money";
-    tag = version;
-    hash = "sha256-VxAKTtrbDMRhiLxqjVYt7pLGl0sy9F1iwswP/hxQ01k=";
-  };
-
-  dependencies = [
-    django
-    certifi
-    py-moneyed
-  ];
-
-  build-system = [ setuptools ];
-  doCheck = true;
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-django
-    pytest-cov
-  ];
-  pythonImportsCheck = [ "djmoney" ];
-
-  # avoid tests which import mixer, an abandoned library
-  disabledTests = [
-    "test_mixer_blend"
-  ];
-
-  meta = with lib; {
-    description = "Money fields for Django forms and models.";
-    homepage = "https://github.com/django-money/django-money";
-    changelog = "https://github.com/django-money/django-money/releases/tag/${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ kurogeek ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 893d2b7551f1..92ae7c81f55a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4266,8 +4266,6 @@ self: super: with self; {
 
   django-modeltranslation = callPackage ../development/python-modules/django-modeltranslation { };
 
-  django-money = callPackage ../development/python-modules/django-money { };
-
   django-mptt = callPackage ../development/python-modules/django-mptt { };
 
   django-multiselectfield = callPackage ../development/python-modules/django-multiselectfield { };
