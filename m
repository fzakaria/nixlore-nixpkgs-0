From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/68] minidlna: refactor
Date: Fri, 06 Feb 2026 21:30:06 +0000
Message-ID: <487760.patch.535affd956d0@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/535affd956d095f081eb8bdd3d30d4aa852f2cd6
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/mi/minidlna/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mi/minidlna/package.nix b/pkgs/by-name/mi/minidlna/package.nix
index 63a6a356d9a3..8f3d82e808e8 100644
--- a/pkgs/by-name/mi/minidlna/package.nix
+++ b/pkgs/by-name/mi/minidlna/package.nix
@@ -17,16 +17,13 @@
   zlib,
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "minidlna";
   version = "1.3.3";
-in
-stdenv.mkDerivation {
-  inherit pname version;
 
   src = fetchgit {
     url = "https://git.code.sf.net/p/minidlna/git";
-    rev = "v${builtins.replaceStrings [ "." ] [ "_" ] version}";
+    rev = "v${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
     hash = "sha256-InsSguoGi1Gp8R/bd4/c16xqRuk0bRsgw7wvcbokgKo=";
   };
 
@@ -75,4 +72,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.linux;
     mainProgram = "minidlnad";
   };
-}
+})
