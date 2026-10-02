From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pikepdf: 10.10.0 -> 10.16.0
Date: Fri, 02 Oct 2026 17:40:24 +0000
Message-ID: <569525.patch.8faa5cf3594c@nixpkgs.nixlore.dev>
In-Reply-To: <569525@nixpkgs.nixlore.dev>
References: <569525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569525/commits/8faa5cf3594cdc6a680377a07edf314f37a2a368
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pikepdf/pikepdf/compare/v10.10.0...v10.16.0

Changelog: https://github.com/pikepdf/pikepdf/blob/v10.16.0/docs/releasenotes/version10.md
---
 .../python-modules/pikepdf/default.nix            | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
index 0dad049fcd08..68bf488d01d2 100644
--- a/pkgs/development/python-modules/pikepdf/default.nix
+++ b/pkgs/development/python-modules/pikepdf/default.nix
@@ -6,8 +6,10 @@
   clang-tools,
   cmake,
   fetchFromGitHub,
+  fonttools,
   hypothesis,
   jbig2dec,
+  jsonschema,
   deprecated,
   lxml,
   withMupdf ? false,
@@ -23,13 +25,14 @@
   python-dateutil,
   python-xmp-toolkit,
   qpdf,
+  referencing,
   replaceVars,
   scikit-build-core,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pikepdf";
-  version = "10.10.0";
+  version = "10.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -42,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       rm "$out/.git_archival.txt"
     '';
-    hash = "sha256-ZNynqKNmUO8wGoT3Ml2sS2kOGJD37JRaHzBV9igvoHw=";
+    hash = "sha256-6EDwFOs/++LBlAbHcCV42IvQ909B/9IlyV04ahZJqFo=";
   };
 
   patches = [
@@ -94,6 +97,14 @@ buildPythonPackage (finalAttrs: {
     pillow
   ];
 
+  optional-dependencies = {
+    pdfa = [
+      fonttools
+      jsonschema
+      referencing
+    ];
+  };
+
   pythonImportsCheck = [ "pikepdf" ];
 
   meta = {
