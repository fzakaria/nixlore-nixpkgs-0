From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] cudaPackages.libcublas: use pkgConfigCheckHook
Date: Mon, 09 Nov 2026 05:53:29 +0000
Message-ID: <585270.patch.7c717fa8bac6@nixpkgs.nixlore.dev>
In-Reply-To: <585270@nixpkgs.nixlore.dev>
References: <585270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585270/commits/7c717fa8bac6846fbf944ead066973f1a3296689
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/libcublas.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/libcublas.nix b/pkgs/development/cuda-modules/packages/libcublas.nix
index af6a7d6697b5..b3744a374d11 100644
--- a/pkgs/development/cuda-modules/packages/libcublas.nix
+++ b/pkgs/development/cuda-modules/packages/libcublas.nix
@@ -84,5 +84,8 @@ buildRedist (finalAttrs: {
     '';
     homepage = "https://developer.nvidia.com/cublas";
     license = lib.licenses.nvidiaCudaRedist;
+    pkgConfigModules = [
+      "cublas"
+    ];
   };
 })
