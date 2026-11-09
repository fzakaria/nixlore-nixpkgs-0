From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] cudaPackages.cuda_opencl: use pkgConfigCheckHook
Date: Mon, 09 Nov 2026 05:53:28 +0000
Message-ID: <585270.patch.a28addad649b@nixpkgs.nixlore.dev>
In-Reply-To: <585270@nixpkgs.nixlore.dev>
References: <585270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585270/commits/a28addad649bfb3d8b6a947da6d4c473bae2e30d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../cuda-modules/packages/cuda_opencl.nix          | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_opencl.nix b/pkgs/development/cuda-modules/packages/cuda_opencl.nix
index 50d94e44dbea..aea8ad79817f 100644
--- a/pkgs/development/cuda-modules/packages/cuda_opencl.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_opencl.nix
@@ -1,4 +1,8 @@
-{ buildRedist }:
+{
+  buildRedist,
+  cudaOlder,
+  lib,
+}:
 buildRedist {
   redistName = "cuda";
   pname = "cuda_opencl";
@@ -10,6 +14,11 @@ buildRedist {
     "lib"
   ];
 
+  # Before 13.4 the pkg-config file asks for -lopencl, but the library is libOpenCL.so.
+  postPatch = lib.optionalString (cudaOlder "13.4") ''
+    substituteInPlace share/pkgconfig/opencl-*.pc --replace-fail "-lopencl" "-lOpenCL"
+  '';
+
   meta = {
     description = "Low-level API for heterogeneous computing that runs on CUDA-powered GPUs";
     longDescription = ''
@@ -18,5 +27,8 @@ buildRedist {
       language on a GPU.
     '';
     homepage = "https://developer.nvidia.com/opencl";
+    pkgConfigModules = [
+      "opencl"
+    ];
   };
 }
