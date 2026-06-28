From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umpire: remove cudatoolkit, enable strictDeps, __structuredAttrs
Date: Sun, 28 Jun 2026 04:29:01 +0000
Message-ID: <536196.patch.7ca61e88ac47@nixpkgs.nixlore.dev>
In-Reply-To: <536196@nixpkgs.nixlore.dev>
References: <536196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536196/commits/7ca61e88ac477416efe9ccdaf511a1e2e08fa896
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/um/umpire/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/um/umpire/package.nix b/pkgs/by-name/um/umpire/package.nix
index bb36d87cc71c..dad5b5493085 100644
--- a/pkgs/by-name/um/umpire/package.nix
+++ b/pkgs/by-name/um/umpire/package.nix
@@ -16,6 +16,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "umpire";
   version = "2025.12.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "LLNL";
     repo = "umpire";
@@ -37,14 +40,13 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = lib.optionals cudaSupport (
     with cudaPackages;
     [
-      cudatoolkit
+      cuda_nvcc # crt/host_config.h; even though we include this in nativeBuildInputs, it's needed here too
       cuda_cudart
     ]
   );
 
   cmakeFlags =
     lib.optionals cudaSupport [
-      "-DCUDA_TOOLKIT_ROOT_DIR=${cudaPackages.cudatoolkit}"
       "-DENABLE_CUDA=ON"
       (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
     ]
