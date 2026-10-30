From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] cups-idprt-barcode: 1.2.1 -> 1.2.21
Date: Fri, 30 Oct 2026 19:07:36 +0000
Message-ID: <581082.patch.861e22bd69f2@nixpkgs.nixlore.dev>
In-Reply-To: <581082@nixpkgs.nixlore.dev>
References: <581082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581082/commits/861e22bd69f2ab330e8e7c3ed5b666e2246ee686
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also use fetchzip.

Assisted-by: Claude Sonnet 5.5
---
 pkgs/by-name/cu/cups-idprt-barcode/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cu/cups-idprt-barcode/package.nix b/pkgs/by-name/cu/cups-idprt-barcode/package.nix
index a5e3a85b5a94..a79fb83d8224 100644
--- a/pkgs/by-name/cu/cups-idprt-barcode/package.nix
+++ b/pkgs/by-name/cu/cups-idprt-barcode/package.nix
@@ -1,26 +1,23 @@
 {
   stdenvNoCC,
   lib,
-  fetchurl,
+  fetchzip,
   autoPatchelfHook,
   cups,
-  unzip,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "cups-idprt-barcode";
-  version = "1.2.1";
+  version = "1.2.21";
 
-  src = fetchurl {
-    name = "idprt_label_printer_linux_driver.zip"; # This is not the original name, but there was debate about whether rec or finalAttrs should be used, so I just renamed it
-    url = "https://www.idprt.com/prt_v2/files/down_file/id/265/fid/600.html"; # NOTE: This is NOT an HTML page, but a ZIP file
-    hash = "sha256-jp8DDaTmCgNrHCJSSz1K3xDcSB8dQm6i1pICaMrBFaQ=";
+  src = fetchzip {
+    url = "https://foreverfile.hprtcloud.com/hygj/annex_file/2026_08_03/vzMD7D5IeyIYh979/idprt_label_printer_linux_driver_v1.2.21.zip";
+    hash = "sha256-HFEbVvCOzTeDEeWiBJ6+rmchirHMFxgPOV7U0NSSVLI=";
   };
 
   buildInputs = [ cups ];
   nativeBuildInputs = [
     autoPatchelfHook
-    unzip
   ];
 
   installPhase =
