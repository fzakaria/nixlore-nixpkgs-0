From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] python3Packages.django-error-report-2: drop
Date: Mon, 16 Mar 2026 04:12:10 +0000
Message-ID: <500291.patch.91fbb32e1d07@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291/commits/91fbb32e1d0737cfb417f2840d9592e7de3efaf3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-error-report-2/default.nix         | 39 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/django-error-report-2/default.nix

diff --git a/pkgs/development/python-modules/django-error-report-2/default.nix b/pkgs/development/python-modules/django-error-report-2/default.nix
deleted file mode 100644
index be1803e3a798..000000000000
--- a/pkgs/development/python-modules/django-error-report-2/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  buildPythonPackage,
-  django,
-  fetchFromGitHub,
-  lib,
-  setuptools,
-  pythonOlder,
-}:
-buildPythonPackage rec {
-  pname = "django-error-report-2";
-  version = "0.4.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "matmair";
-    repo = "django-error-report-2";
-    tag = version;
-    hash = "sha256-ZCaslqgruJxM8345/jSlZGruM+27H9hvwL0wtPkUzc0=";
-  };
-
-  disabled = pythonOlder "3.6";
-
-  dependencies = [
-    django
-  ];
-
-  build-system = [ setuptools ];
-  # There is no tests on upstream
-  doCheck = false;
-  pythonImportsCheck = [ "error_report" ];
-
-  meta = with lib; {
-    description = "Log/View Django server errors.";
-    homepage = "https://github.com/matmair/django-error-report-2";
-    changelog = "https://github.com/matmair/django-error-report-2/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kurogeek ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e91916b918c2..2943e192c0d8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4174,8 +4174,6 @@ self: super: with self; {
 
   django-environ = callPackage ../development/python-modules/django-environ { };
 
-  django-error-report-2 = callPackage ../development/python-modules/django-error-report-2 { };
-
   django-extensions = callPackage ../development/python-modules/django-extensions { };
 
   django-filer = callPackage ../development/python-modules/django-filer { };
