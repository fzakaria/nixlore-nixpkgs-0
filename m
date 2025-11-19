From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreelec-dvb-firmware: set sourceProvenance, modernize
Date: Wed, 19 Nov 2025 13:37:25 +0000
Message-ID: <463189.patch.c83d3445edff@nixpkgs.nixlore.dev>
In-Reply-To: <463189@nixpkgs.nixlore.dev>
References: <463189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463189/commits/c83d3445edff5bc5bfd3f84dd38ab1e4ac7943eb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libreelec-dvb-firmware/package.nix     | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/libreelec-dvb-firmware/package.nix b/pkgs/by-name/li/libreelec-dvb-firmware/package.nix
index 6841383511f2..409f61eca3cb 100644
--- a/pkgs/by-name/li/libreelec-dvb-firmware/package.nix
+++ b/pkgs/by-name/li/libreelec-dvb-firmware/package.nix
@@ -4,15 +4,15 @@
   lib,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "libreelec-dvb-firmware";
   version = "1.5.0";
 
   src = fetchFromGitHub {
-    repo = "dvb-firmware";
     owner = "LibreElec";
-    rev = version;
-    sha256 = "sha256-uEobcv5kqGxIOfSVVKH+iT7DHPF13OFiRF7c1GIUqtU=";
+    repo = "dvb-firmware";
+    tag = finalAttrs.version;
+    hash = "sha256-uEobcv5kqGxIOfSVVKH+iT7DHPF13OFiRF7c1GIUqtU=";
   };
 
   installPhase = ''
@@ -25,11 +25,12 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "DVB firmware from LibreELEC";
     homepage = "https://github.com/LibreELEC/dvb-firmware";
-    license = licenses.unfreeRedistributableFirmware;
-    maintainers = with maintainers; [ kittywitch ];
-    platforms = platforms.linux;
+    license = lib.licenses.unfreeRedistributableFirmware;
+    maintainers = with lib.maintainers; [ kittywitch ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
   };
-}
+})
