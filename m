From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uasm: set NIX_CFLAGS_COMPILE correctly
Date: Sun, 01 Mar 2026 17:22:18 +0000
Message-ID: <495558.patch.c6a8df061ac3@nixpkgs.nixlore.dev>
In-Reply-To: <495558@nixpkgs.nixlore.dev>
References: <495558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495558/commits/c6a8df061ac36dc7485e8b9af8119f7373633d40
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ua/uasm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ua/uasm/package.nix b/pkgs/by-name/ua/uasm/package.nix
index 00fd015ef578..0034faf72fbe 100644
--- a/pkgs/by-name/ua/uasm/package.nix
+++ b/pkgs/by-name/ua/uasm/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
       "Makefile-Linux-GCC-64.mak";
 
   # Needed for compiling with GCC > 13
-  env.NIX_CFLAGS_COMPILE = lib.escapeShellArgs [
+  env.NIX_CFLAGS_COMPILE = toString [
     "-std=c99"
     "-Wno-incompatible-pointer-types"
     "-Wno-int-conversion"
