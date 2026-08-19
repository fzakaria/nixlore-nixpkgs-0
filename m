From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.wagtail-localize: 1.13.1 -> 1.14.5
Date: Wed, 19 Aug 2026 21:17:51 +0000
Message-ID: <554476.patch.d1821e5fbf57@nixpkgs.nixlore.dev>
In-Reply-To: <554476@nixpkgs.nixlore.dev>
References: <554476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554476/commits/d1821e5fbf57b3fdead593709317174af208dff4
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wagtail-localize/default.nix              | 13 +++++--------
 .../wagtail-localize/failing-test.patch       | 19 -------------------
 2 files changed, 5 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/python-modules/wagtail-localize/failing-test.patch

diff --git a/pkgs/development/python-modules/wagtail-localize/default.nix b/pkgs/development/python-modules/wagtail-localize/default.nix
index b91643784af6..6aaa8ed8b104 100644
--- a/pkgs/development/python-modules/wagtail-localize/default.nix
+++ b/pkgs/development/python-modules/wagtail-localize/default.nix
@@ -26,18 +26,18 @@
 let
   pname = "wagtail-localize";
 
-  version = "1.13.1";
+  version = "1.14.5";
 
   src = fetchFromGitHub {
     repo = "wagtail-localize";
     owner = "wagtail";
     tag = "v${version}";
-    hash = "sha256-iJwX/N8/aaAjinU1htVasp88fuuZCOomVPgJ1Ymxre4=";
+    hash = "sha256-3T3o2whNNWSbsggNhPI6vnxeONGpNdD2/BMiFl/nWmo=";
   };
 
   assets = buildNpmPackage {
     pname = "${pname}-assets";
-    npmDepsHash = "sha256-mLZaa3BBvbbgaSgZhsdUVPRXR6X5xy/sWRiOXnzV2cQ=";
+    npmDepsHash = "sha256-5TKYDFYF8H1UrSUWeKDd/lf0Twk1mVKrPL9ywsdSdz4=";
 
     NODE_OPTIONS = "--openssl-legacy-provider";
 
@@ -48,7 +48,7 @@ let
 
       mkdir $out
 
-      for static_dir in wagtail_localize/static; do
+      for static_dir in src/wagtail_localize/static; do
         cp --parents -r $static_dir $out
       done
 
@@ -84,12 +84,9 @@ buildPythonPackage rec {
   ];
 
   preBuild = ''
-    cp -r ${assets}/wagtail_localize .
+    cp -r ${assets}/src/wagtail_localize/static src/wagtail_localize/
   '';
 
-  # See https://github.com/wagtail/wagtail-localize/issues/922
-  patches = [ ./failing-test.patch ];
-
   checkPhase = ''
     runHook preCheck
 
diff --git a/pkgs/development/python-modules/wagtail-localize/failing-test.patch b/pkgs/development/python-modules/wagtail-localize/failing-test.patch
deleted file mode 100644
index 2d50ef7218d0..000000000000
--- a/pkgs/development/python-modules/wagtail-localize/failing-test.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/wagtail_localize/tests/test_edit_translation.py b/wagtail_localize/tests/test_edit_translation.py
-index 4bbe5a1..033b6bf 100644
---- a/wagtail_localize/tests/test_edit_translation.py
-+++ b/wagtail_localize/tests/test_edit_translation.py
-@@ -1,5 +1,6 @@
- import json
- import tempfile
-+import unittest
- import uuid
- 
- from unittest.mock import patch
-@@ -1718,6 +1719,7 @@ def test_cant_edit_snippet_translation_without_perms(self):
-             "Sorry, you do not have permission to access this area.\n\n\n\n\n",
-         )
- 
-+    @unittest.skip
-     def test_edit_nested_snippet_translation(self):
-         for permission in Permission.objects.filter(
-             content_type=ContentType.objects.get_for_model(Header)
