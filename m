From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/99] cudaPackages.cuda_nvcc: provide a single output
Date: Thu, 28 Aug 2025 00:24:20 +0000
Message-ID: <437723.patch.ef442c3958be@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/ef442c3958be37c09403f095886ff145788fa521
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/packages/cuda_nvcc.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
index 993c92c778de..47906b5977c1 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
@@ -12,17 +12,10 @@ buildRedist (finalAttrs: {
   redistName = "cuda";
   pname = "cuda_nvcc";
 
-  # NOTE: May need to restrict cuda_nvcc to a single output to avoid breaking consumers which expect NVCC
-  # to be within a single directory structure. This happens partly because NVCC is also home to NVVM.
+  # NOTE: We restrict cuda_nvcc to a single output to avoid breaking consumers which expect NVCC to be within a single
+  # directory structure. This happens partly because NVCC is also home to NVVM.
   outputs = [
     "out"
-  ]
-  # CUDA 13.0 has essentially nothing other than binaries.
-  ++ lib.optionals (cudaOlder "13.0") [
-    "bin"
-    "dev"
-    "include"
-    "static"
   ];
 
   # The nvcc and cicc binaries contain hard-coded references to /usr
@@ -134,7 +127,6 @@ buildRedist (finalAttrs: {
       # Fixup the nvcc.profile to use the correct paths for NVVM.
       # NOTE: In our replacement substitution, we use double quotes to allow for variable expansion.
       # NOTE: We use a trailing slash only on the NVVM directory replacement to prevent partial matches.
-      # + lib.optionalString (cudaOlder "13.0") ''
       + ''
         nixLog "patching nvcc.profile to use the correct NVVM paths"
         substituteInPlace "''${!outputBin:?}/bin/nvcc.profile" \
