From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] gimp: drop the GTK2 Adwaita engine from the wrapper
Date: Wed, 30 Sep 2026 03:20:33 +0000
Message-ID: <568480.patch.26f0e82e8d91@nixpkgs.nixlore.dev>
In-Reply-To: <568480@nixpkgs.nixlore.dev>
References: <568480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568480/commits/26f0e82e8d9107567d465a4e9291fdb2dedcec97
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/applications/graphics/gimp/wrapper.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/applications/graphics/gimp/wrapper.nix b/pkgs/applications/graphics/gimp/wrapper.nix
index 2be8c70e9973..7291f3dc6381 100644
--- a/pkgs/applications/graphics/gimp/wrapper.nix
+++ b/pkgs/applications/graphics/gimp/wrapper.nix
@@ -3,7 +3,6 @@
   symlinkJoin,
   makeWrapper,
   gimpPlugins,
-  gnome-themes-extra,
   plugins ? null,
 }:
 
@@ -13,11 +12,7 @@ let
     lib.attrValues gimpPlugins
   );
   selectedPlugins = lib.filter (pkg: pkg != gimp) (if plugins == null then allPlugins else plugins);
-  extraArgs =
-    map (x: x.wrapArgs or "") selectedPlugins
-    ++ lib.optionals (gimp.apiVersion == "2.0") [
-      ''--prefix GTK_PATH : "${gnome-themes-extra}/lib/gtk-2.0"''
-    ];
+  extraArgs = map (x: x.wrapArgs or "") selectedPlugins;
   majorVersion = lib.versions.major gimp.version;
 
 in
