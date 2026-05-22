From: "beeelias" <eliash@beecorp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] cadence-allegro-free: fix nixpkgs-vet (strictDeps, __structuredAttrs) and refresh prefix DLLs on reinstall
Date: Fri, 22 May 2026 00:45:59 +0000
Message-ID: <522856.patch.7a91b461b67d@nixpkgs.nixlore.dev>
In-Reply-To: <522856@nixpkgs.nixlore.dev>
References: <522856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522856/commits/7a91b461b67d1630c306e3b87bdc677b581f7270
X-GitHub-Login: beeelias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cadence-allegro-free/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cadence-allegro-free/package.nix b/pkgs/by-name/ca/cadence-allegro-free/package.nix
index 2c6dde501f03..908c28b49ce4 100644
--- a/pkgs/by-name/ca/cadence-allegro-free/package.nix
+++ b/pkgs/by-name/ca/cadence-allegro-free/package.nix
@@ -3,7 +3,6 @@
   symlinkJoin,
   writeShellScriptBin,
   makeDesktopItem,
-  copyDesktopItems,
   wineWow64Packages,
   winetricks,
 }:
@@ -46,6 +45,12 @@ let
       ${wine}/bin/wineboot --init
       ${winetricks}/bin/winetricks -q corefonts vcrun2019 dotnet48
       echo "==> Wine prefix ready."
+    else
+      # Refresh prefix DLLs from the current wine. Old prefixes can be
+      # missing files like cryptbase.dll after a wine upgrade, which makes
+      # advapi32's SystemFunction036 forward fail at startup.
+      echo "==> Refreshing Wine prefix DLLs..."
+      ${wine}/bin/wineboot --update
     fi
 
     echo "==> Running installer: $installer"
@@ -147,6 +152,9 @@ symlinkJoin {
     desktopItem
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "Wine wrapper scripts for Cadence Allegro X Free PCB Viewer";
     longDescription = ''
