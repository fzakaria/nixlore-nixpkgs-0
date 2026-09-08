From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.expert: 0.1.9 -> 0.1.10
Date: Tue, 08 Sep 2026 17:59:10 +0000
Message-ID: <561348.patch.a660965fd788@nixpkgs.nixlore.dev>
In-Reply-To: <561348@nixpkgs.nixlore.dev>
References: <561348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561348/commits/a660965fd7885a11669776b6095475ede6d76624
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/expert-lsp/expert/blob/v0.1.10/CHANGELOG.md
---
 .../beam-modules/expert/default.nix           | 22 +++++++------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/beam-modules/expert/default.nix b/pkgs/development/beam-modules/expert/default.nix
index 65f7b739e012..a313b7a4945d 100644
--- a/pkgs/development/beam-modules/expert/default.nix
+++ b/pkgs/development/beam-modules/expert/default.nix
@@ -4,25 +4,24 @@
   fetchMixDeps,
   lib,
   mixRelease,
-  nix-update,
-  writeShellApplication,
+  nix-update-script,
 }:
 
 mixRelease (finalAttrs: {
   pname = "expert";
-  version = "0.1.9";
+  version = "0.1.10";
 
   src = fetchFromGitHub {
     owner = "expert-lsp";
     repo = "expert";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TcYSO+CY4ZC4uC6k5OhKFKwv70preoILHAan3KZlUqQ=";
+    hash = "sha256-aMkJ3wnnpQwZptQ8xSWuFel+nHhZtf2wBBt9E57Gr/g=";
   };
 
   mixFodDeps = fetchMixDeps {
     pname = "mix-deps-${finalAttrs.pname}";
     inherit (finalAttrs) src version;
-    hash = "sha256-N2krs4NNWytrN3K8lR5IGGroXVNuBzjks6IoD9D1rPM=";
+    hash = "sha256-IKAp+FSDEl+cGugxRvZ/We2rYDq8DaA88goFADQ5OKU=";
 
     preConfigure = ''
       cd apps/expert
@@ -35,7 +34,7 @@ mixRelease (finalAttrs: {
     pname = "mix-deps-expert-engine";
 
     inherit (finalAttrs) src version;
-    hash = "sha256-evYg/yRk6ymV75kuWpY0pFODWWopozjnFHUa9MOFN/A=";
+    hash = "sha256-wpU4BUzyEEDlKI9SFjKT/NybqB7RF/ilQoTQk3oXN1A=";
 
     preConfigure = ''
       cd apps/engine
@@ -57,14 +56,9 @@ mixRelease (finalAttrs: {
   removeCookie = false;
 
   passthru = {
-    updateScript = lib.getExe (writeShellApplication {
-      name = "expert-update-script";
-      runtimeInputs = [ nix-update ];
-      text = ''
-        nix-update beamPackages.expert
-        nix-update beamPackages.expert.engineDeps
-      '';
-    });
+    updateScript = nix-update-script {
+      extraArgs = [ "--subpackage=engineDeps" ];
+    };
   };
 
   meta = {
