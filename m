From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] digikam: remove redundant cuda toolkit cmake flag
Date: Wed, 02 Dec 2026 14:10:04 +0000
Message-ID: <596617.patch.42b330924061@nixpkgs.nixlore.dev>
In-Reply-To: <596617@nixpkgs.nixlore.dev>
References: <596617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596617/commits/42b330924061304fcb3d2d00d3ba12fbd582dde8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 54705d1748800572a508d3b78f36eb82a8b37143)
---
 pkgs/by-name/di/digikam/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
index 0ca0ea89b8e9..ad84aa511653 100644
--- a/pkgs/by-name/di/digikam/package.nix
+++ b/pkgs/by-name/di/digikam/package.nix
@@ -1,6 +1,5 @@
 {
   stdenv,
-  config,
   lib,
   fetchFromGitLab,
   fetchgit,
@@ -37,8 +36,6 @@
   libGLX,
   libGLU,
   llama-cpp,
-  cudaPackages,
-  enableCuda ? config.cudaSupport,
 
   kdePackages,
 
@@ -172,9 +169,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_MEDIAPLAYER" true)
     (lib.cmakeBool "ENABLE_APPSTYLES" true)
     (lib.cmakeBool "ENABLE_NLSEARCH_LLAMACPP" true)
-  ]
-  ++ lib.optionals enableCuda [
-    (lib.cmakeFeature "CUDA_TOOLKIT_ROOT_DIR" cudaPackages.cuda_nvcc.outPath)
   ];
 
   # Tests segfault for some reason…
