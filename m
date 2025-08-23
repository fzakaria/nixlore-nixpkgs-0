From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Work in progress
Date: Sat, 23 Aug 2025 19:25:44 +0000
Message-ID: <436269.patch.b298753beb95@nixpkgs.nixlore.dev>
In-Reply-To: <436269@nixpkgs.nixlore.dev>
References: <436269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436269/commits/b298753beb950b7b39da357511b4b581de70904d
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index e9f7fd443a7b..d196499eebf3 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -551,6 +551,12 @@ let
     ];
     HiCParser = [ pkgs.zlib ];
     yyjsonr = with pkgs; [ zlib.dev ];
+    RbowtieCuda = with pkgs; [
+      cmake
+      cudaPackages.cuda_nvcc
+      cudaPackages.cuda_cudart
+      rocmPackages.hip-common
+    ];
     RNifti = with pkgs; [ zlib.dev ];
     RNiftyReg = with pkgs; [ zlib.dev ];
     highs = [
@@ -2007,6 +2013,16 @@ let
       postPatch = "patchShebangs configure";
     });
 
+    RbowtieCuda = old.RbowtieCuda.overrideAttrs (attrs: {
+      env.rocthrust_DIR = "${lib.getDev pkgs.rocmPackages.rocthrust}/lib/cmake/rocthrust";
+      env.rocprim_DIR = "${lib.getDev pkgs.rocmPackages.rocprim}/lib/cmake/rocprim";
+      postPatch = ''
+        substituteInPlace src/nvbio/CMakeLists.txt \
+        --replace-fail "Thrust REQUIRED" "rocthrust REQUIRED"
+        # --replace-fail "hip REQUIRED" "HIP REQUIRED"
+      '';
+    });
+
     RcppArmadillo = old.RcppArmadillo.overrideAttrs (attrs: {
       patchPhase = "patchShebangs configure";
     });
@@ -2194,6 +2210,7 @@ let
       '';
     });
 
+
     Rhisat2 = old.Rhisat2.overrideAttrs (attrs: {
       enableParallelBuilding = false;
     });
