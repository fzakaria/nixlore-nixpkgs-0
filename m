From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] suitesparse: properly use cudaCapabilities
Date: Sun, 04 Oct 2026 21:38:18 +0000
Message-ID: <570297.patch.a2d62fe0ec8f@nixpkgs.nixlore.dev>
In-Reply-To: <570297@nixpkgs.nixlore.dev>
References: <570297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570297/commits/a2d62fe0ec8fee924871c2a82df29767ac42e3c1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build for cuda 13

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/su/suitesparse/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/suitesparse/package.nix b/pkgs/by-name/su/suitesparse/package.nix
index e36578aeb95e..e1aa038cf786 100644
--- a/pkgs/by-name/su/suitesparse/package.nix
+++ b/pkgs/by-name/su/suitesparse/package.nix
@@ -36,8 +36,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "DrTimothyAldenDavis";
     repo = "SuiteSparse";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-FcEyOvt96FLwCTil4l52ug+faiRlEG+mMUvKWipMxng=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FcEyOvt96FLwCTil4l52ug+faiRlEG+mMUvKWipMxng=";
   };
 
   nativeBuildInputs = [
@@ -86,6 +86,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     # GraphBLAS JIT builds a native helper binary (grb_jitpackage) but uses
     # the cross compiler, so it can't execute on the build host.
     (lib.cmakeBool "GRAPHBLAS_USE_JIT" false)
+  ]
+  ++ lib.optionals enableCuda [
+    (lib.cmakeFeature "SUITESPARSE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
   ];
 
   env = lib.optionalAttrs effectiveStdenv.hostPlatform.isDarwin {
