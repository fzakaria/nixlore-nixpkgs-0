From: "Thibault Gagnaux" <thibault.gagnaux@bit.admin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] task-master-ai: fix build on linux
Date: Thu, 04 Sep 2025 13:47:46 +0000
Message-ID: <440171.patch.ec75d729fa33@nixpkgs.nixlore.dev>
In-Reply-To: <440171@nixpkgs.nixlore.dev>
References: <440171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440171/commits/ec75d729fa33af77dafee603bfc2ec739df93115
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides, it also adds the `versionCheckHook`.
---
 pkgs/by-name/ta/task-master-ai/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ta/task-master-ai/package.nix b/pkgs/by-name/ta/task-master-ai/package.nix
index bf33addd584d..23643f7f4a89 100644
--- a/pkgs/by-name/ta/task-master-ai/package.nix
+++ b/pkgs/by-name/ta/task-master-ai/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   nodejs,
   nix-update-script,
+  versionCheckHook,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "task-master-ai";
@@ -20,6 +21,8 @@ buildNpmPackage (finalAttrs: {
 
   dontNpmBuild = true;
 
+  npmFlags = [ "--ignore-scripts" ];
+
   makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ nodejs ]}" ];
 
   passthru.updateScript = nix-update-script { };
@@ -34,6 +37,11 @@ buildNpmPackage (finalAttrs: {
     PUPPETEER_SKIP_DOWNLOAD = 1;
   };
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/task-master";
+  versionCheckProgramArg = "--version";
+
   meta = with lib; {
     description = "Node.js agentic AI workflow orchestrator";
     homepage = "https://task-master.dev";
