From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/90] python3Packages.pikepdf: 10.16.0 -> 10.17.0
Date: Sat, 07 Nov 2026 22:41:09 +0000
Message-ID: <584726.patch.f4b846ff0580@nixpkgs.nixlore.dev>
In-Reply-To: <584726@nixpkgs.nixlore.dev>
References: <584726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584726/commits/f4b846ff058086d91221ff56f1bfe7893b6ebafb
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pikepdf/pikepdf/compare/v10.16.0...v10.17.0

Changelog: https://github.com/pikepdf/pikepdf/blob/v10.17.0/docs/releasenotes/version10.md
---
 .../python-modules/pikepdf/default.nix            | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
index 68bf488d01d2..5386df35f539 100644
--- a/pkgs/development/python-modules/pikepdf/default.nix
+++ b/pkgs/development/python-modules/pikepdf/default.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pikepdf";
-  version = "10.16.0";
+  version = "10.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       rm "$out/.git_archival.txt"
     '';
-    hash = "sha256-6EDwFOs/++LBlAbHcCV42IvQ909B/9IlyV04ahZJqFo=";
+    hash = "sha256-r8r/WZ2mUox+rODGUOFXVgldKw8FwqeD94xKRmOlB1k=";
   };
 
   patches = [
@@ -88,7 +88,8 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     python-dateutil
     python-xmp-toolkit
-  ];
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   dependencies = [
     deprecated
@@ -107,6 +108,14 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "pikepdf" ];
 
+  disabledTests = [
+    # timezone issues in sandbox
+    "test_assume_local_time_zone_for_dates"
+    "test_declare_docinfo_agrees_and_validates"
+    "test_declare_properties"
+    "test_prepare_keeps_partial_docinfo_dates"
+  ];
+
   meta = {
     homepage = "https://github.com/pikepdf/pikepdf";
     description = "Read and write PDFs with Python, powered by qpdf";
