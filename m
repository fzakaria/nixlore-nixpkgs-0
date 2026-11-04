From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sniffio: modernize
Date: Wed, 04 Nov 2026 00:20:49 +0000
Message-ID: <582916.patch.730282d5cfc1@nixpkgs.nixlore.dev>
In-Reply-To: <582916@nixpkgs.nixlore.dev>
References: <582916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582916/commits/730282d5cfc1dae363adbdfe5fc820a9cc67fa03
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sniffio/default.nix        | 23 ++++++++-----------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/sniffio/default.nix b/pkgs/development/python-modules/sniffio/default.nix
index 4908346c2e59..60b837951d10 100644
--- a/pkgs/development/python-modules/sniffio/default.nix
+++ b/pkgs/development/python-modules/sniffio/default.nix
@@ -1,25 +1,22 @@
 {
   buildPythonPackage,
   lib,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   setuptools-scm,
-  glibcLocales,
-  isPy3k,
   pytestCheckHook,
-  curio,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "sniffio";
   version = "1.3.1";
   pyproject = true;
 
-  disabled = !isPy3k;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-9DJO3GcKD0l1CoG4lfNcOtuEPMpG8FMPefwbq7I3idw=";
+  src = fetchFromGitHub {
+    owner = "python-trio";
+    repo = "sniffio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Hp3i0NP57Z0OvLzRxu9+kiWF0+ye8y7J4HZoxeherv0=";
   };
 
   build-system = [
@@ -27,16 +24,14 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  buildInputs = [ glibcLocales ];
-
   nativeCheckInputs = [
-    curio
     pytestCheckHook
   ];
 
   meta = {
     homepage = "https://github.com/python-trio/sniffio";
+    changelog = "https://github.com/python-trio/sniffio/blob/${finalAttrs.src.tag}/docs/source/history.rst";
     license = lib.licenses.asl20;
     description = "Sniff out which async library your code is running under";
   };
-}
+})
