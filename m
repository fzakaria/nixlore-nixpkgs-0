From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] cudaPackages.removeStubsFromRunpathHook: make comment more terse
Date: Fri, 07 Nov 2025 09:39:20 +0000
Message-ID: <459416.patch.d2f2407e650c@nixpkgs.nixlore.dev>
In-Reply-To: <459416@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416/commits/d2f2407e650cce7d8144324023087d2bda132588
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../removeStubsFromRunpathHook.bash                           | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash b/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash
index 34a77a2ba43d..56ea1b9bd585 100644
--- a/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash
+++ b/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash
@@ -60,9 +60,7 @@ removeStubsFromRunpath() {
   # NOTE: Always pre-increment since (( 0 )) sets an exit code of 1.
   for runpathEntry in "${origRunpathEntries[@]}"; do
     case $runpathEntry in
-    # NOTE: This assumes all CUDA redistributables with stubs use cudaNamePrefix in name;
-    # that should be safe given the redistributables are built with buildRedist, which does
-    # this automatically.
+    # NOTE: This assumes stubs have "-cuda" (`cudaNamePrefix` in `buildRedist`) in name.
     # Match on (sub)directories named stubs or lib inside a stubs output.
     *-cuda*/stubs|*-cuda*-stubs/lib*)
       if ((driverLinkLibSightings)); then
