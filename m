From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/31] astrolog: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:23:07 +0000
Message-ID: <516135.patch.774c8a3ad7de@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/774c8a3ad7de700baa6a7c2c5cbc97c5a1dbd7fe
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astrolog/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/astrolog/package.nix b/pkgs/by-name/as/astrolog/package.nix
index 6dfa4b421878..2532e5518e41 100644
--- a/pkgs/by-name/as/astrolog/package.nix
+++ b/pkgs/by-name/as/astrolog/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
 
   patchPhase = ''
     sed -i "s:~/astrolog:$out/astrolog:g" astrolog.h
-    substituteInPlace Makefile --replace cc "$CC" --replace strip "$STRIP"
+    substituteInPlace Makefile --replace-fail cc "$CC" --replace-fail strip "$STRIP"
   '';
 
   buildInputs = [ libx11 ];
