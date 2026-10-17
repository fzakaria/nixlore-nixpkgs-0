From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.caldav: 3.4.0 -> 3.6.0
Date: Sat, 17 Oct 2026 02:44:49 +0000
Message-ID: <575096.patch.9577da5bcd13@nixpkgs.nixlore.dev>
In-Reply-To: <575096@nixpkgs.nixlore.dev>
References: <575096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575096/commits/9577da5bcd1303499ebc0253c1b62c20a0c70100
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-caldav/caldav/compare/v3.4.0...v3.6.0

Changelog: https://github.com/python-caldav/caldav/blob/v3.6.0/CHANGELOG.md
---
 pkgs/development/python-modules/caldav/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index d16bc4f8cac9..d1552a63a0c7 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  calendaring-config,
   dnspython,
   fetchFromGitHub,
   httpx,
@@ -8,7 +9,7 @@
   icalendar-searcher,
   lxml,
   manuel,
-  pytest9_0CheckHook,
+  pytestCheckHook,
   python,
   radicale,
   recurring-ical-events,
@@ -29,14 +30,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "caldav";
-  version = "3.4.0";
+  version = "3.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-caldav";
     repo = "caldav";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5wYmN3jKoL/AsfQPdJcud7hnIMH9RwJGvCP6dJtu3DQ=";
+    hash = "sha256-mRaWWR1/YkJ5+eRc/ylT/ntYzBJVpCyuBVHGzAYOB+I=";
   };
 
   build-system = [
@@ -45,6 +46,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
+    calendaring-config
     dnspython
     lxml
     niquests
@@ -61,7 +63,7 @@ buildPythonPackage (finalAttrs: {
     proxy-py
     pyfakefs
     pytest-asyncio
-    pytest9_0CheckHook
+    pytestCheckHook
     (toPythonModule (radicale.override { python3 = python; }))
     tzlocal
     vobject
