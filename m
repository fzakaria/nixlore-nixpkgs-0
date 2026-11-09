From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] cudaPackages.libnvjitlink: use pkgConfigCheckHook
Date: Mon, 09 Nov 2026 05:53:38 +0000
Message-ID: <585270.patch.8e284ace2cf2@nixpkgs.nixlore.dev>
In-Reply-To: <585270@nixpkgs.nixlore.dev>
References: <585270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585270/commits/8e284ace2cf2e11c86579d0a1dea174f3ab84aeb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/libnvjitlink.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/libnvjitlink.nix b/pkgs/development/cuda-modules/packages/libnvjitlink.nix
index c641cea10d38..9419e1267655 100644
--- a/pkgs/development/cuda-modules/packages/libnvjitlink.nix
+++ b/pkgs/development/cuda-modules/packages/libnvjitlink.nix
@@ -1,6 +1,7 @@
 {
   buildRedist,
   cudaAtLeast,
+  cudaOlder,
   lib,
 }:
 buildRedist {
@@ -16,8 +17,16 @@ buildRedist {
   ]
   ++ lib.optionals (cudaAtLeast "12.2") [ "stubs" ];
 
+  # Before 13.4 the pkg-config file asks for -lnvjitlink, but the library is libnvJitLink.so.
+  postPatch = lib.optionalString (cudaOlder "13.4") ''
+    substituteInPlace share/pkgconfig/nvjitlink-*.pc --replace-fail "-lnvjitlink" "-lnvJitLink"
+  '';
+
   meta = {
     description = "APIs which can be used at runtime to link together GPU device code";
     homepage = "https://docs.nvidia.com/cuda/nvjitlink";
+    pkgConfigModules = [
+      "nvjitlink"
+    ];
   };
 }
