From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnomeExtensions: correct `meta` for overridden extensions
Date: Mon, 26 Oct 2026 00:17:24 +0000
Message-ID: <579029.patch.2c2bea69bb4e@nixpkgs.nixlore.dev>
In-Reply-To: <579029@nixpkgs.nixlore.dev>
References: <579029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579029/commits/2c2bea69bb4ef03165a42eab5c605100582f72c2
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures we inherit correct `meta.platforms`. Otherwise eval
includes the affected extensions for darwin.
---
 .../desktops/gnome/extensions/extensionOverrides.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 7f184d84c81a..c6cef048d93a 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -73,7 +73,9 @@ lib.trivial.pipe super [
   }))
 
   (patchExtension "caffeine@patapon.info" (old: {
-    meta.maintainers = with lib.maintainers; [ eperuffo ];
+    meta = old.meta // {
+      maintainers = with lib.maintainers; [ eperuffo ];
+    };
   }))
 
   (patchExtension "copyous@boerdereinar.dev" (old: {
@@ -90,7 +92,9 @@ lib.trivial.pipe super [
   }))
 
   (patchExtension "dash-to-dock@micxgx.gmail.com" (old: {
-    meta.maintainers = with lib.maintainers; [ rhoriguchi ];
+    meta = old.meta // {
+      maintainers = with lib.maintainers; [ rhoriguchi ];
+    };
   }))
 
   (patchExtension "ddterm@amezin.github.com" (old: {
@@ -232,7 +236,9 @@ lib.trivial.pipe super [
         typelibPath = lib.makeSearchPath "/lib/girepository-1.0" [ libgtop ];
       })
     ];
-    meta.maintainers = with lib.maintainers; [ andersk ];
+    meta = old.meta // {
+      maintainers = with lib.maintainers; [ andersk ];
+    };
   }))
 
   (patchExtension "user-theme-x@tuberry.github.io" (old: {
