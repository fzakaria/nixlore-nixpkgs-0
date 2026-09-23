From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bitsandbytes: fix missing `cudaPackages.cuda_crt` dependency
Date: Wed, 23 Sep 2026 20:10:21 +0000
Message-ID: <566305.patch.874e644f7895@nixpkgs.nixlore.dev>
In-Reply-To: <566305@nixpkgs.nixlore.dev>
References: <566305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566305/commits/874e644f78951f4247d9ba85bee1bfe47335b43c
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bitsandbytes/default.nix   | 27 ++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
index 3803a930476d..cdfe52f85815 100644
--- a/pkgs/development/python-modules/bitsandbytes/default.nix
+++ b/pkgs/development/python-modules/bitsandbytes/default.nix
@@ -40,18 +40,21 @@ let
 
   # NOTE: torchvision doesn't use cudnn; torch does!
   #   For this reason it is not included.
-  cuda-common-redist = with cudaPackages; [
-    (lib.getDev cccl) # <thrust/*>
-    (lib.getDev libcublas) # cublas_v2.h
-    (lib.getLib libcublas)
-    (lib.getInclude libcublas) # cublasLt.h
-    libcurand
-    libcusolver # cusolverDn.h
-    (lib.getDev libcusparse) # cusparse.h
-    (lib.getLib libcusparse) # cusparse.h
-    (lib.getInclude libcusparse) # cusparse.h
-    (lib.getDev cuda_cudart) # cuda_runtime.h cuda_runtime_api.h
-  ];
+  cuda-common-redist =
+    with cudaPackages;
+    [
+      (lib.getDev cccl) # <thrust/*>
+      (lib.getDev libcublas) # cublas_v2.h
+      (lib.getLib libcublas)
+      (lib.getInclude libcublas) # cublasLt.h
+      libcurand
+      libcusolver # cusolverDn.h
+      (lib.getDev libcusparse) # cusparse.h
+      (lib.getLib libcusparse) # cusparse.h
+      (lib.getInclude libcusparse) # cusparse.h
+      (lib.getDev cuda_cudart) # cuda_runtime.h cuda_runtime_api.h
+    ]
+    ++ lib.optionals cudaPackages.cuda_crt.meta.available [ cuda_crt ];
 
   cuda-native-redist = symlinkJoin {
     name = "cuda-native-redist-${cudaMajorMinorVersion}";
