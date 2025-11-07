From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] cudaPackages.buildRedist: check stubs output for removeStubsFromRunpathHook
Date: Fri, 07 Nov 2025 09:39:23 +0000
Message-ID: <459416.patch.4944bbd7ae60@nixpkgs.nixlore.dev>
In-Reply-To: <459416@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416/commits/4944bbd7ae604d82e48c5f894abe89e67b5d20f5
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash b/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash
index afd838df4e31..2a2ca6d257a4 100644
--- a/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash
+++ b/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash
@@ -157,7 +157,8 @@ checkCudaHasStubsIffIncludeRemoveStubsFromRunpathHook() {
 
   for outputName in $(getAllOutputNames); do
     hasStubs=0
-    if find "${!outputName:?}" -mindepth 1 -type d -name stubs -print -quit | grep --silent .; then
+    if [[ $outputName == "stubs" ]] ||
+      find "${!outputName:?}" -mindepth 1 -type d -name stubs -print -quit | grep --silent .; then
       hasStubs=1
     fi
 
