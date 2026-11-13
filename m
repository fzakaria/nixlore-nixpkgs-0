From: "Firelight Flagboy" <firelight.flagboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxPackages.rtl8189es: install module through modules_install
Date: Fri, 13 Nov 2026 18:21:02 +0000
Message-ID: <587792.patch.e2bbd9397601@nixpkgs.nixlore.dev>
In-Reply-To: <587792@nixpkgs.nixlore.dev>
References: <587792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587792/commits/e2bbd9397601eb519d20a9f933186d78659f0770
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module `rtl8189es` & `rtl8189fs` lack `.ko.cer` file, causing build issues:

- [12 failure for rtl8189es](https://hydra.nixos.org/eval/1831147?filter=rtl8189es&compare=1831139&full=#tabs-still-fail)
- [12 failure for rtl8189fs](https://hydra.nixos.org/eval/1831147?filter=rtl8189fs&compare=1831139&full=#tabs-still-fail)

By reading NixOS/nixpkgs#575192 and greatly inspired by NixOS/nixpkgs#585321, I was able to fix the derivation to generate the `.ko.cer` files.
---
 pkgs/os-specific/linux/rtl8189es/default.nix | 28 ++++++++------------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8189es/default.nix b/pkgs/os-specific/linux/rtl8189es/default.nix
index 19ce8e60a490..72e537935696 100644
--- a/pkgs/os-specific/linux/rtl8189es/default.nix
+++ b/pkgs/os-specific/linux/rtl8189es/default.nix
@@ -5,7 +5,6 @@
   kernel,
   kernelModuleMakeFlags,
   bc,
-  nukeReferences,
 }:
 
 stdenv.mkDerivation rec {
@@ -20,11 +19,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-cGPjA5Az0EEbPGG0KfgAqdhbLj54BxoIohWmcR10vPI=";
   };
 
-  nativeBuildInputs = [
-    bc
-    nukeReferences
-  ]
-  ++ kernel.moduleBuildDependencies;
+  nativeBuildInputs = [ bc ] ++ kernel.moduleBuildDependencies;
 
   hardeningDisable = [
     "pic"
@@ -32,11 +27,15 @@ stdenv.mkDerivation rec {
   ];
 
   prePatch = ''
-    substituteInPlace ./Makefile --replace /lib/modules/ "${kernel.dev}/lib/modules/"
-    substituteInPlace ./Makefile --replace /sbin/depmod \#
-    substituteInPlace ./Makefile --replace '$(MODDESTDIR)' "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
+    substituteInPlace ./Makefile \
+      --replace-fail /lib/modules/ "${kernel.dev}/lib/modules/" \
+      --replace-fail /sbin/depmod \# \
+      --replace-fail 'install -p -m 644 $(MODULE_NAME).ko  $(MODDESTDIR)' \
+        '$(MAKE) -C $(KSRC) M=$(shell pwd) modules_install'
   '';
 
+  enableParallelBuilding = true;
+
   makeFlags = kernelModuleMakeFlags ++ [
     "KSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
     (
@@ -44,16 +43,11 @@ stdenv.mkDerivation rec {
       + (if (stdenv.hostPlatform.isi686 || stdenv.hostPlatform.isx86_64) then "y" else "n")
     )
     ("CONFIG_PLATFORM_ARM_RPI=" + (if stdenv.hostPlatform.isAarch then "y" else "n"))
+    "INSTALL_MOD_PATH=$(out)"
+    "INSTALL_MOD_DIR=kernel/net/wireless"
+    "DEPMOD=true"
   ];
 
-  preInstall = ''
-    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
-  '';
-
-  postInstall = ''
-    nuke-refs $out/lib/modules/*/kernel/net/wireless/*.ko
-  '';
-
   meta = {
     description = "Driver for Realtek rtl8189es";
     homepage = "https://github.com/jwrdegoede/rtl8189ES_linux";
