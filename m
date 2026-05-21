From: "Haonan Chen" <chn@chn.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sirius: fix build with rocm support
Date: Thu, 21 May 2026 10:07:27 +0000
Message-ID: <522605.patch.b78d988f3344@nixpkgs.nixlore.dev>
In-Reply-To: <522605@nixpkgs.nixlore.dev>
References: <522605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522605/commits/b78d988f33449dacd438a15db6aefbcb41f0982a
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sirius/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/si/sirius/package.nix b/pkgs/by-name/si/sirius/package.nix
index 102acd62b3ff..7106069f47db 100644
--- a/pkgs/by-name/si/sirius/package.nix
+++ b/pkgs/by-name/si/sirius/package.nix
@@ -106,6 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (gpuBackend == "rocm") [
     rocmPackages.clr
     rocmPackages.rocblas
+    rocmPackages.rocsolver
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     llvmPackages.openmp
