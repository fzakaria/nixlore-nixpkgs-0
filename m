From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gams: use finalAttrs
Date: Mon, 16 Nov 2026 22:13:09 +0000
Message-ID: <589202.patch.9f4d07d633e2@nixpkgs.nixlore.dev>
In-Reply-To: <589202@nixpkgs.nixlore.dev>
References: <589202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589202/commits/9f4d07d633e2cd90cebafbf62402aeb7ab8995cc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gams/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gams/package.nix b/pkgs/by-name/ga/gams/package.nix
index 2ede57cfa086..5e57d580f833 100644
--- a/pkgs/by-name/ga/gams/package.nix
+++ b/pkgs/by-name/ga/gams/package.nix
@@ -8,11 +8,11 @@
   optgamsFile ? null,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "54.7.0";
   pname = "gams";
   src = fetchurl {
-    url = "https://d37drm4t2jghv5.cloudfront.net/distributions/${version}/linux/linux_x64_64_sfx.exe";
+    url = "https://d37drm4t2jghv5.cloudfront.net/distributions/${finalAttrs.version}/linux/linux_x64_64_sfx.exe";
     hash = "sha256-nLt8EdoLzlGCXD5nmFuxSSFKekFcjELCxjmgkZobS9I=";
   };
   unpackCmd = "unzip $src";
@@ -57,4 +57,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.Scriptkiddi ];
     platforms = lib.platforms.linux;
   };
-}
+})
