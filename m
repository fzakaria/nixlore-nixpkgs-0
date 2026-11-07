From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libfabric: add libefa, cudaSupport
Date: Sat, 07 Nov 2026 02:29:33 +0000
Message-ID: <584243.patch.e59a42b712c2@nixpkgs.nixlore.dev>
In-Reply-To: <584243@nixpkgs.nixlore.dev>
References: <584243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584243/commits/e59a42b712c29d5e81217263b2d0cd13c7d6b108
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libfabric/package.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libfabric/package.nix b/pkgs/by-name/li/libfabric/package.nix
index c5d4e07c30e1..3dcff00bcf06 100644
--- a/pkgs/by-name/li/libfabric/package.nix
+++ b/pkgs/by-name/li/libfabric/package.nix
@@ -6,9 +6,14 @@
   autoreconfHook,
   enablePsm2 ? (stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isLinux),
   libpsm2,
-  enableOpx ? (stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isLinux),
+  enableOpx ? (stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isLinux && !cudaSupport),
   libuuid,
   numactl,
+  rdma-core,
+  enableEfa ? stdenv.hostPlatform.isLinux,
+  config,
+  cudaSupport ? config.cudaSupport,
+  cudaPackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,11 +48,22 @@ stdenv.mkDerivation (finalAttrs: {
       libuuid
       numactl
     ]
-    ++ lib.optionals enablePsm2 [ libpsm2 ];
+    ++ lib.optionals enablePsm2 [ libpsm2 ]
+    ++ lib.optionals enableEfa [ rdma-core ]
+    ++ lib.optionals cudaSupport (
+      with cudaPackages;
+      [
+        cuda_cudart
+        cuda_nvml_dev
+      ]
+    );
 
   configureFlags = [
-    (if enablePsm2 then "--enable-psm2=${libpsm2}" else "--disable-psm2")
-    (if enableOpx then "--enable-opx" else "--disable-opx")
+    (lib.enableFeatureAs enablePsm2 "psm2" libpsm2)
+    (lib.enableFeature enableOpx "opx")
+    (lib.enableFeature enableEfa "efa")
+    (lib.enableFeature cudaSupport "cuda-dlopen")
+    (lib.withFeatureAs cudaSupport "cuda" (lib.getDev cudaPackages.cuda_cudart))
   ];
 
   meta = {
