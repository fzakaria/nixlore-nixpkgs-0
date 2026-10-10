From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] awscli2: modernize
Date: Sat, 10 Oct 2026 13:23:01 +0000
Message-ID: <572486.patch.18ff142f92fc@nixpkgs.nixlore.dev>
In-Reply-To: <572486@nixpkgs.nixlore.dev>
References: <572486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572486/commits/18ff142f92fc7f42b9b7f622753fb1e92786ca6e
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awscli2/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index d17e70e4da48..1f65a0d73eb2 100644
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
   version = "2.38.1"; # N.B: if you change this, check if overrides are still up-to-date
   pyproject = true;
@@ -61,7 +60,7 @@ py.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-cli";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-GE8QpUdFmd1QqhtDwcVxGVcrGQH6ktXWlP8hVQiy7tc=";
   };
 
@@ -189,6 +188,9 @@ py.pkgs.buildPythonApplication rec {
     "awscli"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru = {
     python = py; # for aws_shell
     updateScript = nix-update-script {
@@ -198,17 +200,12 @@ py.pkgs.buildPythonApplication rec {
         "^(2\\..*)"
       ];
     };
-    tests.version = testers.testVersion {
-      package = awscli2;
-      command = "aws --version";
-      inherit version;
-    };
   };
 
   meta = {
     description = "Unified tool to manage your AWS services";
     homepage = "https://aws.amazon.com/cli/";
-    changelog = "https://github.com/aws/aws-cli/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/aws/aws-cli/blob/${finalAttrs.version}/CHANGELOG.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       davegallant
@@ -217,4 +214,4 @@ py.pkgs.buildPythonApplication rec {
     ];
     mainProgram = "aws";
   };
-}
+})
