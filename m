From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] weblate: 5.14.3 -> 5.15.1
Date: Tue, 30 Dec 2025 12:51:47 +0000
Message-ID: <475302.patch.420a756a0632@nixpkgs.nixlore.dev>
In-Reply-To: <475302@nixpkgs.nixlore.dev>
References: <475302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475302/commits/420a756a0632c900de7cab02b812397e95bebddb
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-67492, CVE-2025-64725, CVE-2025-67715, CVE-2025-68398
and CVE-2025-68279.

Changes:
https://github.com/WeblateOrg/weblate/releases/tag/weblate-5.15.1
https://github.com/WeblateOrg/weblate/releases/tag/weblate-5.15.0
(cherry picked from commit 9041a48e8b6563cd302626558304ac60e901e9fb)
---
 pkgs/by-name/we/weblate/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index f2625af2956f..9e9a45612d0c 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -23,7 +23,7 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "weblate";
-  version = "5.14.3";
+  version = "5.15.1";
 
   pyproject = true;
 
@@ -36,7 +36,7 @@ python.pkgs.buildPythonApplication rec {
     owner = "WeblateOrg";
     repo = "weblate";
     tag = "weblate-${version}";
-    hash = "sha256-DwoJ24yGLJt+bItN/9SW0ruf+Lz3A9JxvD4QjlKaqzw=";
+    hash = "sha256-9k6H9/XW7vbXix+zadxHCNl9UJ3yE1ONa/+VRvIGk28=";
   };
 
   build-system = with python.pkgs; [ setuptools ];
@@ -65,6 +65,9 @@ python.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "certifi"
+    "cyrtranslit"
+    "django-appconf"
+    "urllib3"
   ];
 
   dependencies =
@@ -77,6 +80,7 @@ python.pkgs.buildPythonApplication rec {
       celery
       certifi
       charset-normalizer
+      confusable-homoglyphs
       crispy-bootstrap3
       crispy-bootstrap5
       cryptography
@@ -101,6 +105,7 @@ python.pkgs.buildPythonApplication rec {
       docutils
       drf-spectacular
       drf-standardized-errors
+      fedora-messaging
       filelock
       fluent-syntax
       gitpython
@@ -115,6 +120,7 @@ python.pkgs.buildPythonApplication rec {
       packaging
       phply
       pillow
+      pyaskalono
       pycairo
       pygments
       pygobject3
@@ -130,7 +136,6 @@ python.pkgs.buildPythonApplication rec {
       siphashc
       social-auth-app-django
       social-auth-core
-      standardwebhooks
       tesserocr
       translate-toolkit
       translation-finder
@@ -142,7 +147,10 @@ python.pkgs.buildPythonApplication rec {
     ++ django.optional-dependencies.argon2
     ++ celery.optional-dependencies.redis
     ++ drf-spectacular.optional-dependencies.sidecar
-    ++ drf-standardized-errors.optional-dependencies.openapi;
+    ++ drf-standardized-errors.optional-dependencies.openapi
+    ++ translate-toolkit.optional-dependencies.toml
+    ++ urllib3.optional-dependencies.brotli
+    ++ urllib3.optional-dependencies.zstd;
 
   optional-dependencies = {
     postgres = with python.pkgs; [ psycopg ];
