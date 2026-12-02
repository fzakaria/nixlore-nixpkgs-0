From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powermanga: unbreak on darwin
Date: Wed, 02 Dec 2026 15:57:39 +0000
Message-ID: <596685.patch.2e57f0c2a47b@nixpkgs.nixlore.dev>
In-Reply-To: <596685@nixpkgs.nixlore.dev>
References: <596685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596685/commits/2e57f0c2a47ba7a6cf122690c91e5c56f4c8bcf5
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/po/powermanga/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/powermanga/package.nix b/pkgs/by-name/po/powermanga/package.nix
index 50f51acc53e7..c6f06b7bb706 100644
--- a/pkgs/by-name/po/powermanga/package.nix
+++ b/pkgs/by-name/po/powermanga/package.nix
@@ -33,6 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
     ./bootstrap
   '';
 
+  configureFlags = [
+    "--disable-sdltest"
+  ];
+
   installFlags = [
     # Default is $(out)/games
     "gamesdir=$(out)/bin"
@@ -56,6 +60,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ fgaz ];
     platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
