From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.selectolax: 0.4.12 -> 1.0.0
Date: Sat, 03 Oct 2026 17:45:45 +0000
Message-ID: <569907.patch.859ddcc91025@nixpkgs.nixlore.dev>
In-Reply-To: <569907@nixpkgs.nixlore.dev>
References: <569907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569907/commits/859ddcc91025cb9368db57ffc59d1af9314cdb6e
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rushter/selectolax/compare/v0.4.12...v1.0.0

Changelog: https://github.com/rushter/selectolax/blob/v1.0.0/CHANGES.md
---
 .../0001-setup.py-devendor-lexbor.patch       | 28 +++++++++++++
 ...-setup.py-devendor-modest-and-lexbor.patch | 40 -------------------
 .../python-modules/selectolax/default.nix     | 11 ++---
 3 files changed, 32 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/development/python-modules/selectolax/0001-setup.py-devendor-lexbor.patch
 delete mode 100644 pkgs/development/python-modules/selectolax/0001-setup.py-devendor-modest-and-lexbor.patch

diff --git a/pkgs/development/python-modules/selectolax/0001-setup.py-devendor-lexbor.patch b/pkgs/development/python-modules/selectolax/0001-setup.py-devendor-lexbor.patch
new file mode 100644
index 000000000000..0ae72fdcca42
--- /dev/null
+++ b/pkgs/development/python-modules/selectolax/0001-setup.py-devendor-lexbor.patch
@@ -0,0 +1,28 @@
+From cf3051c1251c21d65344c953730111941fa7125e Mon Sep 17 00:00:00 2001
+From: Marcel <me@m4rc3l.de>
+Date: Sat, 3 Oct 2026 19:38:58 +0200
+Subject: [PATCH] setup.py: devendor lexbor
+
+---
+ setup.py | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/setup.py b/setup.py
+index 60f71bd..d821d41 100644
+--- a/setup.py
++++ b/setup.py
+@@ -122,9 +122,9 @@ def make_extensions():
+             files_to_compile_lxb,
+             language="c",
+             include_dirs=[
+-                "lexbor/source/",
++                "@lexbor@/include/",
+             ],
+-            extra_objects=extra_objects_lxb,
++            libraries=["lexbor"],
+             extra_compile_args=compile_arguments_lxb,
+         )
+     )
+-- 
+2.54.0
+
diff --git a/pkgs/development/python-modules/selectolax/0001-setup.py-devendor-modest-and-lexbor.patch b/pkgs/development/python-modules/selectolax/0001-setup.py-devendor-modest-and-lexbor.patch
deleted file mode 100644
index 0e51e5527bf3..000000000000
--- a/pkgs/development/python-modules/selectolax/0001-setup.py-devendor-modest-and-lexbor.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-From f0e18a73f15f9cf0d60a25304e212e10bc206c53 Mon Sep 17 00:00:00 2001
-From: Marcel <me@m4rc3l.de>
-Date: Fri, 21 Nov 2025 03:29:50 +0100
-Subject: [PATCH] setup.py: devendor modest and lexbor
-
----
- setup.py | 8 ++++----
- 1 file changed, 4 insertions(+), 4 deletions(-)
-
-diff --git a/setup.py b/setup.py
-index 618e989..bf7028e 100644
---- a/setup.py
-+++ b/setup.py
-@@ -163,9 +163,9 @@ def make_extensions():
-                 files_to_compile,
-                 language="c",
-                 include_dirs=[
--                    "modest/include/",
-+                    "@modest@/include/",
-                 ],
--                extra_objects=extra_objects,
-+                libraries=["modest"],
-                 extra_compile_args=compile_arguments,
-             )
-         )
-@@ -177,9 +177,9 @@ def make_extensions():
-                 files_to_compile_lxb,
-                 language="c",
-                 include_dirs=[
--                    "lexbor/source/",
-+                    "@lexbor@/include/",
-                 ],
--                extra_objects=extra_objects_lxb,
-+                libraries=["lexbor"],
-                 extra_compile_args=compile_arguments_lxb,
-             )
-         )
--- 
-2.50.1
-
diff --git a/pkgs/development/python-modules/selectolax/default.nix b/pkgs/development/python-modules/selectolax/default.nix
index cdce3effe69a..6d7ffc0c091e 100644
--- a/pkgs/development/python-modules/selectolax/default.nix
+++ b/pkgs/development/python-modules/selectolax/default.nix
@@ -5,26 +5,24 @@
   replaceVars,
   setuptools,
   cython,
-  modest,
   lexbor,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "selectolax";
-  version = "0.4.12";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rushter";
     repo = "selectolax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t3kw1KM+wFZU0BNhEcCgnv/J6S2erXGKYd68bV1/uew=";
+    hash = "sha256-VIlPjfH5shtxwZcw7JsMsNSxLibYmeHAUyy5AZPqYx8=";
   };
 
   patches = [
-    (replaceVars ./0001-setup.py-devendor-modest-and-lexbor.patch {
-      modest = lib.getDev modest;
+    (replaceVars ./0001-setup.py-devendor-lexbor.patch {
       lexbor = lib.getDev lexbor;
     })
   ];
@@ -35,7 +33,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    modest
     lexbor
   ];
 
@@ -53,7 +50,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    description = "Python binding to Modest and Lexbor engines. Fast HTML5 parser with CSS selectors for Python";
+    description = "Python binding to Lexbor engine. Fast HTML5 parser with CSS selectors for Python";
     homepage = "https://github.com/rushter/selectolax";
     changelog = "https://github.com/rushter/selectolax/blob/${finalAttrs.src.tag}/CHANGES.md";
     license = lib.licenses.mit;
