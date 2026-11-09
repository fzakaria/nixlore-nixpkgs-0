From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] cudaPackages.libnvjpeg: use pkgConfigCheckHook
Date: Mon, 09 Nov 2026 05:53:39 +0000
Message-ID: <585270.patch.3092f428ff56@nixpkgs.nixlore.dev>
In-Reply-To: <585270@nixpkgs.nixlore.dev>
References: <585270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585270/commits/3092f428ff568bbcc3da203439fff437790b43b8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/libnvjpeg.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/libnvjpeg.nix b/pkgs/development/cuda-modules/packages/libnvjpeg.nix
index 4cdb9bddfd12..ccb4875195f2 100644
--- a/pkgs/development/cuda-modules/packages/libnvjpeg.nix
+++ b/pkgs/development/cuda-modules/packages/libnvjpeg.nix
@@ -19,5 +19,8 @@ buildRedist {
       commonly used in deep learning and hyperscale multimedia applications.
     '';
     homepage = "https://docs.nvidia.com/cuda/nvjpeg";
+    pkgConfigModules = [
+      "nvjpeg"
+    ];
   };
 }
