From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] kustomize: modernize
Date: Wed, 23 Sep 2026 05:01:09 +0000
Message-ID: <566078.patch.e67f96208c8a@nixpkgs.nixlore.dev>
In-Reply-To: <566078@nixpkgs.nixlore.dev>
References: <566078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566078/commits/e67f96208c8ae75a38e541f653740213de4526a6
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ku/kustomize/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ku/kustomize/package.nix b/pkgs/by-name/ku/kustomize/package.nix
index 1dd9d3afbb77..f11c76a868ab 100644
--- a/pkgs/by-name/ku/kustomize/package.nix
+++ b/pkgs/by-name/ku/kustomize/package.nix
@@ -4,8 +4,7 @@
   buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
-  kustomize,
-  testers,
+  versionCheckHook,
 }:
 
 buildGo127Module (finalAttrs: {
@@ -25,7 +24,7 @@ buildGo127Module (finalAttrs: {
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = "kustomize";
-    rev = "kustomize/v${finalAttrs.version}";
+    tag = "kustomize/v${finalAttrs.version}";
     hash = "sha256-eSb1XL8qdSfOKU3IO4epstT/Q1c5X9YQMbJFyd/3xzI=";
   };
 
@@ -43,13 +42,9 @@ buildGo127Module (finalAttrs: {
       --zsh <($out/bin/kustomize completion zsh)
   '';
 
-  passthru.tests = {
-    versionCheck = testers.testVersion {
-      command = "${finalAttrs.meta.mainProgram} version";
-      version = "v${finalAttrs.version}";
-      package = kustomize;
-    };
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
 
   meta = {
     description = "Customization of kubernetes YAML configurations";
