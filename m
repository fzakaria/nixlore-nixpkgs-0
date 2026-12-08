From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fabric-ai: add version test
Date: Tue, 08 Dec 2026 17:23:49 +0000
Message-ID: <599498.patch.c5c18a4e60f0@nixpkgs.nixlore.dev>
In-Reply-To: <599498@nixpkgs.nixlore.dev>
References: <599498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599498/commits/c5c18a4e60f037e5033e831f6a87ac07a5dd0739
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fabric-ai/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fabric-ai/package.nix b/pkgs/by-name/fa/fabric-ai/package.nix
index 7a3219862052..df5109fe665b 100644
--- a/pkgs/by-name/fa/fabric-ai/package.nix
+++ b/pkgs/by-name/fa/fabric-ai/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  testers,
   nix-update-script,
 }:
 
@@ -36,7 +37,13 @@ buildGoModule (finalAttrs: {
       --fish ./completions/fabric.fish
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      version = finalAttrs.src.tag;
+    };
+  };
 
   meta = {
     description = "Fabric is an open-source framework for augmenting humans using AI. It provides a modular framework for solving specific problems using a crowdsourced set of AI prompts that can be used anywhere";
