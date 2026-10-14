From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ijson: 3.5.1 -> 3.6.0
Date: Wed, 14 Oct 2026 20:09:58 +0000
Message-ID: <574128.patch.33f7a4ea7201@nixpkgs.nixlore.dev>
In-Reply-To: <574128@nixpkgs.nixlore.dev>
References: <574128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574128/commits/33f7a4ea720197cdd2e55261e255065f059c0155
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ICRAR/ijson/compare/v3.5.1...v3.6.0

Changelog: https://github.com/ICRAR/ijson/blob/v3.6.0/CHANGELOG.md
---
 .../python-modules/ijson/default.nix          | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/ijson/default.nix b/pkgs/development/python-modules/ijson/default.nix
index 516fcdd8f488..b494c5012b8a 100644
--- a/pkgs/development/python-modules/ijson/default.nix
+++ b/pkgs/development/python-modules/ijson/default.nix
@@ -1,29 +1,28 @@
 {
   lib,
   buildPythonPackage,
-  cffi,
-  fetchPypi,
+  fetchFromGitHub,
   pytestCheckHook,
   setuptools,
   yajl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ijson";
-  version = "3.5.1";
+  version = "3.6.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-r0C9GoX1XbC4swcVyFh2Ewa9ktVZAUhjb3XDMJ5udr0=";
+  src = fetchFromGitHub {
+    owner = "ICRAR";
+    repo = "ijson";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jlap3pf17SM8AQOoYZCPuGOnNC/oRLBONBgA5NgJQYQ=";
   };
 
   build-system = [ setuptools ];
 
   buildInputs = [ yajl ];
 
-  dependencies = [ cffi ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "ijson" ];
@@ -31,8 +30,8 @@ buildPythonPackage rec {
   meta = {
     description = "Iterative JSON parser with a standard Python iterator interface";
     homepage = "https://github.com/ICRAR/ijson";
-    changelog = "https://github.com/ICRAR/ijson/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/ICRAR/ijson/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
