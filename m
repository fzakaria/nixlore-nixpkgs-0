From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] cudaPackages.libcusolver: use pkgConfigCheckHook
Date: Mon, 09 Nov 2026 05:53:34 +0000
Message-ID: <585270.patch.e583b83741dc@nixpkgs.nixlore.dev>
In-Reply-To: <585270@nixpkgs.nixlore.dev>
References: <585270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585270/commits/e583b83741dc69e9e905606952b703c7509c3a08
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/libcusolver.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/libcusolver.nix b/pkgs/development/cuda-modules/packages/libcusolver.nix
index d1f9c65197ac..d1c824394ed6 100644
--- a/pkgs/development/cuda-modules/packages/libcusolver.nix
+++ b/pkgs/development/cuda-modules/packages/libcusolver.nix
@@ -40,5 +40,8 @@ buildRedist {
       lib.licenses.nvidiaCudaRedist
       lib.licenses.asl20
     ];
+    pkgConfigModules = [
+      "cusolver"
+    ];
   };
 }
