From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kustomize: add test case to check returned version
Date: Sat, 30 Aug 2025 00:40:36 +0000
Message-ID: <438451.patch.a4303e0d6373@nixpkgs.nixlore.dev>
In-Reply-To: <438451@nixpkgs.nixlore.dev>
References: <438451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438451/commits/a4303e0d637367dad9d1e054c9e87bb1de4c3c81
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/kustomize/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
index 8f4e4656bde7..5b71777928ef 100644
--- a/pkgs/development/tools/kustomize/default.nix
+++ b/pkgs/development/tools/kustomize/default.nix
@@ -3,6 +3,8 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  kustomize,
+  testers,
 }:
 
 buildGoModule (finalAttrs: {
@@ -40,6 +42,14 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/kustomize completion zsh)
   '';
 
+  passthru.tests = {
+    versionCheck = testers.testVersion {
+      command = "${finalAttrs.meta.mainProgram} version";
+      version = "v${finalAttrs.version}";
+      package = kustomize;
+    };
+  };
+
   meta = {
     description = "Customization of kubernetes YAML configurations";
     mainProgram = "kustomize";
