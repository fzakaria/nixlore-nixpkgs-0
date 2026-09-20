From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinta: fix support for webp images
Date: Sun, 20 Sep 2026 21:43:29 +0000
Message-ID: <565353.patch.e4ed37d9059f@nixpkgs.nixlore.dev>
In-Reply-To: <565353@nixpkgs.nixlore.dev>
References: <565353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565353/commits/e4ed37d9059fe0c3a503d38e4a9d2c613d36a9d4
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinta/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/pi/pinta/package.nix b/pkgs/by-name/pi/pinta/package.nix
index 220c12f0c8e3..a81372e9c1d3 100644
--- a/pkgs/by-name/pi/pinta/package.nix
+++ b/pkgs/by-name/pi/pinta/package.nix
@@ -11,6 +11,8 @@
   pango,
   intltool,
   wrapGAppsHook4,
+  webp-pixbuf-loader,
+  gnome,
   nix-update-script,
 
   # Darwin transitive deps
@@ -84,6 +86,17 @@ buildDotnetModule rec {
     intltool-merge -d po/ xdg/com.github.PintaProject.Pinta.desktop.in xdg/com.github.PintaProject.Pinta.desktop
   '';
 
+  postInstall = ''
+    # In postInstall to run before gappsWrapperArgsHook.
+    export GDK_PIXBUF_MODULE_FILE="${
+      gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
+        extraLoaders = [
+          webp-pixbuf-loader
+        ];
+      }
+    }"
+  '';
+
   postFixup = ''
     # Two-step rename needed on macOS: 'Pinta' is the same as 'pinta' on case-insensitive filesystems.
     mv "$out/bin/Pinta" "$out/bin/pinta_tmp"
