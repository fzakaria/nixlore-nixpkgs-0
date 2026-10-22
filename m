From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] linuxPackages.ddcci-driver: Use kernelModuleHook
Date: Thu, 22 Oct 2026 08:09:14 +0000
Message-ID: <577224.patch.337349091eb8@nixpkgs.nixlore.dev>
In-Reply-To: <577224@nixpkgs.nixlore.dev>
References: <577224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577224/commits/337349091eb8755c3a0874d8a35ef4565476574a
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ddcci/default.nix | 30 ++++--------------------
 1 file changed, 5 insertions(+), 25 deletions(-)

diff --git a/pkgs/os-specific/linux/ddcci/default.nix b/pkgs/os-specific/linux/ddcci/default.nix
index 3a190e92d434..a8590cf5d269 100644
--- a/pkgs/os-specific/linux/ddcci/default.nix
+++ b/pkgs/os-specific/linux/ddcci/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitLab,
   kernel,
-  kernelModuleMakeFlags,
+  kernelModuleHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -13,7 +13,6 @@ stdenv.mkDerivation rec {
 
   __structuredAttrs = true;
   strictDeps = true;
-  enableParallelBuilding = true;
 
   src = fetchFromGitLab {
     owner = "${pname}-linux";
@@ -24,36 +23,17 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "pic" ];
 
-  nativeBuildInputs = kernel.moduleBuildDependencies;
+  nativeBuildInputs = [ kernelModuleHook ];
 
   patches = [
     ./0001-Use-sysfs_emit-and-field-width-specifier.patch
   ];
 
-  makeFlags = kernelModuleMakeFlags ++ [
-    "KERNELRELEASE=${kernel.modDirVersion}"
+  kbuildDirectories = [
+    "ddcci"
+    "ddcci-backlight"
   ];
 
-  installFlags = [
-    "INSTALL_MOD_PATH=${placeholder "out"}"
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-    make modules -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$(pwd)/ddcci "''${makeFlags[@]}"
-    make modules -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$(pwd)/ddcci-backlight "''${makeFlags[@]}"
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    make modules_install -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$(pwd)/ddcci \
-      "''${makeFlags[@]}" "''${installFlags[@]}"
-    make modules_install -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$(pwd)/ddcci-backlight \
-      "''${makeFlags[@]}" "''${installFlags[@]}"
-    runHook postInstall
-  '';
-
   meta = {
     description = "Kernel module driver for DDC/CI monitors";
     homepage = "https://gitlab.com/ddcci-driver-linux/ddcci-driver-linux";
