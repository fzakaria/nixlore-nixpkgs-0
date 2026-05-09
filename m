From: "Kauan Decarli" <kauandecarli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] thcrap-steam-proton-wrapper: remove zenity dependency
Date: Sat, 09 May 2026 19:02:46 +0000
Message-ID: <518476.patch.72dc0b04b41e@nixpkgs.nixlore.dev>
In-Reply-To: <518476@nixpkgs.nixlore.dev>
References: <518476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518476/commits/72dc0b04b41e69d7b58c48369ff3c5c783ed4b81
X-GitHub-Login: nerusuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script is meant to run from within Steam and use the zenity binary bundled in the Steam runtime. While having zenity as a dependency has the benefit of bringing a newer version, it has caused compatibility issues with the Steam runtime libraries.
---
 pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix b/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix
index 96b620681664..b4df96df288e 100644
--- a/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix
+++ b/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix
@@ -5,7 +5,6 @@
   makeWrapper,
   bash,
   subversion,
-  zenity,
 }:
 stdenv.mkDerivation {
   pname = "thcrap-proton";
@@ -37,7 +36,6 @@ stdenv.mkDerivation {
         lib.makeBinPath [
           bash
           subversion
-          zenity
         ]
       }
   '';
