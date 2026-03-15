From: "Benjamin Doron" <benjamin.doron@9elements.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] pkgs/vmware-workstation: 17.6.4 -> 25H2u1
Date: Sun, 15 Mar 2026 17:04:32 +0000
Message-ID: <500139.patch.0b3d3034c9e6@nixpkgs.nixlore.dev>
In-Reply-To: <500139@nixpkgs.nixlore.dev>
References: <500139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500139/commits/0b3d3034c9e68a04b2c537c5fcc27bf16c8e37f2
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update VMware Workstation to 25H2u1, the latest version available.

It appears as though VMware upgraded their shipped libxml2 without
recompiling a few of their libraries against it. Using patchelf to
replace libxml2 in these libraries with the upgraded version works.
This was testing by starting the app to create and start a VM.

Signed-off-by: Benjamin Doron <benjamin.doron@9elements.com>
(cherry picked from commit da4564f7a256ebd65c956dfb085d917ea8a8a32e)
---
 pkgs/by-name/vm/vmware-workstation/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index d21eb8b0f67e..4b49ecb3b8d2 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -35,12 +35,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vmware-workstation";
-  version = "17.6.4";
-  build = "24832109";
+  version = "25H2u1";
+  build = "25219725";
 
   src = fetchurl {
-    url = "https://archive.org/download/vmware-workstation-full-${finalAttrs.version}-${finalAttrs.build}.x86_64/VMware-Workstation-Full-${finalAttrs.version}-${finalAttrs.build}.x86_64.bundle";
-    hash = "sha256-ZPv7rqzEiGVGgRQ2Kiu6rekRDMnoe8O9k4OWun8Zqb0=";
+    url = "https://archive.org/download/VMware-Workstation-Full-${finalAttrs.version}-${finalAttrs.build}.x86_64/VMware-Workstation-Full-${finalAttrs.version}-${finalAttrs.build}.x86_64.bundle";
+    hash = "sha256-chqpPE68qlGsbbde2Xx6TbEKqIEQRGiQ2x5Av6/HVmo=";
   };
 
   vmware-unpack-env = buildFHSEnv {
@@ -209,7 +209,6 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r $unpacked/lib/modules $out/lib/vmware/
     cp -r $unpacked/lib/include $out/lib/vmware/
 
-    cp -r $unpacked/extra/checkvm $out/bin/
     cp -r $unpacked/extra/modules.xml $out/lib/vmware/modules/
 
     ln -s $out/lib/vmware/bin/appLoader $out/lib/vmware/bin/vmware-vmblock-fuse
@@ -365,6 +364,11 @@ stdenv.mkDerivation (finalAttrs: {
       fi
     done
 
+    # VMware upgraded their shipped libxml2 without recompiling these libraries against it?
+    for lib in $out/lib/vmware/lib/{libcroco-0.6.so.3/libcroco-0.6.so.3,librsvg-2.so.2/librsvg-2.so.2} $out/lib/vmware/libconf/lib/gtk-3.0/3.0.0/loaders/libpixbufloader-svg.so; do
+      patchelf $lib --replace-needed libxml2.so.2 libxml2.so.16
+    done
+
     runHook postInstall
   '';
 
