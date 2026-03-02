From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.django-modelsearch: 1.1.1 -> 1.2.0
Date: Mon, 02 Mar 2026 13:59:25 +0000
Message-ID: <495843.patch.524c88a1e156@nixpkgs.nixlore.dev>
In-Reply-To: <495843@nixpkgs.nixlore.dev>
References: <495843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495843/commits/524c88a1e1566b587da3077f4318117af5fa7369
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wagtail/django-modelsearch/releases/tag/v1.2.0

Move to finalAttrs, enable the test suite.
---
 .../django-modelsearch/default.nix            | 36 ++++++++++++-------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/django-modelsearch/default.nix b/pkgs/development/python-modules/django-modelsearch/default.nix
index 73fd60e8d7be..142199c417d3 100644
--- a/pkgs/development/python-modules/django-modelsearch/default.nix
+++ b/pkgs/development/python-modules/django-modelsearch/default.nix
@@ -11,21 +11,24 @@
   django-tasks,
 
   # tests
-  pytest-django,
-  pytestCheckHook,
   django-modelcluster,
+  django-taggit,
+  dj-database-url,
+  psycopg,
+  pytestCheckHook,
+  pytest-django,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "modelsearch";
-  version = "1.1.1";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wagtail";
     repo = "django-modelsearch";
-    tag = "v${version}";
-    hash = "sha256-tjwVepI9mdrMbTtxfe6yNUrSHWKndGxv2lJ8AfyNcr0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zmurjjiJO6A/9XuGsGQcBWRX4NW9xVCFkCVRUk0Ziro=";
   };
 
   build-system = [
@@ -34,21 +37,30 @@ buildPythonPackage rec {
 
   dependencies = [
     django
-    django-modelcluster
     django-tasks
   ];
 
   pythonImportsCheck = [ "modelsearch" ];
 
-  # django.core.exceptions.ImproperlyConfigured: Requested setting INSTALLED_APPS, but settings are not configured.
-  # You must either define the environment variable DJANGO_SETTINGS_MODULE or call settings.configure() before accessing settings.
-  doCheck = false;
+  nativeCheckInputs = [
+    dj-database-url
+    psycopg
+    django-modelcluster
+    django-taggit
+    pytest-django
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=modelsearch.test.settings
+    export SEARCH_BACKEND=db
+  '';
 
   meta = {
     description = "Index Django Models with Elasticsearch or OpenSearch and query them with the ORM";
     homepage = "https://github.com/wagtail/django-modelsearch";
-    changelog = "https://github.com/wagtail/django-modelsearch/releases/tag/${src.tag}";
+    changelog = "https://github.com/wagtail/django-modelsearch/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
