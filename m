From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] space-station-14-launcher: use upstream desktop item
Date: Mon, 05 Oct 2026 09:49:01 +0000
Message-ID: <570451.patch.18a3e0d5c765@nixpkgs.nixlore.dev>
In-Reply-To: <570451@nixpkgs.nixlore.dev>
References: <570451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570451/commits/18a3e0d5c765989fd2675726bb1f8eb9e24964e4
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sp/space-station-14-launcher/package.nix        | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
index 5f835da1aa7b..2d24a7b50261 100644
--- a/pkgs/by-name/sp/space-station-14-launcher/package.nix
+++ b/pkgs/by-name/sp/space-station-14-launcher/package.nix
@@ -8,7 +8,6 @@
   fetchFromGitHub,
   iconConvTools,
   copyDesktopItems,
-  makeDesktopItem,
   libx11,
   libice,
   libsm,
@@ -118,17 +117,7 @@ buildDotnetModule {
     copyDesktopItems
   ];
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "SS14.Launcher";
-      exec = "SS14.Launcher";
-      icon = "SS14";
-      desktopName = "Space Station 14 Launcher";
-      comment = "A multiplayer disaster simulator";
-      categories = [ "Game" ];
-      startupWMClass = "SS14.Launcher";
-    })
-  ];
+  desktopItems = [ "PublishFiles/SS14.desktop" ];
 
   postInstall = ''
     mkdir -p $out/lib/SS14.Launcher/loader
