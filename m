From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cudaPackages.libcudla: tidy expression for pre-CUDA 12
Date: Thu, 15 Jan 2026 20:46:51 +0000
Message-ID: <480474.patch.9d42b4687c81@nixpkgs.nixlore.dev>
In-Reply-To: <480474@nixpkgs.nixlore.dev>
References: <480474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480474/commits/9d42b4687c81780b96d2d9f5990e79f5c33149b2
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/packages/libcudla.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/libcudla.nix b/pkgs/development/cuda-modules/packages/libcudla.nix
index a24a06b80b36..10c81dfbbb40 100644
--- a/pkgs/development/cuda-modules/packages/libcudla.nix
+++ b/pkgs/development/cuda-modules/packages/libcudla.nix
@@ -1,7 +1,7 @@
 {
   backendStdenv,
   buildRedist,
-  cudaMajorMinorVersion,
+  cudaOlder,
   lib,
 }:
 buildRedist {
@@ -19,7 +19,7 @@ buildRedist {
   autoPatchelfIgnoreMissingDeps = [
     "libnvcudla.so"
   ]
-  ++ lib.optionals (cudaMajorMinorVersion == "11.8") [
+  ++ lib.optionals (cudaOlder "12") [
     "libcuda.so.1"
     "libnvdla_runtime.so"
   ];
@@ -27,12 +27,7 @@ buildRedist {
   platformAssertions = [
     {
       message = "Only Xavier (7.2) and Orin (8.7) Jetson devices are supported";
-      assertion =
-        let
-          inherit (backendStdenv) hasJetsonCudaCapability requestedJetsonCudaCapabilities;
-        in
-        hasJetsonCudaCapability
-        -> (lib.subtractLists [ "7.2" "8.7" ] requestedJetsonCudaCapabilities == [ ]);
+      assertion = lib.subtractLists [ "7.2" "8.7" ] backendStdenv.cudaCapabilities == [ ];
     }
   ];
 }
