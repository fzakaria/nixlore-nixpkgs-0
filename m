From: "Jiatao Liang" <jtliang24@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] artix-games-launcher: fix .desktop file to align with pname
Date: Fri, 07 Nov 2025 16:40:15 +0000
Message-ID: <459507.patch.3482b8410da6@nixpkgs.nixlore.dev>
In-Reply-To: <459507@nixpkgs.nixlore.dev>
References: <459507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459507/commits/3482b8410da6e9775b402c7b97a1707a5779da26
X-GitHub-Login: jtliang24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.desktop file now uses pname properly
---
 pkgs/by-name/ar/artix-games-launcher/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ar/artix-games-launcher/package.nix b/pkgs/by-name/ar/artix-games-launcher/package.nix
index 35fc2f7218a4..9ee50a47a602 100644
--- a/pkgs/by-name/ar/artix-games-launcher/package.nix
+++ b/pkgs/by-name/ar/artix-games-launcher/package.nix
@@ -22,6 +22,7 @@ appimageTools.wrapType2 {
     mkdir -p $out/share/applications
     install -m 444 -D ${appimageContents}/ArtixGamesLauncher.desktop $out/share/applications/ArtixGamesLauncher.desktop
     install -m 444 -D ${appimageContents}/ArtixLogo.png $out/share/icons/ArtixLogo.png
+    substituteInPlace $out/share/applications/ArtixGamesLauncher.desktop --replace-fail 'Exec=ArtixGameLauncher %u' 'Exec=artix-games-launcher %u'
   '';
 
   meta = {
