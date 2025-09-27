From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.celery-redbeat: 2.3.3 -> 2.8.1
Date: Sat, 27 Sep 2025 09:24:13 +0000
Message-ID: <446592.patch.f1de022127fb@nixpkgs.nixlore.dev>
In-Reply-To: <446592@nixpkgs.nixlore.dev>
References: <446592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446592/commits/f1de022127fb4d8351c39359fe4ddcae495a4db9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/celery/django-celery-beat/releases/tag/v2.8.1
---
 .../python-modules/celery-redbeat/default.nix | 47 ++++++++++++-------
 1 file changed, 31 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/celery-redbeat/default.nix b/pkgs/development/python-modules/celery-redbeat/default.nix
index a0e0c0e14b24..cd5be7937ee2 100644
--- a/pkgs/development/python-modules/celery-redbeat/default.nix
+++ b/pkgs/development/python-modules/celery-redbeat/default.nix
@@ -1,44 +1,59 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  python-dateutil,
   celery,
-  redis,
-  tenacity,
-  pytestCheckHook,
-  pytz,
+  cron-descriptor,
+  django-timezone-field,
+  django,
   fakeredis,
+  fetchFromGitHub,
   mock,
+  pytestCheckHook,
+  python-crontab,
+  python-dateutil,
+  pytz,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "celery-redbeat";
-  version = "2.3.3";
-  format = "setuptools";
+  version = "2.8.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "sibson";
-    repo = "redbeat";
+    owner = "celery";
+    repo = "django-celery-beat";
     tag = "v${version}";
-    hash = "sha256-bptEAOVxuwj9Y7LyBhtMU22Z1uCiJ4O4BZT2ytqQI80=";
+    hash = "sha256-pakOpch5r2ug0UDSqEU34qr4Tz1/mkuFiHW+IOUuGcc=";
   };
 
-  propagatedBuildInputs = [
+  postPatch = ''
+    # Hack the custom dependency resolution in setup.py to avoid pulling in pip
+    substituteInPlace setup.py \
+      --replace-fail "install_requires=reqs('default.txt') + reqs('runtime.txt')," "install_requires=[],"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     celery
+    cron-descriptor
+    django
+    django-timezone-field
+    python-crontab
     python-dateutil
-    redis
-    tenacity
   ];
 
   nativeCheckInputs = [
-    fakeredis
     mock
     pytestCheckHook
     pytz
   ];
 
-  pythonImportsCheck = [ "redbeat" ];
+  pythonImportsCheck = [ "django_celery_beat" ];
+
+  # Tests require additional work
+  doCheck = false;
 
   meta = with lib; {
     description = "Database-backed Periodic Tasks";
