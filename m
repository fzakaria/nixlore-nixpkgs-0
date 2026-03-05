From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Revert "python3Packages.holidays: 0.85 -> 0.89"
Date: Thu, 05 Mar 2026 06:58:58 +0000
Message-ID: <496802.patch.ff02e52070cd@nixpkgs.nixlore.dev>
In-Reply-To: <496802@nixpkgs.nixlore.dev>
References: <496802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496802/commits/ff02e52070cd749319cde3979c1c2292b276d023
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 13716aff67c4d39ad7fcfd0615fbaa101d73b056 because it
broke home-assistant.tests.components.holiday.
---
 pkgs/development/python-modules/holidays/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index db4da8a1c994..647859ca8621 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -8,7 +8,6 @@
   numpy,
   polib,
   pytest-cov-stub,
-  pytest-xdist,
   pytestCheckHook,
   python-dateutil,
   setuptools,
@@ -16,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "holidays";
-  version = "0.89";
+  version = "0.85";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vacanza";
     repo = "python-holidays";
     tag = "v${version}";
-    hash = "sha256-g7f0364Xxz+jTjgA8y0nEPbzNalQdMLdwoBZ2odq1W0=";
+    hash = "sha256-ExleK66foB2Q/KK7zcPJ16q4ucz3gOkntB2SQETfHqk=";
   };
 
   build-system = [
@@ -37,10 +36,6 @@ buildPythonPackage rec {
 
   postPatch = ''
     patchShebangs scripts/l10n/*.py
-
-    # generating l10n files imports holidays before distinfo metadata exists
-    substituteInPlace holidays/version.py \
-      --replace-fail 'version("holidays")' '"${version}"'
   '';
 
   preBuild = ''
@@ -56,7 +51,6 @@ buildPythonPackage rec {
     numpy
     polib
     pytest-cov-stub
-    pytest-xdist
     pytestCheckHook
   ];
 
