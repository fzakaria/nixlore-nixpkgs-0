From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] python3Packages.django-xforwardedfor-middleware: drop
Date: Mon, 16 Mar 2026 04:12:21 +0000
Message-ID: <500291.patch.79caf2a06c6d@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291/commits/79caf2a06c6d42019340e908369a28be238b6dda
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 33 -------------------
 pkgs/top-level/python-packages.nix            |  4 ---
 2 files changed, 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/django-xforwardedfor-middleware/default.nix

diff --git a/pkgs/development/python-modules/django-xforwardedfor-middleware/default.nix b/pkgs/development/python-modules/django-xforwardedfor-middleware/default.nix
deleted file mode 100644
index e6806a4d28f2..000000000000
--- a/pkgs/development/python-modules/django-xforwardedfor-middleware/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  buildPythonPackage,
-  django,
-  fetchFromGitHub,
-  lib,
-  setuptools,
-}:
-buildPythonPackage rec {
-  pname = "django-xforwardedfor-middleware";
-  version = "2.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "allo-";
-    repo = "django-xforwardedfor-middleware";
-    tag = "v${version}";
-    hash = "sha256-dDXSb17kXOSeIgY6wid1QFHhUjrapasWgCEb/El51eA=";
-  };
-
-  dependencies = [
-    django
-  ];
-
-  build-system = [ setuptools ];
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Use the X-Forwarded-For header to get the real ip of a request";
-    homepage = "https://github.com/allo-/django-xforwardedfor-middleware";
-    license = licenses.publicDomain;
-    maintainers = with maintainers; [ kurogeek ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4b0f0802a567..923ab072c4db 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4428,10 +4428,6 @@ self: super: with self; {
 
   django-widget-tweaks = callPackage ../development/python-modules/django-widget-tweaks { };
 
-  django-xforwardedfor-middleware =
-    callPackage ../development/python-modules/django-xforwardedfor-middleware
-      { };
-
   # LTS in extended support phase
   django_4 = callPackage ../development/python-modules/django/4.nix { };
 
