From: "Ross Carter" <rcarter@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudnn: fix cross compilation
Date: Mon, 26 Oct 2026 19:40:10 +0000
Message-ID: <579360.patch.9033bb558569@nixpkgs.nixlore.dev>
In-Reply-To: <579360@nixpkgs.nixlore.dev>
References: <579360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579360/commits/9033bb5585693940778657c04e273a18e74fea62
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/cudnn.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudnn.nix b/pkgs/development/cuda-modules/packages/cudnn.nix
index f7a68876382a..011ae4b367ba 100644
--- a/pkgs/development/cuda-modules/packages/cudnn.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn.nix
@@ -5,7 +5,7 @@
   lib,
   libcublas,
   cuda_nvrtc,
-  patchelf,
+  buildPackages,
   zlib,
 }:
 buildRedist (
@@ -39,8 +39,8 @@ buildRedist (
     # exist in CuDNN 8.
     # NOTE: Versions from CUDNN releases have four components.
     postFixup = lib.optionalString (cudnnAtLeast "8" && cudnnOlder "9") ''
-      ${lib.getExe patchelf} ''${!outputLib:?}/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so
-      ${lib.getExe patchelf} ''${!outputLib:?}/lib/libcudnn_ops_infer.so --add-needed libcublas.so --add-needed libcublasLt.so
+      ${lib.getExe buildPackages.patchelf} ''${!outputLib:?}/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so
+      ${lib.getExe buildPackages.patchelf} ''${!outputLib:?}/lib/libcudnn_ops_infer.so --add-needed libcublas.so --add-needed libcublasLt.so
     '';
 
     # From 9.27.0, libcudnn_engines_runtime_compiled links directly against the driver library, which is provided at
