From: "Benjamin Doron" <benjamin.doron@9elements.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs/vmware-workstation: 25H2u1 -> 26H1u1
Date: Fri, 20 Nov 2026 01:58:36 +0000
Message-ID: <590704.patch.5dd702bdf112@nixpkgs.nixlore.dev>
In-Reply-To: <590704@nixpkgs.nixlore.dev>
References: <590704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590704/commits/5dd702bdf1127cc7ca7df7de33e5344552821b0f
X-GitHub-Login: benjamindoron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update VMware Workstation to 26H1u1, the latest version available.

Signed-off-by: Benjamin Doron <benjamin.doron@9elements.com>
---
 pkgs/by-name/vm/vmware-workstation/package.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index eeecf66d0a21..2e03923c1977 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -49,12 +49,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vmware-workstation";
-  version = "25H2u1";
-  build = "25219725";
+  version = "26H1u1";
+  build = "25688693";
 
   src = fetchurl {
     url = "https://archive.org/download/VMware-Workstation-Full-${finalAttrs.version}-${finalAttrs.build}.x86_64/VMware-Workstation-Full-${finalAttrs.version}-${finalAttrs.build}.x86_64.bundle";
-    hash = "sha256-chqpPE68qlGsbbde2Xx6TbEKqIEQRGiQ2x5Av6/HVmo=";
+    hash = "sha256-2oI8hTzH5XvnubBwyK7SD+nXX9UZrm8XWrHa/HKDAC4=";
   };
 
   vmware-unpack-env = buildFHSEnv {
@@ -268,13 +268,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     ## VMware Player Application
     echo "Installing VMware Player Application"
-    unpacked="unpacked/vmware-player-app"
+    unpacked="unpacked/vmware-other-apps"
     cp -r $unpacked/lib/* $out/lib/vmware/
     cp -r $unpacked/share/* $out/share/
-    cp -r $unpacked/bin/* $out/bin/
     cp -r $unpacked/doc/* $out/share/doc/ # Licences
 
-    for target in "vmplayer" "vmware-enter-serial" "vmware-setup-helper" "licenseTool" "vmware-mount" "vmware-fuseUI" "vmware-app-control" "vmware-zenity"
+    for target in "vmware-setup-helper" "vmware-mount" "vmware-fuseUI" "vmware-app-control" "vmware-zenity"
     do
       ln -s $out/lib/vmware/bin/appLoader $out/lib/vmware/bin/$target
     done
@@ -283,11 +282,6 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/lib/vmware/bin/vmware-fuseUI $out/bin/vmware-fuseUI
     ln -s $out/lib/vmware/bin/vmrest $out/bin/vmrest
 
-    # Patch vmplayer
-    sed -i -e "s,ETCDIR=/etc/vmware,ETCDIR=$out/etc/vmware," $out/bin/vmplayer
-    sed -i -e "s,/sbin/modprobe,${kmod}/bin/modprobe," $out/bin/vmplayer
-    sed -i -e "s,@@BINARY@@,$out/bin/vmplayer," $out/share/applications/vmware-player.desktop
-
     ## VMware OVF Tool component
     echo "Installing VMware OVF Tool for Linux"
     unpacked="unpacked/vmware-ovftool"
@@ -379,7 +373,7 @@ stdenv.mkDerivation (finalAttrs: {
     done
 
     # VMware upgraded their shipped libxml2 without recompiling these libraries against it?
-    for lib in $out/lib/vmware/lib/{libcroco-0.6.so.3/libcroco-0.6.so.3,librsvg-2.so.2/librsvg-2.so.2} $out/lib/vmware/libconf/lib/gtk-3.0/3.0.0/loaders/libpixbufloader-svg.so; do
+    for lib in $out/lib/vmware/lib/librsvg-2.so.2/librsvg-2.so.2 $out/lib/vmware/libconf/lib/gtk-3.0/3.0.0/loaders/libpixbufloader-svg.so; do
       patchelf $lib --replace-needed libxml2.so.2 libxml2.so.16
     done
 
