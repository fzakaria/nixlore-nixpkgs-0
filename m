From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.aws-neuronx: fix makeFlags passing with structuredAttrs
Date: Thu, 03 Dec 2026 02:47:42 +0000
Message-ID: <596895.patch.8fbaf72dfccb@nixpkgs.nixlore.dev>
In-Reply-To: <596895@nixpkgs.nixlore.dev>
References: <596895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596895/commits/8fbaf72dfccb14d6c7c620fe65539459202bfcb5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/pull/595345#issuecomment-7365811103

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/os-specific/linux/aws-neuronx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/aws-neuronx/default.nix b/pkgs/os-specific/linux/aws-neuronx/default.nix
index 70035414df15..50627d1fb11e 100644
--- a/pkgs/os-specific/linux/aws-neuronx/default.nix
+++ b/pkgs/os-specific/linux/aws-neuronx/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = kernelModuleMakeFlags ++ [
     "-C"
     "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "M=$(PWD)"
+    "M:=$(PWD)"
   ];
 
   buildFlags = [ "modules" ];
