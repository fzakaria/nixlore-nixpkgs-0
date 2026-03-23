From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.dpdk-kmods: move env variables into env for structuredAttrs
Date: Mon, 23 Mar 2026 11:57:46 +0000
Message-ID: <502561.patch.e820d20801de@nixpkgs.nixlore.dev>
In-Reply-To: <502561@nixpkgs.nixlore.dev>
References: <502561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502561/commits/e820d20801dec1e207edc4fb438cd83f7a49c103
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dpdk-kmods/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/dpdk-kmods/default.nix b/pkgs/os-specific/linux/dpdk-kmods/default.nix
index 034d0545fc58..592320334753 100644
--- a/pkgs/os-specific/linux/dpdk-kmods/default.nix
+++ b/pkgs/os-specific/linux/dpdk-kmods/default.nix
@@ -20,14 +20,15 @@ stdenv.mkDerivation rec {
   makeFlags = kernelModuleMakeFlags ++ [
     "INSTALL_MOD_PATH=${placeholder "out"}"
   ];
-  KSRC = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+
+  env.KSRC = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   preBuild = "cd linux/igb_uio";
 
   installPhase = ''
-    make -C ${KSRC} M=$(pwd) modules_install $makeFlags
+    make -C ${env.KSRC} M=$(pwd) modules_install $makeFlags
   '';
 
   enableParallelBuilding = true;
