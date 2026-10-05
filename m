From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcl: properly use cudaCapabilities
Date: Mon, 05 Oct 2026 00:45:30 +0000
Message-ID: <570333.patch.2c23a151e559@nixpkgs.nixlore.dev>
In-Reply-To: <570333@nixpkgs.nixlore.dev>
References: <570333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570333/commits/2c23a151e55930b128d89f69cdcf68a6cd976592
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pc/pcl/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
index bcfbf2fd0ed0..847dc2e56ac0 100644
--- a/pkgs/by-name/pc/pcl/package.nix
+++ b/pkgs/by-name/pc/pcl/package.nix
@@ -58,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   # remove attempt to prevent (x86/x87-specific) extended precision use
   # when SSE not detected
@@ -108,6 +109,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_GPU" cudaSupport)
     (lib.cmakeBool "PCL_ENABLE_MARCHNATIVE" false)
     (lib.cmakeBool "WITH_CUDA" cudaSupport)
+  ]
+  ++ lib.optionals cudaSupport [
+    (lib.cmakeFeature "CUDA_ARCH_BIN" cudaPackages.flags.cmakeCudaArchitecturesString)
   ];
 
   passthru.updateScript = gitUpdater {
