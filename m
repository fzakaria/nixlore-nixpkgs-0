From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] digikam: remove redundant cuda toolkit cmake flag
Date: Thu, 26 Nov 2026 19:44:25 +0000
Message-ID: <593786.patch.54705d174880@nixpkgs.nixlore.dev>
In-Reply-To: <593786@nixpkgs.nixlore.dev>
References: <593786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593786/commits/54705d1748800572a508d3b78f36eb82a8b37143
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
