From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.ddcci-driver: Use kernel make rules
Date: Thu, 22 Oct 2026 08:07:30 +0000
Message-ID: <577222.patch.375bf13d0c38@nixpkgs.nixlore.dev>
In-Reply-To: <577222@nixpkgs.nixlore.dev>
References: <577222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577222/commits/375bf13d0c386978bd6b96388c3f536de3e2af9a
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ddcci/default.nix | 38 ++++++++++++++++--------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/pkgs/os-specific/linux/ddcci/default.nix b/pkgs/os-specific/linux/ddcci/default.nix
index 40754474d793..3a190e92d434 100644
--- a/pkgs/os-specific/linux/ddcci/default.nix
+++ b/pkgs/os-specific/linux/ddcci/default.nix
@@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
   version = "0.4.5-unstable-2025-09-27";
   name = "${pname}-${kernel.version}-${version}";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
+
   src = fetchFromGitLab {
     owner = "${pname}-linux";
     repo = "${pname}-linux";
@@ -22,26 +26,34 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
-  prePatch = ''
-    substituteInPlace ./ddcci/Makefile \
-      --replace '"$(src)"' '$(PWD)' \
-      --replace depmod \#
-    substituteInPlace ./ddcci-backlight/Makefile \
-      --replace '"$(src)"' '$(PWD)' \
-      --replace depmod \#
-  '';
-
   patches = [
     ./0001-Use-sysfs_emit-and-field-width-specifier.patch
   ];
 
   makeFlags = kernelModuleMakeFlags ++ [
-    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "KVER=${kernel.modDirVersion}"
-    "KERNEL_MODLIB=$(out)/lib/modules/${kernel.modDirVersion}"
-    "INCLUDEDIR=$(out)/include"
+    "KERNELRELEASE=${kernel.modDirVersion}"
+  ];
+
+  installFlags = [
+    "INSTALL_MOD_PATH=${placeholder "out"}"
   ];
 
+  buildPhase = ''
+    runHook preBuild
+    make modules -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$(pwd)/ddcci "''${makeFlags[@]}"
+    make modules -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$(pwd)/ddcci-backlight "''${makeFlags[@]}"
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    make modules_install -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$(pwd)/ddcci \
+      "''${makeFlags[@]}" "''${installFlags[@]}"
+    make modules_install -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$(pwd)/ddcci-backlight \
+      "''${makeFlags[@]}" "''${installFlags[@]}"
+    runHook postInstall
+  '';
+
   meta = {
     description = "Kernel module driver for DDC/CI monitors";
     homepage = "https://gitlab.com/ddcci-driver-linux/ddcci-driver-linux";
