From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/24] scenic-view: migrate to finalAttrs
Date: Sat, 24 Jan 2026 17:15:56 +0000
Message-ID: <483404.patch.8bfd5673e48f@nixpkgs.nixlore.dev>
In-Reply-To: <483404@nixpkgs.nixlore.dev>
References: <483404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483404/commits/8bfd5673e48fe6110f125ad1e9a980541ff9d09d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scenic-view/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scenic-view/package.nix b/pkgs/by-name/sc/scenic-view/package.nix
index 9ebf9942785a..10927ff78606 100644
--- a/pkgs/by-name/sc/scenic-view/package.nix
+++ b/pkgs/by-name/sc/scenic-view/package.nix
@@ -42,7 +42,7 @@ let
   };
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   inherit pname version src;
   nativeBuildInputs = [
     gradle
@@ -88,4 +88,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ wirew0rm ];
     platforms = lib.platforms.all;
   };
-}
+})
