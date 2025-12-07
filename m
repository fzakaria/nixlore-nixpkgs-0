From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.caldav: 2.1.0 -> 2.2.1
Date: Sun, 07 Dec 2025 17:12:39 +0000
Message-ID: <468730.patch.ed0ab651e71e@nixpkgs.nixlore.dev>
In-Reply-To: <468730@nixpkgs.nixlore.dev>
References: <468730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468730/commits/ed0ab651e71ee93aea9e69cdd536579ccdfa67b1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-caldav/caldav/compare/v2.1.0...v2.2.1

Changelog: https://github.com/python-caldav/caldav/blob/v2.2.1/CHANGELOG.md
---
 pkgs/development/python-modules/caldav/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index 6d63948032ef..e6835896bd1a 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -1,8 +1,10 @@
 {
   lib,
   buildPythonPackage,
+  dnspython,
   fetchFromGitHub,
   icalendar,
+  icalendar-searcher,
   lxml,
   manuel,
   pytestCheckHook,
@@ -23,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "caldav";
-  version = "2.1.0";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-caldav";
     repo = "caldav";
     tag = "v${version}";
-    hash = "sha256-iVM3dBG2CNaMOUlEM0nGVKYUZHfX0LKjars7HJ1QWC0=";
+    hash = "sha256-FsIF4BcwAUyYw8J7o4j4CnSd8eIc1Yd5WtxErC6RZ7Y=";
   };
 
   build-system = [
@@ -39,9 +41,11 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    dnspython
     lxml
     requests
     icalendar
+    icalendar-searcher
     recurring-ical-events
   ];
 
@@ -57,6 +61,11 @@ buildPythonPackage rec {
     (toPythonModule (xandikos.override { python3Packages = python.pkgs; }))
   ];
 
+  disabledTests = [
+    # test contacts CalDAV servers on the internet
+    "test_rfc8764_test_conf"
+  ];
+
   pythonImportsCheck = [ "caldav" ];
 
   meta = with lib; {
