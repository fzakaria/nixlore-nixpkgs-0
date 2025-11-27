From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xmltodict: 0.14.2 -> 1.0.2
Date: Thu, 27 Nov 2025 00:19:58 +0000
Message-ID: <465433.patch.357c8b238c16@nixpkgs.nixlore.dev>
In-Reply-To: <465433@nixpkgs.nixlore.dev>
References: <465433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465433/commits/357c8b238c1632c4695ebed43a3eedefe8db4bf7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/martinblech/xmltodict/compare/v0.14.2...v1.0.2

Changelog: https://github.com/martinblech/xmltodict/blob/v1.0.2/CHANGELOG.md
(cherry picked from commit 869c1a5fe717f6bdb37ee1e311c8004b1b71d9ef)
---
 .../python-modules/xmltodict/default.nix      | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/xmltodict/default.nix b/pkgs/development/python-modules/xmltodict/default.nix
index 166f53fd3d1a..9d1c01842a42 100644
--- a/pkgs/development/python-modules/xmltodict/default.nix
+++ b/pkgs/development/python-modules/xmltodict/default.nix
@@ -1,22 +1,21 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "xmltodict";
-  version = "0.14.2";
+  version = "1.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-IB58KLshDjdJmdHd5jgpI6sO0ail+u7OSKtSW3gQpVM=";
+  src = fetchFromGitHub {
+    owner = "martinblech";
+    repo = "xmltodict";
+    tag = "v${version}";
+    hash = "sha256-gnTNkh0GLfRmjMsLhfvpNrewfinNOhem0i3wzIZvKpA=";
   };
 
   build-system = [ setuptools ];
@@ -25,11 +24,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "xmltodict" ];
 
-  meta = with lib; {
+  meta = {
     description = "Makes working with XML feel like you are working with JSON";
     homepage = "https://github.com/martinblech/xmltodict";
-    changelog = "https://github.com/martinblech/xmltodict/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
+    changelog = "https://github.com/martinblech/xmltodict/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
