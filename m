From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.wagtail: pin django-treebeard to a known working version
Date: Wed, 19 Aug 2026 21:17:47 +0000
Message-ID: <554476.patch.f037f91adf7c@nixpkgs.nixlore.dev>
In-Reply-To: <554476@nixpkgs.nixlore.dev>
References: <554476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554476/commits/f037f91adf7cca22b5caa168c7672963ae8eb3b4
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wagtail/default.nix           | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/wagtail/default.nix b/pkgs/development/python-modules/wagtail/default.nix
index 04ba2a6c9823..c6271edf5edb 100644
--- a/pkgs/development/python-modules/wagtail/default.nix
+++ b/pkgs/development/python-modules/wagtail/default.nix
@@ -35,6 +35,15 @@
   callPackage,
 }:
 
+let
+  # updating django-treebeard regularly requires changes in code
+  django-treebeard' = django-treebeard.overridePythonAttrs (old: {
+    version = "5.3.1";
+    src = old.src.override {
+      hash = "sha256-s2s/cN1daeST9YxvjwJSH4mbT/gg5/J3n4F6g+S15Rc=";
+    };
+  });
+in
 buildPythonPackage (finalAttrs: {
   pname = "wagtail";
   version = "7.4.2";
@@ -67,11 +76,6 @@ buildPythonPackage (finalAttrs: {
     setuptools
   ];
 
-  pythonRelaxDeps = [
-    "django-tasks"
-    "modelsearch"
-  ];
-
   dependencies = [
     anyascii
     beautifulsoup4
@@ -80,7 +84,7 @@ buildPythonPackage (finalAttrs: {
     django-modelcluster
     django-taggit
     django-tasks
-    django-treebeard
+    django-treebeard'
     djangorestframework
     draftjs-exporter
     laces
