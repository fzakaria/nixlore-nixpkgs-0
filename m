From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddcci-driver: install modules through modules_install
Date: Tue, 20 Oct 2026 12:50:33 +0000
Message-ID: <576387.patch.51a5fe95b29e@nixpkgs.nixlore.dev>
In-Reply-To: <576387@nixpkgs.nixlore.dev>
References: <576387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576387/commits/51a5fe95b29edbe2548c43677f3f032b17c1a8d2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 2d935f16d5ad8978e7381f7f657c813bae3e0fdd, any system with this
package in boot.extraModulePackages fails to build its module tree:

    building '/nix/store/...-linux-6.18.57-modules.drv'...
    cat: extra/ddcci-backlight.ko.cer: No such file or directory
    cat: extra/ddcci.ko.cer: No such file or directory
    error: builder failed with exit code 123

Dropping the upstream install targets also makes the `depmod`
substitution and the KERNEL_MODLIB/INCLUDEDIR make flags unnecessary.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/os-specific/linux/ddcci/default.nix | 31 ++++++++++++++++++------
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/ddcci/default.nix b/pkgs/os-specific/linux/ddcci/default.nix
index 40754474d793..ca91bdf7b352 100644
--- a/pkgs/os-specific/linux/ddcci/default.nix
+++ b/pkgs/os-specific/linux/ddcci/default.nix
@@ -6,6 +6,10 @@
   kernelModuleMakeFlags,
 }:
 
+let
+  kdir = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+in
+
 stdenv.mkDerivation rec {
   pname = "ddcci-driver";
   version = "0.4.5-unstable-2025-09-27";
@@ -24,11 +28,9 @@ stdenv.mkDerivation rec {
 
   prePatch = ''
     substituteInPlace ./ddcci/Makefile \
-      --replace '"$(src)"' '$(PWD)' \
-      --replace depmod \#
+      --replace '"$(src)"' '$(PWD)'
     substituteInPlace ./ddcci-backlight/Makefile \
-      --replace '"$(src)"' '$(PWD)' \
-      --replace depmod \#
+      --replace '"$(src)"' '$(PWD)'
   '';
 
   patches = [
@@ -36,12 +38,27 @@ stdenv.mkDerivation rec {
   ];
 
   makeFlags = kernelModuleMakeFlags ++ [
-    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "KDIR=${kdir}"
     "KVER=${kernel.modDirVersion}"
-    "KERNEL_MODLIB=$(out)/lib/modules/${kernel.modDirVersion}"
-    "INCLUDEDIR=$(out)/include"
   ];
 
+  # Install through Kbuild's `modules_install` instead of the upstream
+  # `install` targets, which copy the modules by hand and thereby skip the
+  # signing rule that emits the per-module `.ko.cer` certificates
+  # `aggregateModules` merges into `modules.cer`.
+  installPhase = ''
+    runHook preInstall
+
+    for module in ddcci ddcci-backlight; do
+      make -C "${kdir}" M="$PWD/$module" modules_install \
+        INSTALL_MOD_PATH="$out" INSTALL_MOD_DIR=extra DEPMOD=true $makeFlags
+    done
+
+    install -Dm644 include/linux/ddcci.h -t "$out/include/linux"
+
+    runHook postInstall
+  '';
+
   meta = {
     description = "Kernel module driver for DDC/CI monitors";
     homepage = "https://gitlab.com/ddcci-driver-linux/ddcci-driver-linux";
