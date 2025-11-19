From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rtl8192su-firmware: set sourceProvenance, remove 'with lib'
Date: Wed, 19 Nov 2025 13:08:44 +0000
Message-ID: <463179.patch.28c13ca1d384@nixpkgs.nixlore.dev>
In-Reply-To: <463179@nixpkgs.nixlore.dev>
References: <463179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463179/commits/28c13ca1d3849ab38e48903c5d6e9f276f19b07f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtl8192su-firmware/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/rt/rtl8192su-firmware/package.nix b/pkgs/by-name/rt/rtl8192su-firmware/package.nix
index 351e5f48c543..ae78bc92c8d9 100644
--- a/pkgs/by-name/rt/rtl8192su-firmware/package.nix
+++ b/pkgs/by-name/rt/rtl8192su-firmware/package.nix
@@ -30,11 +30,12 @@ stdenvNoCC.mkDerivation {
     done
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Firmware for Realtek RTL8188SU/RTL8191SU/RTL8192SU";
     homepage = "https://github.com/chunkeey/rtl8192su";
-    license = licenses.unfreeRedistributableFirmware;
-    maintainers = with maintainers; [ mic92 ];
-    platforms = with platforms; linux;
+    license = lib.licenses.unfreeRedistributableFirmware;
+    maintainers = with lib.maintainers; [ mic92 ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
   };
 }
