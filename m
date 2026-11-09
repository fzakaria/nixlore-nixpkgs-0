From: "sheepforce" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] cp2k: add optional MLIP support via libtorch
Date: Mon, 09 Nov 2026 15:34:02 +0000
Message-ID: <585531.patch.29d1fc211793@nixpkgs.nixlore.dev>
In-Reply-To: <585531@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531/commits/29d1fc211793c5d6b8a866d8bfc6d70900427060
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GLM-5.2 in Kilo-Code 7.8.8
---
 pkgs/by-name/cp/cp2k/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cp/cp2k/package.nix b/pkgs/by-name/cp/cp2k/package.nix
index a4bc5ea50b91..3fc671b37fab 100644
--- a/pkgs/by-name/cp/cp2k/package.nix
+++ b/pkgs/by-name/cp/cp2k/package.nix
@@ -37,9 +37,11 @@
   greenx,
   gmp,
   libwignernj,
+  libtorch-bin,
   addDriverRunpath,
   enableElpa ? false,
   elpa,
+  enableLibtorch ? false,
   cudaPackages,
   rocmPackages,
   newScope,
@@ -218,6 +220,7 @@ stdenv.mkDerivation (finalAttrs: {
     grimmeCmake.sirius
     grimmeCmake.toml-f
   ]
+  ++ lib.optional enableLibtorch libtorch-bin
   ++ lib.optional enableElpa elpa
   ++ lib.optionals (gpuBackend == "cuda") [
     cudaPackages.cuda_cudart
@@ -253,6 +256,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.strings.cmakeBool "CP2K_USE_LIBVDWXC" true)
     (lib.strings.cmakeBool "CP2K_USE_PLUMED" true)
     (lib.strings.cmakeBool "CP2K_USE_GREENX" true)
+    (lib.strings.cmakeBool "CP2K_USE_LIBTORCH" enableLibtorch)
     (lib.strings.cmakeBool "CP2K_USE_ELPA" enableElpa)
     (lib.strings.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
   ]
