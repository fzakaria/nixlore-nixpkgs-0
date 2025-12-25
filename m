From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] icemon: modernise
Date: Thu, 25 Dec 2025 00:28:25 +0000
Message-ID: <473966.patch.1e18464f1bc2@nixpkgs.nixlore.dev>
In-Reply-To: <473966@nixpkgs.nixlore.dev>
References: <473966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473966/commits/1e18464f1bc2c31a821f9b1b0eeb9c71eaa67a4b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f39bb9b360260caafc94035e9bcc36edaef1db5d)
---
 pkgs/by-name/ic/icemon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ic/icemon/package.nix b/pkgs/by-name/ic/icemon/package.nix
index 863ffd5125c1..5ee2efba8036 100644
--- a/pkgs/by-name/ic/icemon/package.nix
+++ b/pkgs/by-name/ic/icemon/package.nix
@@ -12,7 +12,7 @@
   libarchive,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "icemon";
   version = "3.3-unstable-2025-05-15";
 
@@ -39,10 +39,10 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Icecream GUI Monitor";
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/icecc/icemon";
     license = lib.licenses.gpl2;
     maintainers = with lib.maintainers; [ emantor ];
     platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "icemon";
   };
-}
+})
