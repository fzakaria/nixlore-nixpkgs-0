From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qnapstats: 0.5.0 -> 0.6.0
Date: Wed, 20 Aug 2025 19:37:17 +0000
Message-ID: <435369.patch.498818496e45@nixpkgs.nixlore.dev>
In-Reply-To: <435369@nixpkgs.nixlore.dev>
References: <435369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435369/commits/498818496e45328f2badfc14c49697d894fc345b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/colinodell/python-qnapstats/compare/0.5.0...0.6.0

Changelog: https://github.com/colinodell/python-qnapstats/releases/tag/0.6.0
---
 .../python-modules/qnapstats/default.nix         | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/qnapstats/default.nix b/pkgs/development/python-modules/qnapstats/default.nix
index 2cfa9edc6593..fec3e1968c26 100644
--- a/pkgs/development/python-modules/qnapstats/default.nix
+++ b/pkgs/development/python-modules/qnapstats/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   requests,
   xmltodict,
   responses,
@@ -10,18 +11,19 @@
 
 buildPythonPackage rec {
   pname = "qnapstats";
-  version = "0.5.0";
-
-  format = "setuptools";
+  version = "0.6.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "colinodell";
     repo = "python-qnapstats";
     tag = version;
-    hash = "sha256-dpxl6a61h8zB7eS/2lxG+2//bOTzV6s4T1W+DVj0fnI=";
+    hash = "sha256-4zGCMwuPL9QFVLgyZ6/aV9YBQJBomPkX34C7ULEd4Fw=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     requests
     xmltodict
   ];
@@ -36,9 +38,13 @@ buildPythonPackage rec {
     runHook postCheck
   '';
 
+  # https://github.com/colinodell/python-qnapstats/issues/104
+  doCheck = false;
+
   pythonImportsCheck = [ "qnapstats" ];
 
   meta = {
+    changelog = "https://github.com/colinodell/python-qnapstats/releases/tag/${src.tag}";
     description = "Python API for obtaining QNAP NAS system stats";
     homepage = "https://github.com/colinodell/python-qnapstats";
     license = lib.licenses.mit;
