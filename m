From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-rq: 3.2.2 -> 4.0.1
Date: Fri, 20 Mar 2026 09:57:40 +0000
Message-ID: <501568.patch.25c4e304fb0d@nixpkgs.nixlore.dev>
In-Reply-To: <501568@nixpkgs.nixlore.dev>
References: <501568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501568/commits/25c4e304fb0df5b44f9606b11680b4f48a7ef22d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rq/django-rq/releases/tag/v4
https://github.com/rq/django-rq/releases/tag/v4.0.1
---
 .../python-modules/django-rq/default.nix       | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/django-rq/default.nix b/pkgs/development/python-modules/django-rq/default.nix
index c78668faa22a..d68308d3fc3e 100644
--- a/pkgs/development/python-modules/django-rq/default.nix
+++ b/pkgs/development/python-modules/django-rq/default.nix
@@ -8,23 +8,22 @@
   redis,
   rq,
   prometheus-client,
-  sentry-sdk,
   pytest-django,
   pytestCheckHook,
   pyyaml,
   redisTestHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "django-rq";
-  version = "3.2.2";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rq";
     repo = "django-rq";
-    tag = "v${version}";
-    hash = "sha256-vKvEFySTgIWqe6RYnl3POtjCEbCJZsRKL2KcRs9bv30=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7V3kZVK9YsJDYrME4LHc1+U2lk1qBJU8Vza7o3JzuU0=";
   };
 
   build-system = [ hatchling ];
@@ -37,11 +36,8 @@ buildPythonPackage rec {
 
   optional-dependencies = {
     prometheus = [ prometheus-client ];
-    sentry = [ sentry-sdk ];
   };
 
-  pythonImportsCheck = [ "django_rq" ];
-
   # redis hook does not support darwin
   doCheck = !stdenv.hostPlatform.isDarwin;
 
@@ -51,7 +47,7 @@ buildPythonPackage rec {
     pyyaml
     redisTestHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.finalPackage.optional-dependencies;
 
   preCheck = ''
     export DJANGO_SETTINGS_MODULE=tests.settings
@@ -60,8 +56,8 @@ buildPythonPackage rec {
   meta = {
     description = "Simple app that provides django integration for RQ (Redis Queue)";
     homepage = "https://github.com/rq/django-rq";
-    changelog = "https://github.com/rq/django-rq/releases/tag/${src.tag}";
+    changelog = "https://github.com/rq/django-rq/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})
