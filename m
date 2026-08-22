From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kustomize-lint: modernize
Date: Sat, 22 Aug 2026 05:03:01 +0000
Message-ID: <555296.patch.5ea6e97a1311@nixpkgs.nixlore.dev>
In-Reply-To: <555296@nixpkgs.nixlore.dev>
References: <555296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555296/commits/5ea6e97a13119858cf90c187be849b1d2bb1cb47
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ku/kustomize-lint/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ku/kustomize-lint/package.nix b/pkgs/by-name/ku/kustomize-lint/package.nix
index f08ad2aae437..8592b24ffadc 100644
--- a/pkgs/by-name/ku/kustomize-lint/package.nix
+++ b/pkgs/by-name/ku/kustomize-lint/package.nix
@@ -2,18 +2,17 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  kustomize-lint,
-  testers,
+  versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "kustomize-lint";
   version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "groq";
     repo = "kustomize-lint";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-zVtF66A7w0RtEzZ9MNA4dqgxQUtpiUqcmnjslm4NxaE=";
   };
 
@@ -23,20 +22,17 @@ buildGoModule rec {
 
   ldflags = [
     "-s"
-    "-w"
   ];
 
-  passthru.tests.version = testers.testVersion {
-    package = kustomize-lint;
-    command = "kustomize-lint --version";
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "Linter for Kustomize configuration files";
     homepage = "https://github.com/groq/kustomize-lint";
-    changelog = "https://github.com/groq/kustomize-lint/releases/tag/v${version}";
+    changelog = "https://github.com/groq/kustomize-lint/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ matanyall ];
     mainProgram = "kustomize-lint";
   };
-}
+})
