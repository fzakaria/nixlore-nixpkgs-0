From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.niquests: 3.17.0 -> 3.18.2
Date: Tue, 17 Mar 2026 20:07:19 +0000
Message-ID: <500816.patch.0f34e0ad887f@nixpkgs.nixlore.dev>
In-Reply-To: <500816@nixpkgs.nixlore.dev>
References: <500816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500816/commits/0f34e0ad887f72235318e7d0cdd2a1fbaac691d3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/niquests/compare/v3.17.0...v3.18.2

Changelog: https://github.com/jawah/niquests/blob/v3.18.2/HISTORY.md
---
 pkgs/development/python-modules/niquests/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/niquests/default.nix b/pkgs/development/python-modules/niquests/default.nix
index 9693a4bb0463..00ec9516980b 100644
--- a/pkgs/development/python-modules/niquests/default.nix
+++ b/pkgs/development/python-modules/niquests/default.nix
@@ -1,4 +1,5 @@
 {
+  aiofiles,
   buildPythonPackage,
   charset-normalizer,
   cryptography,
@@ -17,22 +18,18 @@
 
 buildPythonPackage rec {
   pname = "niquests";
-  version = "3.17.0";
+  version = "3.18.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "niquests";
     tag = "v${version}";
-    hash = "sha256-HGczeExOoZMBiPS//B/gu56Wnpzz55oawhTT67ekuOs=";
+    hash = "sha256-lZMUm1rYCsNSMz/cKTqynaLqb1P75JJCFMDZ9onFS4g=";
   };
 
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [
-    "wassima"
-  ];
-
   dependencies = [
     charset-normalizer
     urllib3-future
@@ -66,6 +63,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "niquests" ];
 
   nativeCheckInputs = [
+    aiofiles
     cryptography
     fastapi
     pytest-asyncio
