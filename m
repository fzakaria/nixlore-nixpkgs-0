From: "flurie" <alex@flurie.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ac-library: fix darwin build
Date: Sat, 08 Nov 2025 20:12:46 +0000
Message-ID: <459860.patch.afd4343cadc0@nixpkgs.nixlore.dev>
In-Reply-To: <459860@nixpkgs.nixlore.dev>
References: <459860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459860/commits/afd4343cadc0088ef89379347634f2745de87d53
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/ac-library/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ac/ac-library/package.nix b/pkgs/by-name/ac/ac-library/package.nix
index 2123dd086cb1..b112b8128a81 100644
--- a/pkgs/by-name/ac/ac-library/package.nix
+++ b/pkgs/by-name/ac/ac-library/package.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     NIX_CFLAGS_COMPILE = toString [
       "-Wno-error=array-bounds"
+      "-Wno-character-conversion"
     ];
   };
 
