From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linuxPackages.ena: Use kernelModuleHook
Date: Thu, 22 Oct 2026 08:09:12 +0000
Message-ID: <577224.patch.1bc9c469f9a6@nixpkgs.nixlore.dev>
In-Reply-To: <577224@nixpkgs.nixlore.dev>
References: <577224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577224/commits/1bc9c469f9a64f75c325958c8a39906d28dd0609
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ena/default.nix | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index 276592860c02..03749e997ab1 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -5,7 +5,7 @@
   fetchpatch2,
   gitUpdater,
   kernel,
-  kernelModuleMakeFlags,
+  kernelModuleHook,
 }:
 let
   rev-prefix = "ena_linux_";
@@ -17,7 +17,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
   strictDeps = true;
-  enableParallelBuilding = true;
 
   src = fetchFromGitHub {
     owner = "amzn";
@@ -37,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  nativeBuildInputs = kernel.moduleBuildDependencies;
+  nativeBuildInputs = [ kernelModuleHook ];
 
   env.KERNEL_BUILD_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
 
@@ -45,22 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace kernel/linux/ena/configure.sh --replace-fail '^HOSTCC' '^CC'
   '';
 
-  configurePhase = ''
-    runHook preConfigure
-    cd kernel/linux/ena
-    export ENA_PHC_INCLUDE=1
-    runHook postConfigure
-  '';
-
-  installFlags = kernelModuleMakeFlags ++ [
-    "INSTALL_MOD_PATH=${placeholder "out"}"
-  ];
+  kbuildDirectories = [ "kernel/linux/ena" ];
 
-  installPhase = ''
-    runHook preInstall
-    make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$(pwd) modules_install \
-      "''${makeFlags[@]}" "''${installFlags[@]}"
-    runHook postInstall
+  preBuild = ''
+    make -C kernel/linux/ena config.h
   '';
 
   passthru.updateScript = gitUpdater {
