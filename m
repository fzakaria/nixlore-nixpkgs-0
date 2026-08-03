From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.celery-redbeat: 2.9.0 -> 2.4.2
Date: Mon, 03 Aug 2026 06:37:19 +0000
Message-ID: <548699.patch.860b874a492a@nixpkgs.nixlore.dev>
In-Reply-To: <548699@nixpkgs.nixlore.dev>
References: <548699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548699/commits/860b874a492a041cfb95a1acddb9a9b8868dd70a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source from django-celery-beat was used
---
 .../python-modules/celery-redbeat/default.nix | 48 +++++++------------
 1 file changed, 18 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/celery-redbeat/default.nix b/pkgs/development/python-modules/celery-redbeat/default.nix
index e8271e625051..a136f85cac8b 100644
--- a/pkgs/development/python-modules/celery-redbeat/default.nix
+++ b/pkgs/development/python-modules/celery-redbeat/default.nix
@@ -2,64 +2,52 @@
   lib,
   buildPythonPackage,
   celery,
-  cron-descriptor,
-  django-timezone-field,
-  django,
   fakeredis,
   fetchFromGitHub,
-  mock,
   pytestCheckHook,
-  python-crontab,
   python-dateutil,
+  pbr,
+  redis,
   pytz,
-  setuptools,
+  tenacity,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "celery-redbeat";
-  version = "2.9.0";
+  version = "2.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "celery";
-    repo = "django-celery-beat";
-    tag = "v${version}";
-    hash = "sha256-UGKMSXB+Hg865sAk5ePc/noO3eNTr7b3pp7tvNvn1T8=";
+    owner = "sibson";
+    repo = "redbeat";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dva4th7CAvVKA8UeIQdFsDd5xOFxsluVYDzvn5Y5Pi4=";
   };
 
-  postPatch = ''
-    # Hack the custom dependency resolution in setup.py to avoid pulling in pip
-    substituteInPlace setup.py \
-      --replace-fail "install_requires=reqs('default.txt') + reqs('runtime.txt')," "install_requires=[],"
-  '';
+  build-system = [ pbr ];
 
-  build-system = [ setuptools ];
+  env.PBR_VERSION = finalAttrs.version;
 
   dependencies = [
     celery
-    cron-descriptor
-    django
-    django-timezone-field
-    python-crontab
     python-dateutil
+    redis
+    tenacity
   ];
 
   nativeCheckInputs = [
-    mock
+    fakeredis
     pytestCheckHook
     pytz
   ];
 
-  pythonImportsCheck = [ "django_celery_beat" ];
-
-  # Tests require additional work
-  doCheck = false;
+  pythonImportsCheck = [ "redbeat" ];
 
   meta = {
     description = "Database-backed Periodic Tasks";
-    homepage = "https://github.com/celery/django-celery-beat";
-    changelog = "https://github.com/celery/django-celery-beat/releases/tag/${src.tag}";
+    homepage = "https://github.com/sibson/redbeat";
+    changelog = "https://github.com/sibson/redbeat/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ onny ];
   };
-}
+})
