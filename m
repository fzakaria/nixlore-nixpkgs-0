From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.aws-neuronx: fix makeFlags passing with structuredAttrs
Date: Fri, 04 Dec 2026 00:38:32 +0000
Message-ID: <597279.patch.3c656eeeb003@nixpkgs.nixlore.dev>
In-Reply-To: <597279@nixpkgs.nixlore.dev>
References: <597279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597279/commits/3c656eeeb0031679f16db94836d1d3c3f7806f75
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/pull/595345#issuecomment-7365811103

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 8fbaf72dfccb14d6c7c620fe65539459202bfcb5)
---
 pkgs/os-specific/linux/aws-neuronx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/aws-neuronx/default.nix b/pkgs/os-specific/linux/aws-neuronx/default.nix
index 6c6ecb59b18d..fcc5112080a2 100644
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
