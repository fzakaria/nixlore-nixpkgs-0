From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] treewide: rename all references to xorg.fontalias to font-alias
Date: Sat, 10 Jan 2026 21:52:06 +0000
Message-ID: <478832.patch.23677a8f1092@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/23677a8f1092ef8b4e61f46a1446d89f1bc27a17
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 nixos/modules/config/fonts/fontdir.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/fonts/fontdir.nix b/nixos/modules/config/fonts/fontdir.nix
index e0a575fe014d..1a4fbfa6808d 100644
--- a/nixos/modules/config/fonts/fontdir.nix
+++ b/nixos/modules/config/fonts/fontdir.nix
@@ -12,7 +12,7 @@ let
     {
       runCommand,
       gzip,
-      xorg,
+      font-alias,
       mkfontscale,
     }:
     runCommand "X11-fonts"
@@ -35,7 +35,7 @@ let
         ''}
         mkfontscale
         mkfontdir
-        cat $(find ${pkgs.xorg.fontalias}/ -name fonts.alias) >fonts.alias
+        cat $(find ${pkgs.font-alias}/ -name fonts.alias) >fonts.alias
       ''
   ) { };
 
