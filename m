From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-celery-beat: cleanup
Date: Sat, 20 Dec 2025 10:01:17 +0000
Message-ID: <472657.patch.0707070b1869@nixpkgs.nixlore.dev>
In-Reply-To: <472657@nixpkgs.nixlore.dev>
References: <472657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472657/commits/0707070b1869349ae773aad39a1667675d5371a0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-celery-beat/default.nix            | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/django-celery-beat/default.nix b/pkgs/development/python-modules/django-celery-beat/default.nix
index bdccdae03418..1ea5bb74c848 100644
--- a/pkgs/development/python-modules/django-celery-beat/default.nix
+++ b/pkgs/development/python-modules/django-celery-beat/default.nix
@@ -1,18 +1,23 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   celery,
   cron-descriptor,
   django-timezone-field,
+  python-crontab,
+  tzdata,
+
+  # tests
   ephem,
-  fetchFromGitHub,
   pytest-django,
   pytest-timeout,
   pytestCheckHook,
-  python-crontab,
-  pythonOlder,
-  setuptools,
-  tzdata,
 }:
 
 buildPythonPackage rec {
@@ -20,8 +25,6 @@ buildPythonPackage rec {
   version = "2.8.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "celery";
     repo = "django-celery-beat";
@@ -34,17 +37,17 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    cron-descriptor
-    python-crontab
     celery
+    cron-descriptor
     django-timezone-field
+    python-crontab
     tzdata
   ];
 
   nativeCheckInputs = [
     ephem
-    pytest-timeout
     pytest-django
+    pytest-timeout
     pytestCheckHook
   ];
 
