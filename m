From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cp2k: fix rocm build support
Date: Mon, 23 Nov 2026 13:37:08 +0000
Message-ID: <592129.patch.0e0562ff71e0@nixpkgs.nixlore.dev>
In-Reply-To: <592129@nixpkgs.nixlore.dev>
References: <592129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592129/commits/0e0562ff71e0142af5b4f03257f8d9ba2739d481
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cp2k/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cp/cp2k/package.nix b/pkgs/by-name/cp/cp2k/package.nix
index 3fc671b37fab..ed43acdc0193 100644
--- a/pkgs/by-name/cp/cp2k/package.nix
+++ b/pkgs/by-name/cp/cp2k/package.nix
@@ -188,6 +188,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (gpuBackend == "cuda") [
     cudaPackages.cuda_nvcc
     addDriverRunpath
+  ]
+  ++ lib.optionals (gpuBackend == "rocm") [
+    rocmPackages.clr
   ];
 
   buildInputs = [
