From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygments: 2.19.2 -> 2.20.0
Date: Sat, 25 Apr 2026 01:28:26 +0000
Message-ID: <513248.patch.34cb948a8286@nixpkgs.nixlore.dev>
In-Reply-To: <513248@nixpkgs.nixlore.dev>
References: <513248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513248/commits/34cb948a8286724c7ef1bff7590386da3a64fbe2
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pygments/pygments/releases/tag/2.20.0
Diff: https://github.com/pygments/pygments/compare/2.19.2...2.20.0
(cherry picked from commit fb7d51fc8529d4f4b813a222e0e4494ab5964a28)
---
 .../pygments/CVE-2026-4539.patch              | 34 -------------------
 .../python-modules/pygments/default.nix       | 13 ++-----
 2 files changed, 3 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pygments/CVE-2026-4539.patch

diff --git a/pkgs/development/python-modules/pygments/CVE-2026-4539.patch b/pkgs/development/python-modules/pygments/CVE-2026-4539.patch
deleted file mode 100644
index 5bd27874c8ad..000000000000
--- a/pkgs/development/python-modules/pygments/CVE-2026-4539.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From 2be805d86471efb8efd51886d4d11a33fa22a928 Mon Sep 17 00:00:00 2001
-From: "zam." <zamkorong12@gmail.com>
-Date: Wed, 25 Mar 2026 11:47:14 +0700
-Subject: [PATCH] fix(lexers): prevent ReDoS in archetype lexer GUID and ID
- patterns
-
----
- pygments/lexers/archetype.py | 6 +++---
- 1 file changed, 3 insertions(+), 3 deletions(-)
-
-diff --git a/pygments/lexers/archetype.py b/pygments/lexers/archetype.py
-index 5b3eb21ae7..977b02f751 100644
---- a/pygments/lexers/archetype.py
-+++ b/pygments/lexers/archetype.py
-@@ -35,8 +35,8 @@ class AtomsLexer(RegexLexer):
-             (r'([ \t]*)(--.*)$', bygroups(Whitespace, Comment)),
-         ],
-         'archetype_id': [
--            (r'([ \t]*)(([a-zA-Z]\w+(\.[a-zA-Z]\w+)*::)?[a-zA-Z]\w+(-[a-zA-Z]\w+){2}'
--             r'\.\w+[\w-]*\.v\d+(\.\d+){,2}((-[a-z]+)(\.\d+)?)?)',
-+            (r'([ \t]*)(([a-zA-Z]\w{1,100}(\.[a-zA-Z]\w{1,100})*::)?[a-zA-Z]\w{1,100}(-[a-zA-Z]\w{1,100}){2}'
-+             r'\.\w{1,100}[\w-]*\.v\d+(\.\d+){,2}((-[a-z]+)(\.\d+)?)?)',
-              bygroups(Whitespace, Name.Decorator)),
-         ],
-         'date_constraints': [
-@@ -293,7 +293,7 @@ class AdlLexer(AtomsLexer):
-             # numbers and version ids
-             (r'\d+(\.\d+)*', Literal),
-             # Guids
--            (r'(\d|[a-fA-F])+(-(\d|[a-fA-F])+){3,}', Literal),
-+            (r'[0-9a-fA-F]{1,36}(-[0-9a-fA-F]{1,36}){3,}', Literal),
-             (r'\w+', Name.Class),
-             (r'"', String, 'string'),
-             (r'=', Operator),
diff --git a/pkgs/development/python-modules/pygments/default.nix b/pkgs/development/python-modules/pygments/default.nix
index 69e42e3aec4f..df1e6910a68a 100644
--- a/pkgs/development/python-modules/pygments/default.nix
+++ b/pkgs/development/python-modules/pygments/default.nix
@@ -9,27 +9,20 @@
   # tests
   pytestCheckHook,
   wcag-contrast-ratio,
-  pythonOlder,
 }:
 
 let
   pygments = buildPythonPackage rec {
     pname = "pygments";
-    version = "2.19.2";
+    version = "2.20.0";
     pyproject = true;
 
     src = fetchPypi {
       inherit pname version;
-      hash = "sha256-Y2yyR3zsf4lSU2lwvFM7xDdDVC9wOSrgJjdGAK3VuIc=";
+      hash = "sha256-Z1fNA3aAU/+Z8wOcGjbWwKoLJjQ4/KsXUgswowOoK18=";
     };
 
-    patches = [
-      # https://github.com/NixOS/nixpkgs/issues/502540
-      # https://github.com/pygments/pygments/issues/3058
-      ./CVE-2026-4539.patch
-    ];
-
-    nativeBuildInputs = [ hatchling ];
+    build-system = [ hatchling ];
 
     # circular dependencies if enabled by default
     doCheck = false;
