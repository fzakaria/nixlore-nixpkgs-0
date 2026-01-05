From: "crertel" <chris@kedagital.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio: fix icons on Linux
Date: Mon, 05 Jan 2026 07:59:00 +0000
Message-ID: <477067.patch.5ad00e41b54c@nixpkgs.nixlore.dev>
In-Reply-To: <477067@nixpkgs.nixlore.dev>
References: <477067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477067/commits/5ad00e41b54c54123023eae539daecef162af33f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ac46ef950c3be8763f3562cc726cc3fff4df6f2f)
---
 pkgs/by-name/lm/lmstudio/linux.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lm/lmstudio/linux.nix b/pkgs/by-name/lm/lmstudio/linux.nix
index 5b6e09171819..054bb7b900c3 100644
--- a/pkgs/by-name/lm/lmstudio/linux.nix
+++ b/pkgs/by-name/lm/lmstudio/linux.nix
@@ -9,6 +9,7 @@
   stdenv,
   lib,
   passthru,
+  graphicsmagick,
 }:
 let
   src = fetchurl { inherit url hash; };
@@ -24,11 +25,21 @@ appimageTools.wrapType2 {
     passthru
     ;
 
+  nativeBuildInputs = [ graphicsmagick ];
+
   extraPkgs = pkgs: [ pkgs.ocl-icd ];
 
   extraInstallCommands = ''
     mkdir -p $out/share/applications
-    cp -r ${appimageContents}/usr/share/icons $out/share
+
+    # setup icons (see https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=lmstudio#n55 for how Arch solved this; approach adapted to here)
+    src_icon="${appimageContents}/usr/share/icons/hicolor/0x0/apps/lm-studio.png"
+    sizes=("16x16" "32x32" "48x48" "64x64" "128x128" "256x256")
+    for size in "''${sizes[@]}"; do
+      install -dm755 "$out/share/icons/hicolor/$size/apps"
+      gm convert "$src_icon" -resize "$size" "$out/share/icons/hicolor/$size/apps/lm-studio.png"
+    done
+
     install -m 444 -D ${appimageContents}/lm-studio.desktop -t $out/share/applications
 
     # Rename the main executable from lmstudio to lm-studio
