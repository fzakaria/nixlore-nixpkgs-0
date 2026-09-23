From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] wire-desktop: actually install desktop file
Date: Wed, 23 Sep 2026 12:20:33 +0000
Message-ID: <566170.patch.8676c1818ac9@nixpkgs.nixlore.dev>
In-Reply-To: <566170@nixpkgs.nixlore.dev>
References: <566170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566170/commits/8676c1818ac905696ac518fe3f8585d43dff0259
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wire-desktop/package.nix | 34 +++++++++++++-----------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/wi/wire-desktop/package.nix b/pkgs/by-name/wi/wire-desktop/package.nix
index 498720bbc790..511885c6f825 100644
--- a/pkgs/by-name/wi/wire-desktop/package.nix
+++ b/pkgs/by-name/wi/wire-desktop/package.nix
@@ -8,6 +8,7 @@
   yarn-berry_3,
   makeWrapper,
   makeDesktopItem,
+  copyDesktopItems,
   darwin,
   zip,
   jq,
@@ -70,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     yarn-berry.yarnBerryConfigHook
     yarn-berry
     makeWrapper
+    copyDesktopItems
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     jq
@@ -152,21 +154,23 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  desktopItem = makeDesktopItem {
-    categories = [
-      "Network"
-      "InstantMessaging"
-      "Chat"
-      "VideoConference"
-    ];
-    comment = "Secure messenger for everyone";
-    desktopName = "Wire";
-    exec = "wire-desktop %U";
-    genericName = "Secure messenger";
-    icon = "wire-desktop";
-    name = "wire-desktop";
-    startupWMClass = "Wire";
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      categories = [
+        "Network"
+        "InstantMessaging"
+        "Chat"
+        "VideoConference"
+      ];
+      comment = "Secure messenger for everyone";
+      desktopName = "Wire";
+      exec = "wire-desktop %U";
+      genericName = "Secure messenger";
+      icon = "wire-desktop";
+      name = "wire-desktop";
+      startupWMClass = "Wire";
+    })
+  ];
 
   meta = {
     description = "Modern, secure messenger for everyone";
