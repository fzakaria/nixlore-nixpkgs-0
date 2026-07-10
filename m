From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] python3Packages.django-filter: add optional-dependencies for drf
Date: Fri, 10 Jul 2026 13:54:37 +0000
Message-ID: <540351.patch.d1d238c52f5c@nixpkgs.nixlore.dev>
In-Reply-To: <540351@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351/commits/d1d238c52f5c1f7ea9cb42562e66b524ef095816
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-filter/default.nix      | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
index f64d8b5b2080..c75a0002571a 100644
--- a/pkgs/development/python-modules/django-filter/default.nix
+++ b/pkgs/development/python-modules/django-filter/default.nix
@@ -10,15 +10,16 @@
   pytz,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "django-filter";
   version = "26.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "carltongibson";
     repo = "django-filter";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-Sls/imzl2dzUfVcJTUqpCQTDRH9H09uxx27TnU0R0WI=";
   };
 
@@ -26,22 +27,24 @@ buildPythonPackage rec {
 
   dependencies = [ django ];
 
+  optional-dependencies.drf = [ djangorestframework ];
+
   pythonImportsCheck = [ "django_filters" ];
 
   nativeCheckInputs = [
-    djangorestframework
     pytestCheckHook
     pytest-django
     pytz
-  ];
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   env.DJANGO_SETTINGS_MODULE = "tests.settings";
 
   meta = {
     description = "Reusable Django application for allowing users to filter querysets dynamically";
     homepage = "https://github.com/carltongibson/django-filter";
-    changelog = "https://github.com/carltongibson/django-filter/blob/${version}/CHANGES.rst";
+    changelog = "https://github.com/carltongibson/django-filter/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
