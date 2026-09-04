From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.caldav: 3.2.1 -> 3.3.0
Date: Fri, 04 Sep 2026 17:43:01 +0000
Message-ID: <559968.patch.26058077354f@nixpkgs.nixlore.dev>
In-Reply-To: <559968@nixpkgs.nixlore.dev>
References: <559968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559968/commits/26058077354f48a9832cd2c73d8c46770c5c1117
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-caldav/caldav/compare/v3.2.1...v3.3.0

Changelog: https://github.com/python-caldav/caldav/blob/v3.3.0/CHANGELOG.md
---
 pkgs/development/python-modules/caldav/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index 72e464c69ee0..e9961c8fd3b6 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   dnspython,
   fetchFromGitHub,
+  httpx,
   icalendar,
   icalendar-searcher,
   lxml,
@@ -28,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "caldav";
-  version = "3.2.1";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-caldav";
     repo = "caldav";
     tag = "v${version}";
-    hash = "sha256-SCqc0MVxKaHpES+NkDcaItHlkk0kCFj6kFqH8k08vdA=";
+    hash = "sha256-FV1C8RlbkNXOTtRKSCNgiGetImW0+647JgmZtf5U+pY=";
   };
 
   build-system = [
@@ -55,6 +56,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    httpx
     manuel
     proxy-py
     pyfakefs
