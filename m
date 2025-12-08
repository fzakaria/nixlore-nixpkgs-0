From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.django-tasks: provide redis for tests
Date: Mon, 08 Dec 2025 00:11:55 +0000
Message-ID: <468833.patch.e5b9d917f218@nixpkgs.nixlore.dev>
In-Reply-To: <468833@nixpkgs.nixlore.dev>
References: <468833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468833/commits/e5b9d917f2186904fecf97962bc6ac9b6592bc07
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-tasks/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-tasks/default.nix b/pkgs/development/python-modules/django-tasks/default.nix
index e8d556f773b4..415108364e3d 100644
--- a/pkgs/development/python-modules/django-tasks/default.nix
+++ b/pkgs/development/python-modules/django-tasks/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
@@ -13,6 +14,7 @@
   fakeredis,
   pytestCheckHook,
   pytest-django,
+  redisTestHook,
 }:
 
 buildPythonPackage rec {
@@ -48,12 +50,16 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "django_tasks" ];
 
+  # redis hook does not support darwin
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   nativeCheckInputs = [
-    dj-database-url
     django-rq
+    dj-database-url
     fakeredis
     pytestCheckHook
     pytest-django
+    redisTestHook
   ];
 
   disabledTests = [
