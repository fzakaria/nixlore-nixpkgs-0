From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cudaPackages.cuda_cudart: use pkgConfigCheckHook
Date: Mon, 09 Nov 2026 04:34:00 +0000
Message-ID: <585259.patch.22c81d0be544@nixpkgs.nixlore.dev>
In-Reply-To: <585259@nixpkgs.nixlore.dev>
References: <585259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585259/commits/22c81d0be544c1b7d6d2944527cea94d69e40340
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/cuda_cudart.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_cudart.nix b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
index a186f5a7f59d..9af5d2bce6d8 100644
--- a/pkgs/development/cuda-modules/packages/cuda_cudart.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
@@ -96,6 +96,11 @@ buildRedist (finalAttrs: {
     popd >/dev/null
   '';
 
+  pkgConfigModules = [
+    "cuda"
+    "cudart"
+  ];
+  # TODO(@ethancedwards8): add this kind of checking to pkgConfigCheckHook
   # Link through the installed package config files, which fails if their library paths are wrong.
   nativeInstallCheckInputs = [ pkg-config ];
   postInstallCheck = ''
@@ -108,9 +113,6 @@ buildRedist (finalAttrs: {
 
   meta = {
     description = "CUDA Runtime";
-    pkgConfigModules = [
-      "cuda"
-      "cudart"
-    ];
+    inherit (finalAttrs) pkgConfigModules;
   };
 })
