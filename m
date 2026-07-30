From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.django-redis: 6.0.0 -> 7.0.0
Date: Thu, 30 Jul 2026 21:39:04 +0000
Message-ID: <547559.patch.2ed9a652ccf9@nixpkgs.nixlore.dev>
In-Reply-To: <547559@nixpkgs.nixlore.dev>
References: <547559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547559/commits/2ed9a652ccf927083397c96d9f56709f1f917d17
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jazzband/django-redis/releases/tag/7.0.0
---
 .../python-modules/django-redis/default.nix   | 28 ++++++++-----------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/django-redis/default.nix b/pkgs/development/python-modules/django-redis/default.nix
index f5c544109669..e25cea8f23b9 100644
--- a/pkgs/development/python-modules/django-redis/default.nix
+++ b/pkgs/development/python-modules/django-redis/default.nix
@@ -16,34 +16,34 @@
   pytest-django,
   pytest-mock,
   pytest-xdist,
-  pytestCheckHook,
+  pytest8_3CheckHook,
   redisTestHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "django-redis";
-  version = "6.0.0";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "django-redis";
-    tag = version;
-    hash = "sha256-QfiyeeDQSRp/TkOun/HAQaPbIUY9yKPoOOEhKBX9Tec=";
+    tag = finalAttrs.version;
+    hash = "sha256-4YNhNsa0J1tTtaeJTHnwT8WwYs6QQuxnjVl1mAYNePI=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     django
-    lz4
-    msgpack
-    pyzstd
     redis
   ];
 
   optional-dependencies = {
     hiredis = [ redis ] ++ redis.optional-dependencies.hiredis;
+    lz4 = [ lz4 ];
+    msgpack = [ msgpack ];
+    pyzstd = [ pyzstd ];
   };
 
   pythonImportsCheck = [ "django_redis" ];
@@ -57,18 +57,14 @@ buildPythonPackage rec {
     pytest-django
     pytest-mock
     pytest-xdist
-    pytestCheckHook
+    pytest8_3CheckHook
     redisTestHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   # https://github.com/jazzband/django-redis/issues/777
   dontUsePytestXdist = true;
 
-  pytestFlags = [
-    "-Wignore::DeprecationWarning"
-  ];
-
   disabledTests = [
     # AttributeError: <asgiref.local._CVar object at 0x7ffff57ed950> object has no attribute 'default'
     "test_delete_pattern_with_settings_default_scan_count"
@@ -79,8 +75,8 @@ buildPythonPackage rec {
   meta = {
     description = "Full featured redis cache backend for Django";
     homepage = "https://github.com/jazzband/django-redis";
-    changelog = "https://github.com/jazzband/django-redis/releases/tag/${version}";
+    changelog = "https://github.com/jazzband/django-redis/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})
