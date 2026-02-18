From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inetutils: switch to finalAttrs
Date: Wed, 18 Feb 2026 07:48:35 +0000
Message-ID: <491660.patch.04a4fd569a91@nixpkgs.nixlore.dev>
In-Reply-To: <491660@nixpkgs.nixlore.dev>
References: <491660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491660/commits/04a4fd569a916a521252f0af5dddcdc6ff6e55c4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dynamic attrs in rec are weird and deprecated in Lix.
Switch to finalAttrs to keep the workaround and not the deprecation.
---
 pkgs/by-name/in/inetutils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inetutils/package.nix b/pkgs/by-name/in/inetutils/package.nix
index 07f2c3d67e26..8b3d074e30fc 100644
--- a/pkgs/by-name/in/inetutils/package.nix
+++ b/pkgs/by-name/in/inetutils/package.nix
@@ -10,12 +10,12 @@
   libxcrypt,
   util-linux,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "inetutils";
   version = "2.7";
 
   src = fetchurl {
-    url = "mirror://gnu/inetutils/inetutils-${version}.tar.gz";
+    url = "mirror://gnu/inetutils/inetutils-${finalAttrs.version}.tar.gz";
     hash = "sha256-oVa+HN48XA/+/CYhgNk2mmBIQIeQeqVUxieH0vQOwIY=";
   };
 
@@ -125,4 +125,4 @@ stdenv.mkDerivation rec {
     */
     priority = (util-linux.meta.priority or lib.meta.defaultPriority) + 1;
   };
-}
+})
