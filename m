From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dep-scan: 6.3.1 -> 6.3.2
Date: Sun, 22 Nov 2026 09:45:28 +0000
Message-ID: <591673.patch.c30e3e3acc22@nixpkgs.nixlore.dev>
In-Reply-To: <591673@nixpkgs.nixlore.dev>
References: <591673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591673/commits/c30e3e3acc225b190c647d698d5bc5c5effc7654
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/owasp-dep-scan/dep-scan/releases/tag/v6.3.2
Diff: https://github.com/owasp-dep-scan/dep-scan/compare/v6.3.1...v6.3.2

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/de/dep-scan/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
index 6efe068ec100..653252472b33 100644
--- a/pkgs/by-name/de/dep-scan/package.nix
+++ b/pkgs/by-name/de/dep-scan/package.nix
@@ -5,22 +5,27 @@
   writableTmpDirAsHomeHook,
   cdxgen,
   nixosTests,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "dep-scan";
-  version = "6.3.1";
+  version = "6.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "owasp-dep-scan";
     repo = "dep-scan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mJ1HyWhg5otDKwalJzKMFJ3jCiLnAGkwzF6AMDvpnwo=";
+    hash = "sha256-sStziMmhZz5yytaU5rUDTcdQCEsXL19FI/gpSIVxI0o=";
   };
 
   build-system = with python3Packages; [ setuptools ];
 
+  pythonRelaxDeps = [
+    "defusedxml"
+  ];
+
   dependencies = with python3Packages; [
     appthreat-vulnerability-db
     custom-json-diff
@@ -30,6 +35,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ds-reporting-lib
     ds-server-lib
     ds-xbom-lib
+    httpx
     jinja2
     oras
     packageurl-python
@@ -49,6 +55,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckProgramArg = "--version";
+  versionCheckKeepEnvironment = [ "HOME" ];
+  doInstallCheck = true;
+
   pythonImportsCheck = [ "depscan" ];
 
   disabledTests = [
