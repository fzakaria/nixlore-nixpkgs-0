From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] awscli2: modernize
Date: Wed, 23 Sep 2026 05:01:11 +0000
Message-ID: <566078.patch.227218c5873d@nixpkgs.nixlore.dev>
In-Reply-To: <566078@nixpkgs.nixlore.dev>
References: <566078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566078/commits/227218c5873db1247052bd9936186c0e72011345
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/aw/awscli2/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index 19818ff527ed..64bc0e4ca03e 100644
--- a/pkgs/by-name/aw/awscli2/package.nix
+++ b/pkgs/by-name/aw/awscli2/package.nix
@@ -8,8 +8,7 @@
   fetchpatch,
   installShellFiles,
   nix-update-script,
-  testers,
-  awscli2,
+  versionCheckHook,
   addBinToPathHook,
   writableTmpDirAsHomeHook,
   cacert,
@@ -53,7 +52,7 @@ let
   };
 
 in
-py.pkgs.buildPythonApplication rec {
+py.pkgs.buildPythonApplication (finalAttrs: {
   pname = "awscli2";
   version = "2.36.31"; # N.B: if you change this, check if overrides are still up-to-date
   pyproject = true;
@@ -61,7 +60,7 @@ py.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-cli";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-OTLezXSBAlgyrd7O8MGWsylBSOYxb01ljINbpLhLWDE=";
   };
 
@@ -193,17 +192,15 @@ py.pkgs.buildPythonApplication rec {
         "^(2\\.(.*))"
       ];
     };
-    tests.version = testers.testVersion {
-      package = awscli2;
-      command = "aws --version";
-      inherit version;
-    };
   };
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Unified tool to manage your AWS services";
     homepage = "https://aws.amazon.com/cli/";
-    changelog = "https://github.com/aws/aws-cli/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/aws/aws-cli/blob/${finalAttrs.version}/CHANGELOG.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       davegallant
@@ -212,4 +209,4 @@ py.pkgs.buildPythonApplication rec {
     ];
     mainProgram = "aws";
   };
-}
+})
