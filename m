From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sirius: fix rocm build support
Date: Mon, 23 Nov 2026 13:37:07 +0000
Message-ID: <592129.patch.c146d219f0e9@nixpkgs.nixlore.dev>
In-Reply-To: <592129@nixpkgs.nixlore.dev>
References: <592129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592129/commits/c146d219f0e986502042898ab67431387ca8f3e9
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sirius/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sirius/package.nix b/pkgs/by-name/si/sirius/package.nix
index 9acbef320211..464a0cca5909 100644
--- a/pkgs/by-name/si/sirius/package.nix
+++ b/pkgs/by-name/si/sirius/package.nix
@@ -100,6 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ]
   ++ lib.optionals (gpuBackend == "cuda") [ cudaPackages.cuda_nvcc ]
+  ++ lib.optionals (gpuBackend == "rocm") [ rocmPackages.clr ]
   ++ lib.optionals enablePython [ pythonPackages.python ];
 
   buildInputs = [
@@ -185,7 +186,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (gpuBackend == "rocm") [
     "-DSIRIUS_USE_ROCM=ON"
-    "-DHIP_ROOT_DIR=${rocmPackages.clr}"
   ]
   ++ lib.optionals enablePython [
     "-DSIRIUS_CREATE_PYTHON_MODULE=ON"
