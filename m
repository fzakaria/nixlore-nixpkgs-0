From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] onnxruntime: only add cuda_nvcc to disallowedRequisites when cudaSupport is enabled
Date: Wed, 05 Nov 2025 21:34:19 +0000
Message-ID: <458949.patch.6f1f7163f758@nixpkgs.nixlore.dev>
In-Reply-To: <458949@nixpkgs.nixlore.dev>
References: <458949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458949/commits/6f1f7163f758d365fe562ccadc42a9618ac6e5a5
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 7325b481285f..52610ed7ca2a 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -325,7 +325,7 @@ effectiveStdenv.mkDerivation rec {
   postFixup = lib.optionalString cudaSupport ''
     remove-references-to -t "${lib.getBin cuda_nvcc}" ''${!outputLib}/lib/libonnxruntime_providers_cuda.so
   '';
-  disallowedRequisites = [ (lib.getBin cuda_nvcc) ];
+  disallowedRequisites = lib.optionals cudaSupport [ (lib.getBin cuda_nvcc) ];
 
   passthru = {
     inherit cudaSupport cudaPackages ncclSupport; # for the python module
