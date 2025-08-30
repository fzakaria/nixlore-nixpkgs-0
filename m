From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] usbsdmux: remove with lib
Date: Sat, 30 Aug 2025 16:08:00 +0000
Message-ID: <438658.patch.ac3e9c990e7d@nixpkgs.nixlore.dev>
In-Reply-To: <438658@nixpkgs.nixlore.dev>
References: <438658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438658/commits/ac3e9c990e7df67cbe271a7fe4b0468f64c86c91
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbsdmux/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/us/usbsdmux/package.nix b/pkgs/by-name/us/usbsdmux/package.nix
index cbc72f5b100c..111ca3bf23a3 100644
--- a/pkgs/by-name/us/usbsdmux/package.nix
+++ b/pkgs/by-name/us/usbsdmux/package.nix
@@ -39,11 +39,11 @@ python3Packages.buildPythonApplication rec {
 
   pythonImportsCheck = [ "usbsdmux" ];
 
-  meta = with lib; {
+  meta = {
     description = "Control software for the LXA USB-SD-Mux";
     homepage = "https://github.com/linux-automation/usbsdmux";
-    license = licenses.lgpl21;
-    maintainers = with maintainers; [ emantor ];
-    platforms = with platforms; linux;
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ emantor ];
+    platforms = with lib.platforms; linux;
   };
 }
