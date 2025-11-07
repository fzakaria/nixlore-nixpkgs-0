From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] cudaPackages.removeStubsFromRunpathHook: remove guard for platform offsets
Date: Fri, 07 Nov 2025 09:39:18 +0000
Message-ID: <459416.patch.85ff7758948c@nixpkgs.nixlore.dev>
In-Reply-To: <459416@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416/commits/85ff7758948c7555bcc6c6d5c2f11057c2569780
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../removeStubsFromRunpathHook.bash                           | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash b/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash
index da55951fa1ca..34a77a2ba43d 100644
--- a/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash
+++ b/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash
@@ -6,10 +6,6 @@ if [[ -n ${removeStubsFromRunpathHookOnce-} ]]; then
   nixDebugLog "skipping sourcing removeStubsFromRunpathHook.bash (hostOffset=$hostOffset) (targetOffset=$targetOffset)" \
     "because it has already been sourced"
   return 0
-elif [[ -n ${strictDeps:-} ]] && ! ((hostOffset == -1 && targetOffset == 0)); then
-  nixDebugLog "skipping sourcing removeStubsFromRunpathHook.bash (hostOffset=$hostOffset) (targetOffset=$targetOffset)" \
-    "because it is not in nativeBuildInputs"
-  return 0
 fi
 
 declare -g removeStubsFromRunpathHookOnce=1
