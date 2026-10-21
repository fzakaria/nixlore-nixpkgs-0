From: =?utf-8?q?Adomas_Jatu=C5=BEis?= <adomixaszvers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.bbswitch: install module through modules_install
Date: Wed, 21 Oct 2026 14:59:35 +0000
Message-ID: <576881.patch.42e1c1b445be@nixpkgs.nixlore.dev>
In-Reply-To: <576881@nixpkgs.nixlore.dev>
References: <576881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576881/commits/42e1c1b445be6e00012e5cd8a2b9d614cd7930cc
X-GitHub-Login: adomixaszvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/bbswitch/default.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/bbswitch/default.nix b/pkgs/os-specific/linux/bbswitch/default.nix
index 6d55fe64d23b..7e5828101ef8 100644
--- a/pkgs/os-specific/linux/bbswitch/default.nix
+++ b/pkgs/os-specific/linux/bbswitch/default.nix
@@ -34,15 +34,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   preBuild = ''
     substituteInPlace Makefile \
-      --replace "/lib/modules" "${kernel.dev}/lib/modules"
+      --replace-fail "/lib/modules" "${kernel.dev}/lib/modules"
   '';
 
-  makeFlags = kernelModuleMakeFlags;
-
-  installPhase = ''
-    mkdir -p $out/lib/modules/${kernel.modDirVersion}/misc
-    cp bbswitch.ko $out/lib/modules/${kernel.modDirVersion}/misc
+  makeFlags = kernelModuleMakeFlags ++ [
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=kernel/misc"
+    "INSTALL_MOD_STRIP=1"
+    "DEPMOD=true"
+  ];
 
+  postInstall = ''
     mkdir -p $out/bin
     tee $out/bin/discrete_vga_poweroff << EOF
     #!${runtimeShell}
@@ -57,6 +59,13 @@ stdenv.mkDerivation (finalAttrs: {
     chmod +x $out/bin/discrete_vga_poweroff $out/bin/discrete_vga_poweron
   '';
 
+  installFlags = [
+    "-C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)"
+  ];
+
+  installTargets = [ "modules_install" ];
+
   meta = {
     description = "Module for powering off hybrid GPUs";
     platforms = [
