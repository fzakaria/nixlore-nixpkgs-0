From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] cups-idprt-sp900: use fetchzip
Date: Fri, 30 Oct 2026 19:07:34 +0000
Message-ID: <581082.patch.1e695b4f2273@nixpkgs.nixlore.dev>
In-Reply-To: <581082@nixpkgs.nixlore.dev>
References: <581082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581082/commits/1e695b4f227355f57ff1c9dd92c0214acaa2b395
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5.5
---
 pkgs/by-name/cu/cups-idprt-sp900/package.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/cu/cups-idprt-sp900/package.nix b/pkgs/by-name/cu/cups-idprt-sp900/package.nix
index 34243a325ee7..3a8f8944ad21 100644
--- a/pkgs/by-name/cu/cups-idprt-sp900/package.nix
+++ b/pkgs/by-name/cu/cups-idprt-sp900/package.nix
@@ -1,25 +1,22 @@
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
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation {
   pname = "cups-idprt-sp900";
   version = "1.4.0";
 
-  src = fetchurl {
-    name = "idprt_sp900_printer_linux_driver.zip";
-    url = "https://www.idprt.com/prt_v2/files/down_file/id/176/fid/498.html"; # NOTE: This is NOT an HTML page, but a ZIP file
-    hash = "sha256-+YVQTrqpi16xX+d/ulMtffpA9X7hwtWRiS/mIAw13n8=";
+  src = fetchzip {
+    url = "https://foreverfile.hprtcloud.com/hygj/annex_file/2025_11_05/ItLVsNAMOmZ33ZKy/idprt_sp900_printer_linux_driver_v1.4.0.tar.gz";
+    hash = "sha256-FcRjjtqEdbZeno7fjiY9XQhLJgOfHrwnXU1D+u28M4o=";
   };
-  sourceRoot = "idprt_sp900_printer_linux_driver_v${finalAttrs.version}/idprt_sp900_printer_linux_driver_v${finalAttrs.version}"; # >:|
 
   buildInputs = [
     cups
@@ -29,7 +26,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   ];
   nativeBuildInputs = [
     autoPatchelfHook
-    unzip
   ];
 
   installPhase =
@@ -61,4 +57,4 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ pandapip1 ];
   };
-})
+}
