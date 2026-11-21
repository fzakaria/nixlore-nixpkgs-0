From: "eveeifyeve" <open-source@eveeifyeve.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnused: fix build on MinGW systems
Date: Sat, 21 Nov 2026 03:41:00 +0000
Message-ID: <591142.patch.881c794d57bc@nixpkgs.nixlore.dev>
In-Reply-To: <591142@nixpkgs.nixlore.dev>
References: <591142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591142/commits/881c794d57bc3ba14263fe7f60f29a9eb4942e54
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnused/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnused/package.nix b/pkgs/by-name/gn/gnused/package.nix
index ba45205c1359..c01328c6ca91 100644
--- a/pkgs/by-name/gn/gnused/package.nix
+++ b/pkgs/by-name/gn/gnused/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     license = lib.licenses.gpl3Plus;
 
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
     maintainers = with lib.maintainers; [ mic92 ];
     mainProgram = "sed";
   };
