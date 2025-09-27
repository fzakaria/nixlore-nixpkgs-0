From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.mwdblib: 4.5.0 -> 4.6.0
Date: Sat, 27 Sep 2025 16:12:22 +0000
Message-ID: <446691.patch.09ce48dd3a9f@nixpkgs.nixlore.dev>
In-Reply-To: <446691@nixpkgs.nixlore.dev>
References: <446691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446691/commits/09ce48dd3a9fe1988839c016dc45ab57f764dd6c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: CERT-Polska/mwdblib@v4.5.0...v4.6.0

Changelog: https://github.com/CERT-Polska/mwdblib/releases/tag/v4.6.0
---
 .../python-modules/mwdblib/default.nix        | 26 +++++++++----------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/mwdblib/default.nix b/pkgs/development/python-modules/mwdblib/default.nix
index 154d2eba925f..9572545f1abc 100644
--- a/pkgs/development/python-modules/mwdblib/default.nix
+++ b/pkgs/development/python-modules/mwdblib/default.nix
@@ -2,38 +2,36 @@
   lib,
   beautifultable,
   buildPythonPackage,
-  click,
   click-default-group,
+  click,
   fetchFromGitHub,
   humanize,
   keyring,
-  unittestCheckHook,
-  python-dateutil,
-  pythonOlder,
   requests,
+  setuptools,
+  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "mwdblib";
-  version = "4.5.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  version = "4.6.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CERT-Polska";
     repo = "mwdblib";
     tag = "v${version}";
-    hash = "sha256-+hh7SJFITpLumIuzNgBbXtFh+26tUG66UFv6DLDk5ag=";
+    hash = "sha256-1oz//6rQiuV/WAv+6qs12ULPhB5nmf7ntcHSAKnRT8E=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     beautifultable
     click
     click-default-group
     humanize
     keyring
-    python-dateutil
     requests
   ];
 
@@ -43,10 +41,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python client library for the mwdb service";
-    mainProgram = "mwdb";
     homepage = "https://github.com/CERT-Polska/mwdblib";
-    changelog = "https://github.com/CERT-Polska/mwdblib/releases/tag/v${version}";
-    license = with licenses; [ bsd3 ];
+    changelog = "https://github.com/CERT-Polska/mwdblib/releases/tag/${src.tag}";
+    license = licenses.bsd3;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "mwdb";
   };
 }
