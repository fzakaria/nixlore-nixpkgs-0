From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lpac: support qmi and mbim
Date: Thu, 21 Aug 2025 13:24:51 +0000
Message-ID: <435574.patch.aba5e04b7927@nixpkgs.nixlore.dev>
In-Reply-To: <435574@nixpkgs.nixlore.dev>
References: <435574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435574/commits/aba5e04b792772ef1d9ddf8d4b271565ea9baadc
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this, I can successfully talk to a 9esim card plugged into a
Quectel EC25 LTE modem, setting PAC_APDU_QMI_DEVICE=/dev/cdc-wdm0 and
LPAC_APDU=qmi.
---
 pkgs/by-name/lp/lpac/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lp/lpac/package.nix b/pkgs/by-name/lp/lpac/package.nix
index 42eeb48f995e..dec353ca3f32 100644
--- a/pkgs/by-name/lp/lpac/package.nix
+++ b/pkgs/by-name/lp/lpac/package.nix
@@ -6,8 +6,12 @@
   pkg-config,
   pcsclite,
   curl,
+  libmbim,
+  libqmi,
   withDrivers ? true,
   withLibeuicc ? true,
+  withMbim ? true,
+  withQmi ? true,
   nix-update-script,
 }:
 
@@ -33,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "LPAC_DYNAMIC_DRIVERS" withDrivers)
     (lib.cmakeBool "LPAC_DYNAMIC_LIBEUICC" withLibeuicc)
+    (lib.cmakeBool "LPAC_WITH_APDU_MBIM" withMbim)
+    (lib.cmakeBool "LPAC_WITH_APDU_QMI" withQmi)
   ];
 
   nativeBuildInputs = [
@@ -43,7 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     curl
     pcsclite
-  ];
+  ]
+  ++ optional withMbim libmbim
+  ++ optional withQmi libqmi;
 
   postInstall = ''
     mkdir -p $out/share/doc/lpac
