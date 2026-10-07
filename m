From: "Quinn Unger" <quinn.unger@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] quartus-prime-lite: fix downloads with new baseURL and UA
Date: Wed, 07 Oct 2026 12:26:53 +0000
Message-ID: <571297.patch.d7146021e844@nixpkgs.nixlore.dev>
In-Reply-To: <571297@nixpkgs.nixlore.dev>
References: <571297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571297/commits/d7146021e84436c12cc0ebc6086bcb11b8aaf363
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quartus-prime-lite/quartus.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index 1d87ac26bf6f..fd59a7643383 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -134,7 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
     };
     mainInstaller = "QuartusLiteSetup-${finalAttrs.version}-linux.run";
     # Make it a bit easier to override the download URL schema.
-    baseURL = "https://downloads.intel.com/akdlm/software/acdsinst";
+    baseURL = "https://download.altera.com/akdlm/software/acdsinst";
     # e.g. "23.1std.1.993" -> "23.1std/993"
     URLdir = "${lib.versions.majorMinor finalAttrs.version}std/${lib.elemAt (lib.splitVersion finalAttrs.version) 4}/ib_installers";
     download =
@@ -142,11 +142,15 @@ stdenv.mkDerivation (finalAttrs: {
       fetchurl {
         inherit name hash;
         url = "${finalAttrs.finalPackage.baseURL}/${finalAttrs.finalPackage.URLdir}/${name}";
+        curlOptsList = [
+          "--user-agent"
+          "Alterabot/1.0"
+        ];
       };
   };
 
   meta = {
-    homepage = "https://fpgasoftware.intel.com";
+    homepage = "https://www.altera.com/downloads/fpga-development-tools/quartus-prime-lite-current";
     description = "FPGA design and simulation software";
     mainProgram = "quartus";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
