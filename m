From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-rapidjson: 1.20 -> 1.21
Date: Mon, 14 Jul 2025 18:42:18 +0000
Message-ID: <425179.patch.ee63db249cbf@nixpkgs.nixlore.dev>
In-Reply-To: <425179@nixpkgs.nixlore.dev>
References: <425179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425179/commits/ee63db249cbfeb4a208ba88eb8c5795b3134c83e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-rapidjson/python-rapidjson/compare/refs/tags/v1.20...refs/tags/v1.21

Changelog: https://github.com/python-rapidjson/python-rapidjson/blob/refs/tags/v1.21/CHANGES.rst
---
 .../python-modules/python-rapidjson/default.nix   | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/python-rapidjson/default.nix b/pkgs/development/python-modules/python-rapidjson/default.nix
index 2c686ca2d8d4..7d5e92b9407b 100644
--- a/pkgs/development/python-modules/python-rapidjson/default.nix
+++ b/pkgs/development/python-modules/python-rapidjson/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   rapidjson,
   pytestCheckHook,
   pytz,
@@ -11,17 +10,15 @@
 }:
 
 buildPythonPackage rec {
-  version = "1.20";
+  version = "1.21";
   pname = "python-rapidjson";
-  disabled = pythonOlder "3.8";
-
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-rapidjson";
     repo = "python-rapidjson";
     tag = "v${version}";
-    hash = "sha256-xIswmHQMl5pAqvcTNqeuO3P6MynKt3ahzUgGQroaqmw=";
+    hash = "sha256-qpq7gNdWDSNTVTqV1rnRffap0VrlHOr4soAY/SXqd1k=";
   };
 
   patches = [
@@ -39,11 +36,11 @@ buildPythonPackage rec {
 
   disabledTestPaths = [ "benchmarks" ];
 
-  meta = with lib; {
-    changelog = "https://github.com/python-rapidjson/python-rapidjson/blob/${src.rev}/CHANGES.rst";
+  meta = {
+    changelog = "https://github.com/python-rapidjson/python-rapidjson/blob/${src.tag}/CHANGES.rst";
     homepage = "https://github.com/python-rapidjson/python-rapidjson";
     description = "Python wrapper around rapidjson";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dotlambda ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
