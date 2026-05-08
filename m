From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/39] aws-sam-cli: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:50:10 +0000
Message-ID: <518115.patch.1f6059c044b1@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/1f6059c044b1eac2fdb36b57210097dcb4573bdb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-sam-cli/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/aw/aws-sam-cli/package.nix b/pkgs/by-name/aw/aws-sam-cli/package.nix
index a51ca8ee3066..de20ba6445fe 100644
--- a/pkgs/by-name/aw/aws-sam-cli/package.nix
+++ b/pkgs/by-name/aw/aws-sam-cli/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   git,
   testers,
@@ -9,7 +9,7 @@
   enableTelemetry ? false,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "aws-sam-cli";
   version = "1.160.0";
   pyproject = true;
@@ -21,7 +21,7 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-IBxnBIgTSpPUNb/4yx3OqA7WFzudzRKgkKCFsJeyx08=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  build-system = with python3Packages; [ setuptools ];
 
   pythonRelaxDeps = [
     "aws_lambda_builders"
@@ -43,7 +43,7 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   dependencies =
-    with python3.pkgs;
+    with python3Packages;
     [
       aws-lambda-builders
       aws-sam-translator
@@ -69,7 +69,7 @@ python3.pkgs.buildPythonApplication rec {
       watchdog
     ]
     ++ (
-      with python3.pkgs.boto3-stubs.optional-dependencies;
+      with python3Packages.boto3-stubs.optional-dependencies;
       lib.concatLists [
         apigateway
         cloudformation
@@ -95,7 +95,7 @@ python3.pkgs.buildPythonApplication rec {
       --prefix PATH : $out/bin:${lib.makeBinPath [ git ]}
   '';
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with python3Packages; [
     filelock
     flaky
     jaraco-text
