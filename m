From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] cups-idprt-tspl: 1.4.7 -> 1.4.9
Date: Fri, 30 Oct 2026 19:07:35 +0000
Message-ID: <581082.patch.ce6ccc6ee8bb@nixpkgs.nixlore.dev>
In-Reply-To: <581082@nixpkgs.nixlore.dev>
References: <581082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581082/commits/ce6ccc6ee8bb89c0cf8fbb67c981bee349af8295
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also use fetchzip, and tolerate the absence of backup PPD files.

Assisted-by: Claude Sonnet 5.5
---
 pkgs/by-name/cu/cups-idprt-tspl/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/cu/cups-idprt-tspl/package.nix b/pkgs/by-name/cu/cups-idprt-tspl/package.nix
index f165015c14f4..9d15187c7132 100644
--- a/pkgs/by-name/cu/cups-idprt-tspl/package.nix
+++ b/pkgs/by-name/cu/cups-idprt-tspl/package.nix
@@ -1,23 +1,21 @@
 {
   stdenvNoCC,
   lib,
-  fetchurl,
+  fetchzip,
   autoPatchelfHook,
   cups,
   e2fsprogs,
   krb5,
   libxcrypt-legacy,
-  unzip,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "cups-idprt-tspl";
-  version = "1.4.7";
+  version = "1.4.9";
 
-  src = fetchurl {
-    name = "idprt_tspl_printer_linux_driver.zip"; # This is not the original name, but there was debate about whether rec or finalAttrs should be used, so I just renamed it
-    url = "https://www.idprt.com/prt_v2/files/down_file/id/283/fid/668.html"; # NOTE: This is NOT an HTML page, but a ZIP file
-    hash = "sha256-P3AKSqCh5onOv0itJayEJ6P5pmlkOwOh1OtUjg40BRw=";
+  src = fetchzip {
+    url = "https://foreverfile.hprtcloud.com/hygj/annex_file/2026_09_21/34fU8Zn99OEzcQhg/idprt_tspl_printer_linux_driver_v1.4.9.zip";
+    hash = "sha256-OYwsXnJsDBlHUllDhqBMC9a8Q1uKeuWirlS+DJpPtM4=";
   };
 
   buildInputs = [
@@ -28,7 +26,6 @@ stdenvNoCC.mkDerivation {
   ];
   nativeBuildInputs = [
     autoPatchelfHook
-    unzip
   ];
 
   installPhase =
@@ -46,7 +43,7 @@ stdenvNoCC.mkDerivation {
       mkdir -p $out/share/cups/model $out/lib/cups/filter
       cp -r filter/${arch}/. $out/lib/cups/filter
       cp -r ppd/. $out/share/cups/model
-      rm $out/share/cups/model/*.ppd~
+      find $out/share/cups/model -name '*.ppd~' -delete
       chmod +x $out/lib/cups/filter/*
       runHook postInstall
     '';
