From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ucx: fix with cudaSupport
Date: Mon, 10 Nov 2025 09:21:19 +0000
Message-ID: <460294.patch.3f5a60fbb9b5@nixpkgs.nixlore.dev>
In-Reply-To: <460294@nixpkgs.nixlore.dev>
References: <460294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460294/commits/3f5a60fbb9b5219a9e4be6fde0ac00f8da217b91
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/ucx/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uc/ucx/package.nix b/pkgs/by-name/uc/ucx/package.nix
index aecefb06fd48..570ea4737645 100644
--- a/pkgs/by-name/uc/ucx/package.nix
+++ b/pkgs/by-name/uc/ucx/package.nix
@@ -47,8 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "openucx";
     repo = "ucx";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-n3xJmbvUXZzfhotOBJRyH2OEL4NFZIKyB808HwEQSYo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-n3xJmbvUXZzfhotOBJRyH2OEL4NFZIKyB808HwEQSYo=";
   };
 
   outputs = [
@@ -77,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals enableCuda [
     cudaPackages.cuda_cudart
+    cudaPackages.cuda_nvcc
     cudaPackages.cuda_nvml_dev
 
   ]
@@ -102,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-verbs=${lib.getDev rdma-core}"
   ]
   ++ lib.optionals enableCuda [ "--with-cuda=${cudaPackages.cuda_cudart}" ]
-  ++ lib.optional enableRocm "--with-rocm=${rocm}";
+  ++ lib.optionals enableRocm [ "--with-rocm=${rocm}" ];
 
   postInstall = ''
     find $out/lib/ -name "*.la" -exec rm -f \{} \;
