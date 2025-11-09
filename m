From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.caldav: 2.0.1 -> 2.1.0
Date: Sun, 09 Nov 2025 00:34:39 +0000
Message-ID: <459917.patch.d68d6669e8bd@nixpkgs.nixlore.dev>
In-Reply-To: <459917@nixpkgs.nixlore.dev>
References: <459917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459917/commits/d68d6669e8bdbc0c441004f46b0fac77f123bb62
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-caldav/caldav/compare/v2.0.1...v2.1.0

Changelog: https://github.com/python-caldav/caldav/blob/v2.1.0/CHANGELOG.md
---
 .../python-modules/caldav/default.nix           | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index bbff613096a2..6d63948032ef 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -4,8 +4,10 @@
   fetchFromGitHub,
   icalendar,
   lxml,
+  manuel,
   pytestCheckHook,
   python,
+  radicale,
   recurring-ical-events,
   requests,
   hatchling,
@@ -21,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "caldav";
-  version = "2.0.1";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-caldav";
     repo = "caldav";
     tag = "v${version}";
-    hash = "sha256-n7ZKTBXg66firbS34J41NrTM/PL/OrKMnS4iguRz4Ho=";
+    hash = "sha256-iVM3dBG2CNaMOUlEM0nGVKYUZHfX0LKjars7HJ1QWC0=";
   };
 
   build-system = [
@@ -37,7 +39,6 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    vobject
     lxml
     requests
     icalendar
@@ -45,17 +46,15 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    manuel
     proxy-py
     pyfakefs
     pytestCheckHook
+    (toPythonModule (radicale.override { python3 = python; }))
     tzlocal
-    (toPythonModule (xandikos.override { python3Packages = python.pkgs; }))
+    vobject
     writableTmpDirAsHomeHook
-  ];
-
-  disabledTestPaths = [
-    "tests/test_docs.py"
-    "tests/test_examples.py"
+    (toPythonModule (xandikos.override { python3Packages = python.pkgs; }))
   ];
 
   pythonImportsCheck = [ "caldav" ];
