From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/37] python3Packages.pyicloud: 2.7.0 -> 2026.10.1
Date: Fri, 16 Oct 2026 21:02:22 +0000
Message-ID: <574983.patch.f4c9296ffc61@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/f4c9296ffc61c8f73432ee66342191cda41a6f0e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/timlaing/pyicloud/compare/2.7.0...2026.10.1

Changelog: https://github.com/timlaing/pyicloud/releases/tag/2026.10.1
---
 .../python-modules/pyicloud/default.nix       | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pyicloud/default.nix b/pkgs/development/python-modules/pyicloud/default.nix
index 5395f018d2aa..9541c55e4e4d 100644
--- a/pkgs/development/python-modules/pyicloud/default.nix
+++ b/pkgs/development/python-modules/pyicloud/default.nix
@@ -3,47 +3,48 @@
   buildPythonPackage,
   certifi,
   click,
+  cryptography,
   fetchFromGitHub,
   fido2,
   keyring,
   keyrings-alt,
   protobuf,
   pydantic,
-  pytest-mock,
   pytest-socket,
   pytest-timeout,
   pytestCheckHook,
   pythonAtLeast,
   requests,
   rich,
-  setuptools_80,
+  setuptools,
   setuptools-scm,
   srp,
   tinyhtml,
   typer,
+  typing-extensions,
   tzlocal,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyicloud";
-  version = "2.7.0";
+  version = "2026.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "timlaing";
     repo = "pyicloud";
     tag = finalAttrs.version;
-    hash = "sha256-XQIE85fpod+Wmgg8t3PgHo8Vn2sF91h/I5hSvrCBSrk=";
+    hash = "sha256-Bzv7wSCeB8h+V1TJMFjT3r972PghR5MNupoqf2rWPG4=";
   };
 
   build-system = [
-    setuptools_80
+    setuptools
     setuptools-scm
   ];
 
   dependencies = [
     certifi
-    click
+    cryptography
     fido2
     keyring
     keyrings-alt
@@ -52,6 +53,7 @@ buildPythonPackage (finalAttrs: {
     requests
     srp
     tinyhtml
+    typing-extensions
     tzlocal
   ];
 
@@ -59,13 +61,13 @@ buildPythonPackage (finalAttrs: {
 
   optional-dependencies = {
     cli = [
+      click
       rich
       typer
     ];
   };
 
   nativeCheckInputs = [
-    pytest-mock
     pytest-socket
     pytest-timeout
     pytestCheckHook
@@ -74,11 +76,6 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "pyicloud" ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.12") [
-    # https://github.com/picklepete/pyicloud/issues/446
-    "test_storage"
-  ];
-
   meta = {
     description = "Module to interact with iCloud webservices";
     mainProgram = "icloud";
