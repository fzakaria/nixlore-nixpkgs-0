From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] suitesparse: remove ? null, remove empty list
Date: Tue, 07 Apr 2026 03:56:27 +0000
Message-ID: <507472.patch.5957cf94ee00@nixpkgs.nixlore.dev>
In-Reply-To: <507472@nixpkgs.nixlore.dev>
References: <507472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507472/commits/5957cf94ee00cf1e30f7df5fc42aaaf334aa83b2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/suitesparse/default.nix      | 19 +++++++++----------
 pkgs/top-level/all-packages.nix               |  4 +---
 2 files changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
index d9ae4221d718..4cb0c4260e6c 100644
--- a/pkgs/development/libraries/science/math/suitesparse/default.nix
+++ b/pkgs/development/libraries/science/math/suitesparse/default.nix
@@ -12,7 +12,7 @@
   config,
   enableCuda ? config.cudaSupport,
   cudaPackages,
-  openmp ? null,
+  llvmPackages,
 }@inputs:
 
 let
@@ -36,14 +36,13 @@ effectiveStdenv.mkDerivation rec {
     sha256 = "sha256-Anen1YtXsSPhk8DpA4JtADIz9m8oXFl9umlkb4iImf8=";
   };
 
-  nativeBuildInputs = [
-  ]
-  ++ lib.optionals effectiveStdenv.hostPlatform.isDarwin [
-    fixDarwinDylibNames
-  ]
-  ++ lib.optionals enableCuda [
-    cudaPackages.cuda_nvcc
-  ];
+  nativeBuildInputs =
+    lib.optionals effectiveStdenv.hostPlatform.isDarwin [
+      fixDarwinDylibNames
+    ]
+    ++ lib.optionals enableCuda [
+      cudaPackages.cuda_nvcc
+    ];
 
   # Use compatible indexing for lapack and blas used
   buildInputs =
@@ -57,7 +56,7 @@ effectiveStdenv.mkDerivation rec {
       mpfr
     ]
     ++ lib.optionals effectiveStdenv.cc.isClang [
-      openmp
+      llvmPackages.openmp
     ]
     ++ lib.optionals enableCuda [
       cudaPackages.cuda_cudart
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c6306892b86..137e33c59f98 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11627,9 +11627,7 @@ with pkgs;
     lapack = lapack-ilp64;
   };
 
-  suitesparse_5_3 = callPackage ../development/libraries/science/math/suitesparse {
-    inherit (llvmPackages) openmp;
-  };
+  suitesparse_5_3 = callPackage ../development/libraries/science/math/suitesparse { };
   suitesparse = suitesparse_5_3;
 
   trilinos-mpi = trilinos.override { withMPI = true; };
