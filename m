From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imsprog: fix license
Date: Mon, 12 Oct 2026 18:03:53 +0000
Message-ID: <573296.patch.22c1c77dba27@nixpkgs.nixlore.dev>
In-Reply-To: <573296@nixpkgs.nixlore.dev>
References: <573296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573296/commits/22c1c77dba27b73f99847150169b1f0b38700379
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/im/imsprog/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
index 9839d9ae3c2f..aa408676e3d6 100644
--- a/pkgs/by-name/im/imsprog/package.nix
+++ b/pkgs/by-name/im/imsprog/package.nix
@@ -74,11 +74,14 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/bigbigmdm/IMSProg/releases/tag/v${finalAttrs.version}";
     description = "Free I2C, MicroWire and SPI EEPROM/Flash chip programmer tool for CH341A device";
     homepage = "https://github.com/bigbigmdm/IMSProg";
-    license = with lib.licenses; [
-      gpl3Plus
-      gpl2Plus
-      lgpl21Only
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        gpl3Plus
+        gpl2Plus
+        lgpl21Only
+        bsd1
+      ];
     mainProgram = "IMSProg";
     maintainers = with lib.maintainers; [ wucke13 ];
     platforms = lib.platforms.unix;
