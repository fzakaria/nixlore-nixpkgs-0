From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] cudaPackages.libnvfatbin: use pkgConfigCheckHook
Date: Mon, 09 Nov 2026 05:53:37 +0000
Message-ID: <585270.patch.a1a2fdd90816@nixpkgs.nixlore.dev>
In-Reply-To: <585270@nixpkgs.nixlore.dev>
References: <585270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585270/commits/a1a2fdd90816f4f2e8593b39e4e123cbacb61f64
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/libnvfatbin.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/libnvfatbin.nix b/pkgs/development/cuda-modules/packages/libnvfatbin.nix
index 612903164650..f0a4c2a97ce8 100644
--- a/pkgs/development/cuda-modules/packages/libnvfatbin.nix
+++ b/pkgs/development/cuda-modules/packages/libnvfatbin.nix
@@ -11,5 +11,8 @@ buildRedist {
   meta = {
     description = "APIs which can be used at runtime to combine multiple CUDA objects into one CUDA fat binary (fatbin)";
     homepage = "https://docs.nvidia.com/cuda/nvfatbin";
+    pkgConfigModules = [
+      "nvfatbin"
+    ];
   };
 }
