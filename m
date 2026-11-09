From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] cudaPackages.libnpp: use pkgConfigCheckHook
Date: Mon, 09 Nov 2026 05:53:36 +0000
Message-ID: <585270.patch.0c37e7f5a1ff@nixpkgs.nixlore.dev>
In-Reply-To: <585270@nixpkgs.nixlore.dev>
References: <585270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585270/commits/0c37e7f5a1ff4d1946d92d97fe08457c0fbfa904
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/libnpp.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/libnpp.nix b/pkgs/development/cuda-modules/packages/libnpp.nix
index 5527345a6aab..454150e16450 100644
--- a/pkgs/development/cuda-modules/packages/libnpp.nix
+++ b/pkgs/development/cuda-modules/packages/libnpp.nix
@@ -19,5 +19,18 @@ buildRedist {
       such as color conversion, image compression, filtering, thresholding, and image manipulation.
     '';
     homepage = "https://developer.nvidia.com/npp";
+    pkgConfigModules = [
+      "nppc"
+      "nppial"
+      "nppicc"
+      "nppidei"
+      "nppif"
+      "nppig"
+      "nppim"
+      "nppist"
+      "nppisu"
+      "nppitc"
+      "npps"
+    ];
   };
 }
