From: "Daniel Fahey" <dpf@helmcontrol.ltd>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_labelife-label-printer:_2.3.1.001_=E2=86=92_2.3.2.0?= =?utf-8?q?02?=
Date: Wed, 05 Aug 2026 12:41:14 +0000
Message-ID: <549518.patch.1bb6f06c587c@nixpkgs.nixlore.dev>
In-Reply-To: <549518@nixpkgs.nixlore.dev>
References: <549518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549518/commits/1bb6f06c587c12bea3acd89cc13b82ce39127d9d
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No release notes, diff can be reviewed in signed mirror:
https://github.com/daniel-fahey/labelife-linux-driver-archive/commit/2c694472e0e4455b46876cf0d770a533b5faece7

Simplifies `meta.{description,longDescription}`.
---
 .../la/labelife-label-printer/package.nix     | 32 ++++++-------------
 1 file changed, 10 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/la/labelife-label-printer/package.nix b/pkgs/by-name/la/labelife-label-printer/package.nix
index a0e3cbed840a..02ca073c19d9 100644
--- a/pkgs/by-name/la/labelife-label-printer/package.nix
+++ b/pkgs/by-name/la/labelife-label-printer/package.nix
@@ -15,18 +15,19 @@ let
     i686-linux = "i386";
     x86_64-linux = "x86_64";
   };
+  archiveSnapshot = "20260804054912";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "labelife-label-printer";
-  version = "2.3.1.001";
+  version = "2.3.2.002";
 
   arch =
     archAttrset.${stdenv.hostPlatform.system}
       or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   src = fetchurl {
-    url = "https://web.archive.org/web/20260607010653/https://oss.qu-in.ltd/Labelife/Label_Printer_Driver_Linux.zip";
-    hash = "sha256-qpsyOuTrOTcXEQeCNNRV0QeV0s0RD2eqy/tGTA7qMWA=";
+    url = "https://web.archive.org/web/${archiveSnapshot}/https://oss.qu-in.ltd/Labelife/Label_Printer_Driver_Linux.zip";
+    hash = "sha256-UJ2wHQllvj1nY/rwrINwBzyCQP/KwwTSrlyuNXguq5o=";
   };
 
   nativeBuildInputs = [
@@ -38,11 +39,11 @@ stdenv.mkDerivation (finalAttrs: {
   unpackPhase = ''
     runHook preUnpack
 
-    # Extract outer ZIP file
-    unzip -q ${finalAttrs.src}
+    # Extract outer ZIP file, flattening paths (so the inner tarball lands in cwd)
+    unzip -qj ${finalAttrs.src}
 
-    # Extract inner tar.gz with --strip-components=1 to remove the `LabelPrinter-${finalAttrs.version}/` prefix
-    tar -xzf LabelPrinter-${finalAttrs.version}.tar.gz --strip-components=1
+    # Extract inner tar.gz with --strip-components=1 to remove the version-prefixed top directory
+    tar -xzf *.tar.gz --strip-components=1
 
     runHook postUnpack
   '';
@@ -61,25 +62,12 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "CUPS driver for several Labelife-compatible thermal label printers";
+    description = "CUPS driver for Labelife-compatible thermal label printers";
     downloadPage = "https://labelife.net/#/chart";
     homepage = "https://labelife.net";
     license = lib.licenses.unfree;
     longDescription = ''
-      CUPS driver for Labelife-compatible thermal label printers.
-      Supported printer families include D-series (D420D, D520, D530,
-      D550), PM-series (PM-241, PM-246S, PM-249, PM-344), T-series
-      (T200, T300, T410, T460, T800), CT-series (CT200, CT310, CT510),
-      AM-series (AM-242, AM-243), and others (A646, PL70, DS-50P, 6XL).
-
-      Many models are available in multiple connectivity variants
-      (BT, WF, WIFI).
-
-      Brands using Labelife drivers include:
-      - Phomemo
-      - Itari
-      - Omezizy
-      - Aimo
+      Supports printers from Phomemo, Itari, Omezizy, and Aimo.
     '';
     maintainers = with lib.maintainers; [ daniel-fahey ];
     platforms = lib.attrNames archAttrset;
