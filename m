From: "beeelias" <eliash@beecorp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] cadence-allegro-free: add .desktop file, remove incompatible structuredAttrs
Date: Fri, 22 May 2026 00:45:56 +0000
Message-ID: <522856.patch.de5604384680@nixpkgs.nixlore.dev>
In-Reply-To: <522856@nixpkgs.nixlore.dev>
References: <522856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522856/commits/de5604384680b6c756713f447da82616599e48bd
X-GitHub-Login: beeelias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cadence-allegro-free/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cadence-allegro-free/package.nix b/pkgs/by-name/ca/cadence-allegro-free/package.nix
index 13cfcf627eb9..728ca55ea747 100644
--- a/pkgs/by-name/ca/cadence-allegro-free/package.nix
+++ b/pkgs/by-name/ca/cadence-allegro-free/package.nix
@@ -2,6 +2,8 @@
   lib,
   symlinkJoin,
   writeShellScriptBin,
+  makeDesktopItem,
+  copyDesktopItems,
   wineWow64Packages,
   winetricks,
 }:
@@ -118,6 +120,15 @@ let
     ${wineEnv}
     ${wine}/bin/winecfg "$@"
   '';
+  desktopItem = makeDesktopItem {
+    name = "cadence-allegro-free";
+    desktopName = "Cadence Allegro Viewer";
+    comment = "Cadence Allegro X Free PCB Viewer (Wine)";
+    exec = "allegro-run";
+    icon = "applications-engineering";
+    categories = [ "Electronics" "Engineering" "Science" ];
+    terminal = false;
+  };
 in
 symlinkJoin {
   name = "cadence-allegro-free-${version}";
@@ -128,11 +139,9 @@ symlinkJoin {
     allegro-exec
     allegro-winetricks
     allegro-winecfg
+    desktopItem
   ];
 
-  strictDeps = true;
-  __structuredAttrs = true;
-
   meta = {
     description = "Wine wrapper scripts for Cadence Allegro X Free PCB Viewer";
     longDescription = ''
