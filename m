From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] cudaPackages.libcufft: use pkgConfigCheckHook
Date: Mon, 09 Nov 2026 05:53:30 +0000
Message-ID: <585270.patch.84e8bd87637f@nixpkgs.nixlore.dev>
In-Reply-To: <585270@nixpkgs.nixlore.dev>
References: <585270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585270/commits/84e8bd87637f6896bd940ca7f2ffc95a34349c7e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/libcufft.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/libcufft.nix b/pkgs/development/cuda-modules/packages/libcufft.nix
index 6850d27ba7e6..a951ab8267fb 100644
--- a/pkgs/development/cuda-modules/packages/libcufft.nix
+++ b/pkgs/development/cuda-modules/packages/libcufft.nix
@@ -30,5 +30,9 @@ buildRedist {
   meta = {
     description = "High-performance FFT product CUDA library";
     homepage = "https://developer.nvidia.com/cufft";
+    pkgConfigModules = [
+      "cufft"
+      "cufftw"
+    ];
   };
 }
