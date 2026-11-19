From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.installer: 1.0.1 -> 1.1.0
Date: Thu, 19 Nov 2026 04:09:45 +0000
Message-ID: <590216.patch.9c4644c8f714@nixpkgs.nixlore.dev>
In-Reply-To: <590216@nixpkgs.nixlore.dev>
References: <590216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590216/commits/9c4644c8f714194222edc787c8abad24e1379807
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pypa/installer/compare/1.0.1...1.1.0

Changelog: https://github.com/pypa/installer/blob/1.1.0/docs/changelog.md
---
 .../python-modules/installer/default.nix      | 35 +++++++++----------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/installer/default.nix b/pkgs/development/python-modules/installer/default.nix
index 677be93995a5..79ca18f6ac05 100644
--- a/pkgs/development/python-modules/installer/default.nix
+++ b/pkgs/development/python-modules/installer/default.nix
@@ -8,16 +8,16 @@
   mock,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "installer";
-  version = "1.0.1";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "installer";
-    rev = version;
-    hash = "sha256-GkHLZfzHfTcBL8wQmIGlNkVodEw9Pih4i1SS36mSfBo=";
+    tag = finalAttrs.version;
+    hash = "sha256-l2jxC2UJOmWGpCOUWU/2x2QSuYo7GjGxj9Yeu6V2uh0=";
   };
 
   patches = [
@@ -28,33 +28,30 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ flit-core ];
 
+  pythonImportsCheck = [ "installer" ];
+
   # We need to disable tests because this package is part of the bootstrap chain
   # and its test dependencies cannot be built yet when this is being built.
   doCheck = false;
 
   passthru.tests = {
-    pytest = buildPythonPackage {
-      pname = "${pname}-pytest";
-      inherit version;
-      pyproject = false;
-
-      dontBuild = true;
-      dontInstall = true;
-
-      nativeCheckInputs = [
-        installer
-        mock
-        pytestCheckHook
-      ];
+    pytest = finalAttrs.finalPackage.overrideAttrs {
+      doInstallCheck = true;
     };
   };
 
+  nativeCheckInputs = [
+    installer
+    mock
+    pytestCheckHook
+  ];
+
   meta = {
     description = "Low-level library for installing a Python package from a wheel distribution";
     homepage = "https://github.com/pypa/installer";
-    changelog = "https://github.com/pypa/installer/blob/${src.rev}/docs/changelog.md";
+    changelog = "https://github.com/pypa/installer/blob/${finalAttrs.src.tag}/docs/changelog.md";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.cpcloud ];
     teams = [ lib.teams.python ];
   };
-}
+})
