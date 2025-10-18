From: "BachErik" <bacherik.info@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-toolbox: fix desktop entry, so other programs can open jetbrains-toolbox
Date: Sat, 18 Oct 2025 16:45:48 +0000
Message-ID: <453271.patch.61eed7478f71@nixpkgs.nixlore.dev>
In-Reply-To: <453271@nixpkgs.nixlore.dev>
References: <453271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453271/commits/61eed7478f718b261592699d32f7141962ccad2d
X-GitHub-Login: BachErik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetbrains-toolbox/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index e883a994d56c..0cbc19464373 100644
--- a/pkgs/by-name/je/jetbrains-toolbox/package.nix
+++ b/pkgs/by-name/je/jetbrains-toolbox/package.nix
@@ -6,6 +6,7 @@
   fetchurl,
   appimageTools,
   undmg,
+  makeDesktopItem,
 }:
 
 let
@@ -14,6 +15,16 @@ let
 
   updateScript = ./update.sh;
 
+  desktopItem = makeDesktopItem {
+    name = pname;
+    desktopName = "JetBrains Toolbox";
+    exec = "${pname} %U";
+    icon = pname;
+    categories = [ "Development" ];
+    mimeTypes = [ "x-scheme-handler/jetbrains" ];
+    terminal = false;
+  };
+
   meta = {
     description = "JetBrains Toolbox";
     homepage = "https://www.jetbrains.com/toolbox-app";
@@ -93,8 +104,8 @@ selectKernel {
       runScript = "${src}/bin/jetbrains-toolbox --update-failed";
 
       extraInstallCommands = ''
-        install -Dm0644 ${src}/bin/jetbrains-toolbox.desktop -t $out/share/applications
-        install -Dm0644 ${src}/bin/toolbox-tray-color.png $out/share/pixmaps/jetbrains-toolbox.png
+        install -Dm0644 ${desktopItem}/share/applications/${pname}.desktop -t $out/share/applications
+        install -Dm0644 ${src}/bin/toolbox-tray-color.png $out/share/pixmaps/${pname}.png
       '';
     };
 
