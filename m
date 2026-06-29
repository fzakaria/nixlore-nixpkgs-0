From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-custodian: 0.9.38.0 -> 0.9.51.0
Date: Mon, 29 Jun 2026 12:41:53 +0000
Message-ID: <536641.patch.bc7291b1d1ef@nixpkgs.nixlore.dev>
In-Reply-To: <536641@nixpkgs.nixlore.dev>
References: <536641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536641/commits/bc7291b1d1ef6e118dcdb1f840a5dafe1a58a063
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloud-custodian/package.nix | 22 +++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cl/cloud-custodian/package.nix b/pkgs/by-name/cl/cloud-custodian/package.nix
index c97c179e5f31..9bbf36fc99fc 100644
--- a/pkgs/by-name/cl/cloud-custodian/package.nix
+++ b/pkgs/by-name/cl/cloud-custodian/package.nix
@@ -2,18 +2,21 @@
   lib,
   python3,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "cloud-custodian";
-  version = "0.9.38.0";
+  version = "0.9.51.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "cloud-custodian";
     repo = "cloud-custodian";
     tag = finalAttrs.version;
-    hash = "sha256-jGWPwHiETS4+hk9euLLxs0PBb7mxz2PHCbYYlFfLQUw=";
+    hash = "sha256-vL+/Sof61EkVjudwyFnYnkFi2Hggx9NFrvY8nRTaU+0=";
   };
 
   pythonRelaxDeps = [
@@ -24,7 +27,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "urllib3"
   ];
 
-  build-system = with python3.pkgs; [ poetry-core ];
+  build-system = with python3.pkgs; [ hatchling ];
 
   dependencies = with python3.pkgs; [
     argcomplete
@@ -34,6 +37,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     docutils
     importlib-metadata
     jsonpatch
+    cryptography
     jsonschema
     python-dateutil
     pyyaml
@@ -41,15 +45,21 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     urllib3
   ];
 
-  # Requires tox, many packages, and network access
-  checkPhase = ''
-    $out/bin/custodian --help
+  pythonImportsCheck = [
+    "c7n"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  preVersionCheck = ''
+    version=${lib.versions.pad 3 finalAttrs.version}
   '';
 
   meta = {
     description = "Rules engine for cloud security, cost optimization, and governance";
     homepage = "https://cloudcustodian.io";
     changelog = "https://github.com/cloud-custodian/cloud-custodian/releases/tag/${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ jlesquembre ];
     license = lib.licenses.asl20;
     mainProgram = "custodian";
   };
