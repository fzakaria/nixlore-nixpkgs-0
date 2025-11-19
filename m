From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel2200BGFirmware: set sourceProvenance, remove 'with lib'
Date: Wed, 19 Nov 2025 13:01:01 +0000
Message-ID: <463176.patch.6cdce4328cfc@nixpkgs.nixlore.dev>
In-Reply-To: <463176@nixpkgs.nixlore.dev>
References: <463176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463176/commits/6cdce4328cfcadaaa3b3395683bd969b65012130
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel2200BGFirmware/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/intel2200BGFirmware/package.nix b/pkgs/by-name/in/intel2200BGFirmware/package.nix
index f419d57819ea..6fd21c618244 100644
--- a/pkgs/by-name/in/intel2200BGFirmware/package.nix
+++ b/pkgs/by-name/in/intel2200BGFirmware/package.nix
@@ -24,11 +24,12 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Firmware for Intel 2200BG cards";
     homepage = "https://ipw2200.sourceforge.net/firmware.php";
-    license = licenses.unfreeRedistributableFirmware;
-    maintainers = with maintainers; [ sternenseemann ];
-    platforms = platforms.linux;
+    license = lib.licenses.unfreeRedistributableFirmware;
+    maintainers = with lib.maintainers; [ sternenseemann ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
   };
 }
