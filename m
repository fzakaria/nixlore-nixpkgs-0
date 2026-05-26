From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-prometheus: 2.4.1 -> 2.5.0
Date: Tue, 26 May 2026 22:45:58 +0000
Message-ID: <524620.patch.feeb357aa104@nixpkgs.nixlore.dev>
In-Reply-To: <524620@nixpkgs.nixlore.dev>
References: <524620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524620/commits/feeb357aa1041f9b1b713abee25677eb80c45a3c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/django-commons/django-prometheus/releases/tag/v2.5.0
---
 .../django-prometheus/default.nix             | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/django-prometheus/default.nix b/pkgs/development/python-modules/django-prometheus/default.nix
index b2526d41c4ad..07eebf02ed58 100644
--- a/pkgs/development/python-modules/django-prometheus/default.nix
+++ b/pkgs/development/python-modules/django-prometheus/default.nix
@@ -3,21 +3,23 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  django,
   prometheus-client,
+  psycopg,
   pytest-django,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "django-prometheus";
-  version = "2.4.1";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-commons";
     repo = "django-prometheus";
-    tag = "v${version}";
-    hash = "sha256-Bf1JSh9ibiPOa252IPld1FvHTPbCsB/amtlQdRQwoWY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ghY8eznPbkK7/jaeTAG3v5CD4ZZbFNNWSfjBNfuHBTo=";
   };
 
   postPatch = ''
@@ -34,20 +36,24 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [ prometheus-client ];
+  dependencies = [
+    django
+    prometheus-client
+  ];
 
   pythonImportsCheck = [ "django_prometheus" ];
 
   nativeCheckInputs = [
-    pytest-django
+    psycopg
     pytestCheckHook
+    pytest-django
   ];
 
   meta = {
-    changelog = "https://github.com/django-commons/django-prometheus/releases/tag/v${version}";
+    changelog = "https://github.com/django-commons/django-prometheus/releases/tag/${finalAttrs.src.tag}";
     description = "Django middlewares to monitor your application with Prometheus.io";
     homepage = "https://github.com/django-commons/django-prometheus";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})
