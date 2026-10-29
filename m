From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ovhcloud-cli: enable _structuredAttrs, use versionCheckHook
Date: Thu, 29 Oct 2026 01:49:55 +0000
Message-ID: <580344.patch.b8e329985781@nixpkgs.nixlore.dev>
In-Reply-To: <580344@nixpkgs.nixlore.dev>
References: <580344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580344/commits/b8e329985781a096967a6b24976ad6de041fccc9
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/ovhcloud-cli/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ov/ovhcloud-cli/package.nix b/pkgs/by-name/ov/ovhcloud-cli/package.nix
index 223f75c59bf9..74e2d4c1a7af 100644
--- a/pkgs/by-name/ov/ovhcloud-cli/package.nix
+++ b/pkgs/by-name/ov/ovhcloud-cli/package.nix
@@ -4,13 +4,15 @@
   buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
-  testers,
+  versionCheckHook,
 }:
 
 buildGo127Module (finalAttrs: {
   pname = "ovhcloud-cli";
   version = "0.16.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ovh";
     repo = "ovhcloud-cli";
@@ -39,14 +41,13 @@ buildGo127Module (finalAttrs: {
       --zsh <($out/bin/ovhcloud completion zsh)
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    command = "ovhcloud version";
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
 
   meta = {
     homepage = "https://github.com/ovh/ovhcloud-cli";
-    changelog = "https://github.com/ovh/ovhcloud-cli/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/ovh/ovhcloud-cli/releases/tag/${finalAttrs.src.tag}";
     description = "Command Line Interface to manage your OVHcloud services";
     mainProgram = "ovhcloud";
     license = lib.licenses.asl20;
