From: "Walavouchey" <36758269+Walavouchey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kando: fix desktop item name
Date: Wed, 14 Oct 2026 18:12:34 +0000
Message-ID: <574087.patch.9f2323e722e0@nixpkgs.nixlore.dev>
In-Reply-To: <574087@nixpkgs.nixlore.dev>
References: <574087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574087/commits/9f2323e722e0f3daf911818baad00bba249b1a2b
X-GitHub-Login: Walavouchey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kando can't connect to the desktop portal using the app id
"menu.kando.Kando" if its corresponding desktop item doesn't exist. this
fixes the name mismatch
---
 pkgs/by-name/ka/kando/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kando/package.nix b/pkgs/by-name/ka/kando/package.nix
index cc57d9f7a3c7..e817e90c7072 100644
--- a/pkgs/by-name/ka/kando/package.nix
+++ b/pkgs/by-name/ka/kando/package.nix
@@ -124,7 +124,7 @@ buildNpmPackage (finalAttrs: {
 
   desktopItems = [
     (makeDesktopItem {
-      name = "kando";
+      name = "menu.kando.Kando";
       exec = "kando %U";
       icon = "kando";
       desktopName = "Kando";
