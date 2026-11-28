From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gopodder: switch to nix-update-script
Date: Sat, 28 Nov 2026 19:31:23 +0000
Message-ID: <594682.patch.2fe7c655819f@nixpkgs.nixlore.dev>
In-Reply-To: <594682@nixpkgs.nixlore.dev>
References: <594682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594682/commits/2fe7c655819f399b33e9b3f81307918ff0d68f61
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopodder/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gopodder/package.nix b/pkgs/by-name/go/gopodder/package.nix
index 1869f642a9da..ac415d9ba38c 100644
--- a/pkgs/by-name/go/gopodder/package.nix
+++ b/pkgs/by-name/go/gopodder/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildGo127Module,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   versionCheckHook,
 }:
 # Temporary until buildGoModule updates to 1.27
@@ -38,9 +38,7 @@ buildGo127Module (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Self-hostable podcast synchronization server compatible with the gPodder API";
