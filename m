From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] arc-theme: use lib.meson* helpers
Date: Sat, 15 Aug 2026 19:32:09 +0000
Message-ID: <553074.patch.3e9e0839ea90@nixpkgs.nixlore.dev>
In-Reply-To: <553074@nixpkgs.nixlore.dev>
References: <553074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553074/commits/3e9e0839ea9068a93da6a20b4aed3c44f7b0b444
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arc-theme/package.nix | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ar/arc-theme/package.nix b/pkgs/by-name/ar/arc-theme/package.nix
index dcbb3a989795..0379d795d316 100644
--- a/pkgs/by-name/ar/arc-theme/package.nix
+++ b/pkgs/by-name/ar/arc-theme/package.nix
@@ -47,13 +47,25 @@ stdenv.mkDerivation {
   env.FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
 
   mesonFlags = [
-    # Exclude gtk2 since it's no longer supported
-    "-Dthemes=cinnamon,gnome-shell,gtk3,gtk4,metacity,plank,unity,xfwm"
-    # "-Dvariants=light,darker,dark,lighter"
-    "-Dcinnamon_version=${cinnamon.version}"
-    "-Dgnome_shell_version=${gnome-shell.version}"
+    (lib.mesonOption "themes" (
+      lib.concatStringsSep "," [
+        "cinnamon"
+        "gnome-shell"
+        # "gtk2" (no longer supported)
+        "gtk3"
+        "gtk4"
+        "metacity"
+        "plank"
+        "unity"
+        "xfwm"
+      ]
+    ))
+
+    (lib.mesonOption "cinnamon_version" cinnamon.version)
+    (lib.mesonOption "gnome_shell_version" gnome-shell.version)
+
     # You will need to patch gdm to make use of this.
-    "-Dgnome_shell_gresource=true"
+    (lib.mesonBool "gnome_shell_gresource" true)
   ];
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
