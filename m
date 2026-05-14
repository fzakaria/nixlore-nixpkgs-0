From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] material-maker: package metadata and icon files
Date: Thu, 14 May 2026 17:04:23 +0000
Message-ID: <520150.patch.4e24e520f2df@nixpkgs.nixlore.dev>
In-Reply-To: <520150@nixpkgs.nixlore.dev>
References: <520150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520150/commits/4e24e520f2df8c6c6d8b658a7870fcd8c3311c8c
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/material-maker/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index 9341464b084c..2fe3edc95452 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -73,6 +73,15 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -vp $out/bin
     ln -vs $out/share/material-maker/material-maker $out/bin/material-maker
 
+    mkdir -vp $out/share/applications
+    cp -v material_maker/misc/linux/io.github.RodZill4.Material-Maker.desktop $out/share/applications
+
+    mkdir -vp $out/share/metainfo
+    cp -v material_maker/misc/linux/io.github.RodZill4.Material-Maker.appdata.xml $out/share/metainfo
+
+    mkdir -vp $out/share/icons/hicolor/256x256/apps
+    cp -v icon.png $out/share/icons/hicolor/256x256/apps/material-maker.png
+
     runHook postInstall
   '';
 
