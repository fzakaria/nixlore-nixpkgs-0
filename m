From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.django-oauth-toolkit: 3.3.0 -> 3.4.1
Date: Fri, 21 Aug 2026 15:34:06 +0000
Message-ID: <555105.patch.319a74d09f06@nixpkgs.nixlore.dev>
In-Reply-To: <555105@nixpkgs.nixlore.dev>
References: <555105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555105/commits/319a74d09f0617f8c68f367ecdd8969c01b74b7c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jazzband/django-oauth-toolkit/compare/3.3.0...3.4.1

Changelog: https://github.com/jazzband/django-oauth-toolkit/blob/3.4.1/CHANGELOG.md
---
 .../django-oauth-toolkit/default.nix              | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/django-oauth-toolkit/default.nix b/pkgs/development/python-modules/django-oauth-toolkit/default.nix
index 15a1b066e5e2..51ad16e5c39b 100644
--- a/pkgs/development/python-modules/django-oauth-toolkit/default.nix
+++ b/pkgs/development/python-modules/django-oauth-toolkit/default.nix
@@ -7,27 +7,30 @@
   # propagates
   django,
   jwcrypto,
-  requests,
   oauthlib,
+  requests,
+  urllib3,
 
   # tests
+  django-ninja,
   djangorestframework,
   pytest-cov-stub,
   pytest-django,
   pytest-mock,
+  pytest-xdist,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "django-oauth-toolkit";
-  version = "3.3.0";
+  version = "3.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "django-oauth-toolkit";
     tag = finalAttrs.version;
-    hash = "sha256-eRQzAFUvSgoDiP7LW/+hMrNxHuXVxY+wc/E3VU/zeXo=";
+    hash = "sha256-UsnfGOyVk5w0grG6cTgMmfo+HyrZtsER338YobLyk08=";
   };
 
   build-system = [ setuptools ];
@@ -37,20 +40,20 @@ buildPythonPackage (finalAttrs: {
     jwcrypto
     oauthlib
     requests
+    urllib3
   ];
 
   preCheck = ''
     export DJANGO_SETTINGS_MODULE=tests.settings
   '';
 
-  # xdist is disabled right now because it can cause race conditions on high core machines
-  # https://github.com/jazzband/django-oauth-toolkit/issues/1300
   nativeCheckInputs = [
+    django-ninja
     djangorestframework
     pytest-cov-stub
     pytest-django
-    # pytest-xdist
     pytest-mock
+    pytest-xdist
     pytestCheckHook
   ];
 
