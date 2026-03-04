From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.caldav: 2.2.6 -> 3.2.1
Date: Wed, 04 Mar 2026 00:34:23 +0000
Message-ID: <496405.patch.7bce97a71524@nixpkgs.nixlore.dev>
In-Reply-To: <496405@nixpkgs.nixlore.dev>
References: <496405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496405/commits/7bce97a715242a93b4708ce63a21e49832b19a89
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-caldav/caldav/compare/v2.2.6...v3.2.1

Changelog: https://github.com/python-caldav/caldav/blob/v3.2.1/CHANGELOG.md
---
 pkgs/development/python-modules/caldav/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index 2ad6b596042d..057a14eb3a5f 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -16,6 +16,7 @@
   hatch-vcs,
   proxy-py,
   pyfakefs,
+  pytest-asyncio,
   python-dateutil,
   pyyaml,
   toPythonModule,
@@ -27,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "caldav";
-  version = "2.2.6";
+  version = "3.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-caldav";
     repo = "caldav";
     tag = "v${version}";
-    hash = "sha256-xtxWDlYESIwkow/YdjaUAkJ/x2jdUyhqfSRycJVLncY=";
+    hash = "sha256-SCqc0MVxKaHpES+NkDcaItHlkk0kCFj6kFqH8k08vdA=";
   };
 
   build-system = [
@@ -57,6 +58,7 @@ buildPythonPackage rec {
     manuel
     proxy-py
     pyfakefs
+    pytest-asyncio
     pytestCheckHook
     (toPythonModule (radicale.override { python3 = python; }))
     tzlocal
@@ -65,11 +67,6 @@ buildPythonPackage rec {
     (toPythonModule (xandikos.override { python3Packages = python.pkgs; }))
   ];
 
-  disabledTests = [
-    # test contacts CalDAV servers on the internet
-    "test_rfc8764_test_conf"
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "caldav" ];
