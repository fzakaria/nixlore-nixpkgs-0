From: "tinger" <tinger@tinger.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] brscan5: 1.3.1-0 -> 1.8.1-0
Date: Fri, 27 Nov 2026 16:21:20 +0000
Message-ID: <594251.patch.e4b429015537@nixpkgs.nixlore.dev>
In-Reply-To: <594251@nixpkgs.nixlore.dev>
References: <594251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594251/commits/e4b429015537e7b03dfd039b038cffd8be6a9a70
X-GitHub-Login: tingerrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brother seems to have removed the older driver versions up to 1.7.0-0.
The new driver supports the DS-940DW portable scanner, which I've used
to test this.
---
 .../sane_extra_backends/brscan5_etc_files.nix    |  4 ++--
 nixos/tests/brscan5.nix                          |  2 +-
 pkgs/by-name/br/brscan5/package.nix              | 16 +++++++++-------
 3 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/hardware/sane_extra_backends/brscan5_etc_files.nix b/nixos/modules/services/hardware/sane_extra_backends/brscan5_etc_files.nix
index fe156c0c9e32..264c410c98e0 100644
--- a/nixos/modules/services/hardware/sane_extra_backends/brscan5_etc_files.nix
+++ b/nixos/modules/services/hardware/sane_extra_backends/brscan5_etc_files.nix
@@ -50,7 +50,7 @@ in
 stdenv.mkDerivation {
 
   name = "brscan5-etc-files";
-  version = "1.2.6-0";
+  version = "1.8.1-0";
   src = "${brscan5}/opt/brother/scanner/brscan5";
 
   nativeBuildInputs = [ brscan5 ];
@@ -62,7 +62,7 @@ stdenv.mkDerivation {
     mkdir -p "$TARGET_DIR"
     cp -rp "./models" "$TARGET_DIR"
     cp -rp "./brscan5.ini" "$TARGET_DIR"
-    cp -rp "./brsanenetdevice.cfg" "$TARGET_DIR"
+    cp -rp "./brsanenetdevice" "$TARGET_DIR"
     export NIX_REDIRECTS="/etc/opt/brother/scanner/brscan5/=$TARGET_DIR/"
     printf '${addAllNetDev netDevices}\n'
     ${addAllNetDev netDevices}
diff --git a/nixos/tests/brscan5.nix b/nixos/tests/brscan5.nix
index 419518859891..54f7229dfe73 100644
--- a/nixos/tests/brscan5.nix
+++ b/nixos/tests/brscan5.nix
@@ -33,7 +33,7 @@
     assert len([x for x in strace if re.match(regexp,x)]) > 0
 
     # module creates a config
-    cfg = machine.succeed('cat /etc/opt/brother/scanner/brscan5/brsanenetdevice.cfg')
+    cfg = machine.succeed('cat /etc/opt/brother/scanner/brscan5/brsanenetdevice/brsanenetdevice.cfg')
     assert 'DEVICE=a , "ADS-1200" , 0x4f9:0x459 , NODENAME=BRW0080927AFBCE' in cfg
     assert 'DEVICE=b , "ADS-1200" , 0x4f9:0x459 , IP-ADDRESS=192.168.1.2' in cfg
 
diff --git a/pkgs/by-name/br/brscan5/package.nix b/pkgs/by-name/br/brscan5/package.nix
index 64eb23743a3d..87d1dbaa9506 100644
--- a/pkgs/by-name/br/brscan5/package.nix
+++ b/pkgs/by-name/br/brscan5/package.nix
@@ -22,16 +22,18 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "brscan5";
-  version = "1.3.1-0";
+  version = "1.8.1-0";
   src =
     {
+      # Note that these downloads may be region-locked; testing further updates locally could
+      # require a VPN depending on your region.
       "i686-linux" = fetchurl {
         url = "https://download.brother.com/welcome/dlf104034/${pname}-${version}.i386.deb";
-        hash = "sha256-BgS64vwsKESJBDz9H2MDwcGiresROSNFP1b+7+zlE5c=";
+        hash = "sha256-uOX2NX7H+Tsyz5TX7SyAQD0UYYg6qGjAG6qxQu/wxLI=";
       };
       "x86_64-linux" = fetchurl {
         url = "https://download.brother.com/welcome/dlf104033/${pname}-${version}.amd64.deb";
-        hash = "sha256-0UMbXMBlyiZI90WG5FWEP2mIZEBsxXd11dtgtyuSDnY=";
+        hash = "sha256-jmxEnstL6zkXWTPkZS7SeUJjIvWfR1bsLh8FH8ELL+g=";
       };
     }
     ."${system}" or (throw "Unsupported system: ${system}");
@@ -61,9 +63,9 @@ stdenv.mkDerivation rec {
       # strings -n 10 --radix=d opt/brother/scanner/brscan5/libsane-brother5.so.1.0.7 | grep "/opt/brother/scanner/brscan5/models"
       patchOffsetBytes =
         if system == "x86_64-linux" then
-          86592
+          86976
         else if system == "i686-linux" then
-          79236
+          79536
         else
           throw "Unsupported system: ${system}";
     in
@@ -96,7 +98,7 @@ stdenv.mkDerivation rec {
     pushd $out/$PATH_TO_BRSCAN5
       ln -s libLxBsDeviceAccs.so.1.0.0 libLxBsDeviceAccs.so.1
       ln -s libLxBsNetDevAccs.so.1.0.0 libLxBsNetDevAccs.so.1
-      ln -s libLxBsScanCoreApi.so.3.2.0 libLxBsScanCoreApi.so.3
+      ln -s libLxBsScanCoreApi.so.3.2.6 libLxBsScanCoreApi.so.3
       ln -s libLxBsUsbDevAccs.so.1.0.0 libLxBsUsbDevAccs.so.1
       ln -s libsane-brother5.so.1.0.7 libsane-brother5.so.1
     popd
@@ -121,7 +123,7 @@ stdenv.mkDerivation rec {
 
     ETCDIR=$out/etc/opt/brother/scanner/brscan5
     mkdir -p $ETCDIR
-    cp -rp $PATH_TO_BRSCAN5/{models,brscan5.ini,brsanenetdevice.cfg} $ETCDIR/
+    cp -rp $PATH_TO_BRSCAN5/{models,brscan5.ini,brsanenetdevice} $ETCDIR/
 
     runHook postInstall
   '';
