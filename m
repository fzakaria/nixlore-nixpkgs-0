From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] woeusb-ng: no with lib; in meta
Date: Sun, 23 Nov 2025 10:36:42 +0000
Message-ID: <464221.patch.eafaf6e3a59d@nixpkgs.nixlore.dev>
In-Reply-To: <464221@nixpkgs.nixlore.dev>
References: <464221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464221/commits/eafaf6e3a59dd66171c9c624f86a6079adb9708b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woeusb-ng/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wo/woeusb-ng/package.nix b/pkgs/by-name/wo/woeusb-ng/package.nix
index 05b8442b856e..962b49a8434b 100644
--- a/pkgs/by-name/wo/woeusb-ng/package.nix
+++ b/pkgs/by-name/wo/woeusb-ng/package.nix
@@ -48,11 +48,11 @@ buildPythonApplication rec {
   # Unable to access the X Display, is $DISPLAY set properly?
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Tool to create a Windows USB stick installer from a real Windows DVD or image";
     homepage = "https://github.com/WoeUSB/WoeUSB-ng";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ stunkymonkey ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ stunkymonkey ];
+    platforms = lib.platforms.linux;
   };
 }
