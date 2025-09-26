From: "Sylvain Fankhauser" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-extensions: Fix tests on darwin
Date: Fri, 26 Sep 2025 09:53:29 +0000
Message-ID: <446293.patch.3cb7f20a22ab@nixpkgs.nixlore.dev>
In-Reply-To: <446293@nixpkgs.nixlore.dev>
References: <446293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446293/commits/3cb7f20a22abe9fd193ac89d2a69bc0526e67096
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-extensions/default.nix         | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/python-modules/django-extensions/default.nix b/pkgs/development/python-modules/django-extensions/default.nix
index 46fcb57a0da0..5fa5c8a231e8 100644
--- a/pkgs/development/python-modules/django-extensions/default.nix
+++ b/pkgs/development/python-modules/django-extensions/default.nix
@@ -15,7 +15,6 @@
   mock,
   pip,
   postgresql,
-  postgresqlTestHook,
   pygments,
   pytestCheckHook,
   pytest-cov-stub,
@@ -51,7 +50,6 @@ buildPythonPackage rec {
     mock
     pip
     postgresql
-    postgresqlTestHook
     pygments # not explicitly declared in setup.py, but some tests require it
     pytest-cov-stub
     pytest-django
@@ -61,13 +59,6 @@ buildPythonPackage rec {
     werkzeug
   ];
 
-  env = {
-    postgresqlEnableTCP = 1;
-    PGUSER = "postgres";
-    PGPASSWORD = "postgres";
-    PGDATABASE = "django_extensions_test";
-  };
-
   disabledTestPaths = [
     # https://github.com/django-extensions/django-extensions/issues/1871
     "tests/test_dumpscript.py"
