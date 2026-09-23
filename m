From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] amazon-ecr-credential-helper: modernize
Date: Wed, 23 Sep 2026 05:01:10 +0000
Message-ID: <566078.patch.fe9b0473faed@nixpkgs.nixlore.dev>
In-Reply-To: <566078@nixpkgs.nixlore.dev>
References: <566078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566078/commits/fe9b0473faedd25ffcfd91a122d92437ce65d136
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../am/amazon-ecr-credential-helper/package.nix      | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ecr-credential-helper/package.nix b/pkgs/by-name/am/amazon-ecr-credential-helper/package.nix
index 59c140f1a2f3..74e184a80bf1 100644
--- a/pkgs/by-name/am/amazon-ecr-credential-helper/package.nix
+++ b/pkgs/by-name/am/amazon-ecr-credential-helper/package.nix
@@ -2,8 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  testers,
-  amazon-ecr-credential-helper,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -14,7 +13,7 @@ buildGoModule (finalAttrs: {
     owner = "awslabs";
     repo = "amazon-ecr-credential-helper";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-tx5aaz4b4IlXYpHPnMtaZLLLM4UnJnKqYd/zUOgwruc=";
+    hash = "sha256-tx5aaz4b4IlXYpHPnMtaZLLLM4UnJnKqYd/zUOgwruc=";
   };
 
   vendorHash = null;
@@ -27,10 +26,9 @@ buildGoModule (finalAttrs: {
     "-X github.com/awslabs/amazon-ecr-credential-helper/ecr-login/version.Version=${finalAttrs.version}"
   ];
 
-  passthru.tests.version = testers.testVersion {
-    package = amazon-ecr-credential-helper;
-    command = "docker-credential-ecr-login -v";
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "-v";
 
   meta = {
     description = "Amazon ECR Docker Credential Helper is a credential helper for the Docker daemon that makes it easier to use Amazon Elastic Container Registry";
