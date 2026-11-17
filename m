From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] orthorobot: inline let bindings
Date: Tue, 17 Nov 2026 21:53:16 +0000
Message-ID: <589647.patch.c963496dd2a1@nixpkgs.nixlore.dev>
In-Reply-To: <589647@nixpkgs.nixlore.dev>
References: <589647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589647/commits/c963496dd2a1677cc33b6cbf2c81ea1c0398a42c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orthorobot/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/or/orthorobot/package.nix b/pkgs/by-name/or/orthorobot/package.nix
index e2516d336447..f094197fee1d 100644
--- a/pkgs/by-name/or/orthorobot/package.nix
+++ b/pkgs/by-name/or/orthorobot/package.nix
@@ -12,12 +12,6 @@
   zip,
 }:
 
-let
-  icon = fetchurl {
-    url = "https://stabyourself.net/images/screenshots/orthorobot-5.png";
-    sha256 = "13fa4divdqz4vpdij1lcs5kf6w2c4jm3cc9q6bz5h7lkng31jzi6";
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "orthorobot";
   version = "1.1.1";
@@ -33,7 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
     (makeDesktopItem {
       name = "orthorobot";
       exec = "orthorobot";
-      icon = icon;
+      icon = fetchurl {
+        url = "https://stabyourself.net/images/screenshots/orthorobot-5.png";
+        sha256 = "13fa4divdqz4vpdij1lcs5kf6w2c4jm3cc9q6bz5h7lkng31jzi6";
+      };
       comment = "A perspective based puzzle game, where you flatten the view to move across gaps";
       desktopName = "Orthorobot";
       genericName = "Perspective puzzle game";
