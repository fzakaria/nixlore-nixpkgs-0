From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wipeout-rewrite: Fix cross
Date: Sun, 16 Aug 2026 19:19:05 +0000
Message-ID: <553411.patch.209c246b6cf3@nixpkgs.nixlore.dev>
In-Reply-To: <553411@nixpkgs.nixlore.dev>
References: <553411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553411/commits/209c246b6cf3777af9194921dbb58ed441bba488
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wipeout-rewrite/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wipeout-rewrite/package.nix b/pkgs/by-name/wi/wipeout-rewrite/package.nix
index f5e8ad6f897c..47dc3cbb9a92 100644
--- a/pkgs/by-name/wi/wipeout-rewrite/package.nix
+++ b/pkgs/by-name/wi/wipeout-rewrite/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Don't rely on sdl2-config (gives issues with strictDeps & cross)
     ''
       substituteInPlace Makefile \
-        --replace-fail 'sdl2-config' 'pkg-config sdl2'
+        --replace-fail 'sdl2-config' "$PKG_CONFIG sdl2"
     ''
     # Hardcode path to our sdl_gamecontrollerdb (with a check to make sure it actually exists)
     + ''
