From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] python3Packages.django-sslserver: drop
Date: Mon, 16 Mar 2026 04:12:17 +0000
Message-ID: <500291.patch.8c6605430fe5@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291/commits/8c6605430fe5eda87b803f475ba3ae61aadade06
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-sslserver/default.nix              | 34 -------------------
 pkgs/top-level/python-packages.nix            |  2 --
 2 files changed, 36 deletions(-)
 delete mode 100644 pkgs/development/python-modules/django-sslserver/default.nix

diff --git a/pkgs/development/python-modules/django-sslserver/default.nix b/pkgs/development/python-modules/django-sslserver/default.nix
deleted file mode 100644
index 0077fafee8ab..000000000000
--- a/pkgs/development/python-modules/django-sslserver/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  buildPythonPackage,
-  django,
-  lib,
-  fetchurl,
-  setuptools-scm,
-  pythonOlder,
-}:
-buildPythonPackage {
-  pname = "django-sslserver";
-  version = "0.22";
-  format = "wheel";
-
-  src = fetchurl {
-    url = "https://files.pythonhosted.org/packages/6f/97/e4011f3944f83a7d2aaaf893c3689ad70e8d2ae46fb6e14fd0e3b0c6ce0b/django_sslserver-0.22-py3-none-any.whl";
-    hash = "sha256-xZijY9LM3CQhwI3bPYsJc/gOjkejpbdOSiiW8hwpR8U=";
-  };
-
-  disabled = pythonOlder "3.4";
-
-  dependencies = [
-    django
-  ];
-
-  build-system = [ setuptools-scm ];
-  doCheck = true;
-
-  meta = with lib; {
-    description = "A SSL-enabled development server for Django";
-    homepage = "https://github.com/teddziuba/django-sslserver";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kurogeek ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b9797654ede5..9c5e7da2bb30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4376,8 +4376,6 @@ self: super: with self; {
 
   django-sql-utils = callPackage ../development/python-modules/django-sql-utils { };
 
-  django-sslserver = callPackage ../development/python-modules/django-sslserver { };
-
   django-statici18n = callPackage ../development/python-modules/django-statici18n { };
 
   django-stdimage = callPackage ../development/python-modules/django-stdimage {
