From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nullfsvfs: 0.27 -> 0.28 & mark broken on kernels >= 7.4
Date: Sun, 15 Nov 2026 21:25:05 +0000
Message-ID: <588758.patch.4cda3c43a3c2@nixpkgs.nixlore.dev>
In-Reply-To: <588758@nixpkgs.nixlore.dev>
References: <588758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588758/commits/4cda3c43a3c220141a45654bd2b90c96cc772a57
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nullfsvfs/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/nullfsvfs/default.nix b/pkgs/os-specific/linux/nullfsvfs/default.nix
index 88306fb55356..421ceb74603e 100644
--- a/pkgs/os-specific/linux/nullfsvfs/default.nix
+++ b/pkgs/os-specific/linux/nullfsvfs/default.nix
@@ -5,15 +5,15 @@
   kernel,
   kernelModuleMakeFlags,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "nullfsvfs";
-  version = "0.27";
+  version = "0.28";
 
   src = fetchFromGitHub {
     owner = "abbbi";
     repo = "nullfsvfs";
-    rev = "v${version}";
-    sha256 = "sha256-BvixSZN9GqFS4llaiKHfkLb21+qG74YtyNb8bUP0jdU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bKSJRrWpkMvDrsg24ZIDXwed3+rlPyaYkIz4KQ05Q0w=";
   };
 
   hardeningDisable = [ "pic" ];
@@ -39,10 +39,11 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
+    broken = kernel.kernelAtLeast "7.4";
     description = "Virtual black hole file system that behaves like /dev/null";
     homepage = "https://github.com/abbbi/nullfsvfs";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ callumio ];
   };
-}
+})
