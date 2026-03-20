From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] awscli: cleanup
Date: Fri, 20 Mar 2026 21:16:24 +0000
Message-ID: <501769.patch.49fb31ed799a@nixpkgs.nixlore.dev>
In-Reply-To: <501769@nixpkgs.nixlore.dev>
References: <501769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501769/commits/49fb31ed799a568fd49b415390c6049d046c9436
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awscli/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
index 3e18a1e9b065..7eb4ed29690a 100644
--- a/pkgs/by-name/aw/awscli/package.nix
+++ b/pkgs/by-name/aw/awscli/package.nix
@@ -7,10 +7,11 @@
   nix-update-script,
   testers,
   awscli,
+  versionCheckHook,
 }:
 
 let
-  self = python3Packages.buildPythonApplication rec {
+  self = python3Packages.buildPythonApplication (finalAttrs: {
     pname = "awscli";
     # N.B: if you change this, change botocore and boto3 to a matching version too
     # check e.g. https://github.com/aws/aws-cli/blob/1.33.21/setup.py
@@ -20,7 +21,7 @@ let
     src = fetchFromGitHub {
       owner = "aws";
       repo = "aws-cli";
-      tag = version;
+      tag = finalAttrs.version;
       hash = "sha256-yQFK1YjehmACZGMXfMQLc5OiiIGDO08OtwFSpaRyi58=";
     };
 
@@ -62,32 +63,31 @@ let
       runHook preInstallCheck
 
       $out/bin/aws --version | grep "${python3Packages.botocore.version}"
-      $out/bin/aws --version | grep "${version}"
+      $out/bin/aws --version | grep "${finalAttrs.version}"
 
       runHook postInstallCheck
     '';
 
+    nativeInstallCheckInputs = [
+      versionCheckHook
+    ];
+
     passthru = {
       python = python3Packages.python; # for aws_shell
       updateScript = nix-update-script {
         extraArgs = [ "--version=skip" ];
       };
-      tests.version = testers.testVersion {
-        package = awscli;
-        command = "aws --version";
-        inherit version;
-      };
     };
 
     meta = {
       homepage = "https://aws.amazon.com/cli/";
-      changelog = "https://github.com/aws/aws-cli/blob/${version}/CHANGELOG.rst";
+      changelog = "https://github.com/aws/aws-cli/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
       description = "Unified tool to manage your AWS services";
       license = lib.licenses.asl20;
       mainProgram = "aws";
       maintainers = with lib.maintainers; [ anthonyroussel ];
     };
-  };
+  });
 in
 assert self ? pythonRelaxDeps -> !(lib.elem "botocore" self.pythonRelaxDeps);
 self
