From: "Friedrich Altheide" <friedrich.altheide@w34you.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] virtualboxGuestAdditions: disable depmod
Date: Wed, 21 Oct 2026 05:57:35 +0000
Message-ID: <576700.patch.2289b4bf3b62@nixpkgs.nixlore.dev>
In-Reply-To: <576700@nixpkgs.nixlore.dev>
References: <576700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576700/commits/2289b4bf3b6209bc4a3b575f507f912934ee82fc
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualbox/guest-additions/default.nix           | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index b39353d51233..cde839e06acc 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   kernel,
   callPackage,
+  coreutils,
   lib,
   dbus,
   kmod,
@@ -16,6 +17,7 @@
   makeWrapper,
   wayland,
   libx11,
+  kernelModuleMakeFlags,
 }:
 let
   virtualboxVersion = "7.2.22";
@@ -111,7 +113,7 @@ stdenv.mkDerivation {
     # Build kernel modules.
     cd src/vboxguest-${virtualboxVersion}_NixOS
     # Run just make first. If we only did make install, we get symbol warnings during build.
-    make
+    make $makeFlags
     cd ../..
 
     # Change the interpreter for various binaries
@@ -135,6 +137,12 @@ stdenv.mkDerivation {
     runHook postBuild
   '';
 
+  makeFlags = kernelModuleMakeFlags ++ [
+    "INSTALL_MOD_PATH=$(out)"
+    "DEPMOD=${coreutils}/bin/true"
+    "VBOX_ALLOW_MODULE_SIGNING=1"
+  ];
+
   installPhase = ''
     runHook preInstall
 
@@ -142,7 +150,7 @@ stdenv.mkDerivation {
 
     # Install kernel modules.
     cd src/vboxguest-${virtualboxVersion}_NixOS
-    make install INSTALL_MOD_PATH=$out KBUILD_EXTRA_SYMBOLS=$PWD/vboxsf/Module.symvers
+    make $makeFlags install KBUILD_EXTRA_SYMBOLS=$PWD/vboxsf/Module.symvers
     cd ../..
 
     # Install binaries
