From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] cudaPackages.cuda_nvrtc: use pkgConfigCheckHook
Date: Mon, 09 Nov 2026 05:53:27 +0000
Message-ID: <585270.patch.91060c04a759@nixpkgs.nixlore.dev>
In-Reply-To: <585270@nixpkgs.nixlore.dev>
References: <585270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585270/commits/91060c04a759c93085588160656ca644e7155cde
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/cuda_nvrtc.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/cuda_nvrtc.nix b/pkgs/development/cuda-modules/packages/cuda_nvrtc.nix
index d3cc276ab67e..347668931efd 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvrtc.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvrtc.nix
@@ -25,5 +25,8 @@ buildRedist {
       and creates handles that can be used to obtain the PTX.
     '';
     homepage = "https://docs.nvidia.com/cuda/nvrtc";
+    pkgConfigModules = [
+      "nvrtc"
+    ];
   };
 }
