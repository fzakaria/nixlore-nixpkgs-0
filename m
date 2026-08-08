From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] python3Packages.django-async-backend: 6.0.7 -> 6.1.2
Date: Sat, 08 Aug 2026 22:40:08 +0000
Message-ID: <550626.patch.d93afa1b7628@nixpkgs.nixlore.dev>
In-Reply-To: <550626@nixpkgs.nixlore.dev>
References: <550626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550626/commits/d93afa1b7628c5b421e7b28ce678c82f80a3b9c7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow pytest-django is not running migration and causing some test failures.

The package can be build with glitchtip.python.pkgs.django-async-backend

Diff: https://github.com/Arfey/django-async-backend/compare/v6.0.7...v6.1.2
Changelog: https://github.com/Arfey/django-async-backend/releases/tag/v6.0.8
Changelog: https://github.com/Arfey/django-async-backend/releases/tag/v6.0.9
Changelog: https://github.com/Arfey/django-async-backend/releases/tag/v6.1.0
Changelog: https://github.com/Arfey/django-async-backend/releases/tag/v6.1.1
Changelog: https://github.com/Arfey/django-async-backend/releases/tag/v6.1.2
---
 .../django-async-backend/default.nix          | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/django-async-backend/default.nix b/pkgs/development/python-modules/django-async-backend/default.nix
index 404ecff96939..63d8fd4ee26f 100644
--- a/pkgs/development/python-modules/django-async-backend/default.nix
+++ b/pkgs/development/python-modules/django-async-backend/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   django,
   fetchFromGitHub,
+  libcst,
   poetry-core,
   postgresql,
   postgresqlTestHook,
@@ -14,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "django-async-backend";
-  version = "6.0.7";
+  version = "6.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Arfey";
     repo = "django-async-backend";
     tag = "v${version}";
-    hash = "sha256-4zaXPfHIE9RwkSbHPt1DHFInn8LP+JXiBiMJYkZeR6M=";
+    hash = "sha256-pfcqTtyV37bZFSZaRcFIt9cgR8XZ7PDijVC18lMziRU=";
   };
 
   postPatch = ''
@@ -47,24 +48,26 @@ buildPythonPackage rec {
     PGUSER = "postgres";
   };
 
-  preCheck = ''
-    export PYTHONPATH=$PYTHONPATH:$PWD/tests
+  checkPhase = ''
+    runHook preCheck
+
+    cd tests/
+    python manage.py test
+
+    runHook postCheck
   '';
 
   nativeCheckInputs = [
     django # must come first as vtasks only works with django 6
 
+    libcst
     postgresql
     postgresqlTestHook
     psycopg-pool
-    pytest-django
-    pytestCheckHook
   ];
 
-  pytestFlags = [ "./tests" ];
-
   meta = {
-    description = "Django extension providing async capabilities for database and other components";
+    description = "True async Django ORM and PostgreSQL backend with connection pooling and async transactions";
     homepage = "https://github.com/Arfey/django-async-backend";
     changelog = "https://github.com/Arfey/django-async-backend/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
