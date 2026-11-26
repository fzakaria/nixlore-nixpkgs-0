From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] linuxPackages.hailo8: use Kbuild
Date: Thu, 26 Nov 2026 08:31:33 +0000
Message-ID: <593490.patch.dc258a2df507@nixpkgs.nixlore.dev>
In-Reply-To: <593490@nixpkgs.nixlore.dev>
References: <593490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593490/commits/dc258a2df507b0f53ad76b72253e4c9d72f84120
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98cc6b0481f86c2cc6fcd0c3cba66d7e3c862a2d)
---
 pkgs/os-specific/linux/hailo8/default.nix | 26 ++++++++---------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/pkgs/os-specific/linux/hailo8/default.nix b/pkgs/os-specific/linux/hailo8/default.nix
index 63cd1a430262..1ee1dd9eff25 100644
--- a/pkgs/os-specific/linux/hailo8/default.nix
+++ b/pkgs/os-specific/linux/hailo8/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   kernel,
+  kernelModuleMakeFlags,
   nix-update-script,
   hailo8-firmware,
 }:
@@ -21,24 +22,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
-  buildPhase = ''
-    runHook preBuild
+  makeFlags = kernelModuleMakeFlags ++ [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)/linux/pcie"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=extra"
+  ];
 
-    make -C linux/pcie all \
-      KERNEL_DIR="${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D \
-      $(find linux/pcie/build -name hailo_pci.ko -print -quit) \
-      $out/lib/modules/${kernel.modDirVersion}/extra/hailo_pci.ko
-
-    runHook postInstall
-  '';
+  installTargets = [ "modules_install" ];
 
   passthru = {
     updateScript = nix-update-script {
