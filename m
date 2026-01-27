From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vanilla-dmz: add missing cursor symlinks
Date: Tue, 27 Jan 2026 06:24:00 +0000
Message-ID: <484289.patch.cad0b88e522e@nixpkgs.nixlore.dev>
In-Reply-To: <484289@nixpkgs.nixlore.dev>
References: <484289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484289/commits/cad0b88e522e47563f87bac02bbf496bd6ab325a
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds symlinks for resize cursors and the default pointer,
which improves compatibility with GTK applications like Firefox and
Thunderbird.

Fixes #452489
---
 pkgs/by-name/va/vanilla-dmz/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/va/vanilla-dmz/package.nix b/pkgs/by-name/va/vanilla-dmz/package.nix
index e7097a329208..301c153955b5 100644
--- a/pkgs/by-name/va/vanilla-dmz/package.nix
+++ b/pkgs/by-name/va/vanilla-dmz/package.nix
@@ -43,6 +43,19 @@ stdenvNoCC.mkDerivation rec {
     for theme in DMZ-{White,Black}; do
       mkdir -p $out/share/icons/$theme/cursors
       cp -a $theme/xcursors/* $out/share/icons/$theme/cursors/
+
+      pushd $out/share/icons/$theme/cursors
+      ln -s bottom_left_corner sw-resize
+      ln -s bottom_right_corner se-resize
+      ln -s bottom_side s-resize
+      ln -s left_ptr default
+      ln -s left_side w-resize
+      ln -s right_side e-resize
+      ln -s top_left_corner nw-resize
+      ln -s top_right_corner ne-resize
+      ln -s top_side n-resize
+      popd
+
       install -m644 $theme/index.theme $out/share/icons/$theme/index.theme
     done
 
