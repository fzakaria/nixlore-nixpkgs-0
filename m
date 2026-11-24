From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frotz: fix build on darwin
Date: Tue, 24 Nov 2026 06:37:31 +0000
Message-ID: <592445.patch.15beb1a2bf24@nixpkgs.nixlore.dev>
In-Reply-To: <592445@nixpkgs.nixlore.dev>
References: <592445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592445/commits/15beb1a2bf2424c35b4b8740af06f7830a54d388
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fr/frotz/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frotz/package.nix b/pkgs/by-name/fr/frotz/package.nix
index 1a54ee74bb60..6cee2bb604e7 100644
--- a/pkgs/by-name/fr/frotz/package.nix
+++ b/pkgs/by-name/fr/frotz/package.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [
     "PREFIX=${placeholder "out"}"
     "HOMEBREW_PREFIX=/var/empty"
-    "CURSES_CONFIG=$PKG_CONFIG ncurses"
+    "CURSES_CONFIG=$(PKG_CONFIG) ncurses"
   ];
 
   buildFlags = [ frontend ];
