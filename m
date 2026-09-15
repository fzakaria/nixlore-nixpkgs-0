From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.ena: 2.17.2 -> 2.17.4
Date: Tue, 15 Sep 2026 10:58:15 +0000
Message-ID: <563542.patch.fca649095379@nixpkgs.nixlore.dev>
In-Reply-To: <563542@nixpkgs.nixlore.dev>
References: <563542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563542/commits/fca649095379551426e622f1328d8e9a90e2c19a
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/amzn/amzn-drivers/compare/ena_linux_2.17.2...ena_linux_2.17.4
---
 pkgs/os-specific/linux/ena/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index 276592860c02..51b06b1a1336 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   gitUpdater,
   kernel,
   kernelModuleMakeFlags,
@@ -11,7 +10,7 @@ let
   rev-prefix = "ena_linux_";
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.17.2";
+  version = "2.17.4";
   pname = "ena";
   name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
 
@@ -23,20 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "amzn";
     repo = "amzn-drivers";
     rev = "${rev-prefix}${finalAttrs.version}";
-    hash = "sha256-v/b4P5twRFaqjkeuXy6UhjnRCxVZ6+Muk80653uXnsY=";
+    hash = "sha256-C4nw+RhBukUuSVMpXZ1hlpwxk58KgM+kpdht+BywbZ4=";
   };
 
   hardeningDisable = [ "pic" ];
 
-  patches = [
-    # Linux 7.2 signature change
-    # https://github.com/amzn/amzn-drivers/pull/384
-    (fetchpatch2 {
-      url = "https://github.com/amzn/amzn-drivers/commit/907a1686e35458b8e3bc5b406609473bee7da39a.patch";
-      hash = "sha256-KG85r4m868mc6+QlBdoE06FQcSG2JiDPFHjfRgxfkHY=";
-    })
-  ];
-
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   env.KERNEL_BUILD_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
