From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ucx: add gdrcopy support
Date: Wed, 04 Nov 2026 09:30:17 +0000
Message-ID: <583120.patch.86d79e1b85a9@nixpkgs.nixlore.dev>
In-Reply-To: <583120@nixpkgs.nixlore.dev>
References: <583120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583120/commits/86d79e1b85a9e0472d288ecc4566dd0b04a9eb0f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/ucx/package.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uc/ucx/package.nix b/pkgs/by-name/uc/ucx/package.nix
index 581c39a7ecf1..d1dd609b6709 100644
--- a/pkgs/by-name/uc/ucx/package.nix
+++ b/pkgs/by-name/uc/ucx/package.nix
@@ -18,6 +18,8 @@
   cudaPackages,
   enableRocm ? config.rocmSupport,
   rocmPackages,
+  # gdrcopy support (the `gdr_copy` transport, `libuct_cuda_gdrcopy.so`)
+  withGdrcopy ? enableCuda,
 }:
 
 let
@@ -94,7 +96,9 @@ stdenv.mkDerivation (finalAttrs: {
     cudaPackages.cuda_cudart
     cudaPackages.cuda_nvcc
     cudaPackages.cuda_nvml_dev
-
+  ]
+  ++ lib.optionals withGdrcopy [
+    cudaPackages.gdrcopy
   ]
   ++ lib.optionals enableRocm rocmList;
 
@@ -117,8 +121,15 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-dm"
     "--with-verbs=${lib.getDev rdma-core}"
   ]
-  ++ lib.optionals enableCuda [ "--with-cuda=${cudaPackages.cuda_nvcc}" ]
-  ++ lib.optionals enableRocm [ "--with-rocm=${rocm}" ];
+  ++ lib.optionals enableCuda [
+    "--with-cuda=${cudaPackages.cuda_nvcc}"
+  ]
+  ++ lib.optionals withGdrcopy [
+    "--with-gdrcopy=${lib.getDev cudaPackages.gdrcopy}"
+  ]
+  ++ lib.optionals enableRocm [
+    "--with-rocm=${rocm}"
+  ];
 
   postInstall = ''
     find $out/lib/ -name "*.la" -exec rm -f \{} \;
@@ -141,5 +152,11 @@ stdenv.mkDerivation (finalAttrs: {
     # See: https://github.com/openucx/ucx/issues/9873
     badPlatforms = lib.platforms.loongarch64;
     maintainers = with lib.maintainers; [ markuskowa ];
+    problems = lib.optionalAttrs (withGdrcopy && !enableCuda) {
+      gdrcopy-requires-cuda = {
+        kind = "broken";
+        message = "gdrcopy support (withGdrcopy) requires CUDA support (enableCuda).";
+      };
+    };
   };
 })
