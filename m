From: "Elias Khanzada" <enzuru@thundermail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-commander: 1.18.6 -> 2.0.3
Date: Sat, 22 Aug 2026 21:03:00 +0000
Message-ID: <555508.patch.5f046352edc5@nixpkgs.nixlore.dev>
In-Reply-To: <555508@nixpkgs.nixlore.dev>
References: <555508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555508/commits/5f046352edc5f8e815ec67d9eec88be9a69c8e03
X-GitHub-Login: enzuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/gn/gnome-commander/package.nix | 63 +++++++++++++++------
 1 file changed, 46 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-commander/package.nix b/pkgs/by-name/gn/gnome-commander/package.nix
index 26914a1c6a96..f7db6efc4677 100644
--- a/pkgs/by-name/gn/gnome-commander/package.nix
+++ b/pkgs/by-name/gn/gnome-commander/package.nix
@@ -2,69 +2,98 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  rustPlatform,
   meson,
   ninja,
   pkg-config,
-  flex,
+  cargo,
+  rustc,
+  glib,
+  gettext,
   itstool,
-  wrapGAppsHook3,
+  gobject-introspection,
+  wrapGAppsHook4,
   desktop-file-utils,
+  gtk4,
+  vte-gtk4,
+  gdk-pixbuf,
   exiv2,
   libgsf,
   taglib,
   poppler,
-  samba,
-  gtest,
+  xdg-terminal-exec,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-commander";
-  version = "1.18.6";
+  version = "2.0.3";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "gnome-commander";
     tag = finalAttrs.version;
-    hash = "sha256-nn4vKmMR6JS/HEHS8VOX7bM7z0WJlHM2+V7s+UvWQrA=";
+    hash = "sha256-oul7NQ5LJkzCorkIIsmzriJlVU3pffOIKsQ3iEn3+90=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-lLyDzGn3+C7qAuq41Ncx+B4+mOzy+r99ZN5taVcgUR0=";
   };
 
-  # hard-coded schema paths
   postPatch = ''
-    substituteInPlace src/gnome-cmd-data.cc plugins/fileroller/file-roller-plugin.cc \
+    # hard-coded schema path
+    substituteInPlace plugins/fileroller/file-roller-plugin.cc \
       --replace-fail \
         '/share/glib-2.0/schemas' \
         '/share/gsettings-schemas/${finalAttrs.finalPackage.name}/glib-2.0/schemas'
   '';
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
-    flex
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    glib
+    gettext
     itstool
-    wrapGAppsHook3
+    gobject-introspection
+    wrapGAppsHook4
     desktop-file-utils
   ];
 
   buildInputs = [
+    glib
+    gtk4
+    vte-gtk4
+    gdk-pixbuf
     exiv2
     libgsf
     taglib
     poppler
-    samba
   ];
 
-  mesonFlags = [ (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck) ];
-
-  checkInputs = [ gtest ];
+  # The `terminal-cmd`/`terminal-exec-cmd` defaults invoke xdg-terminal-exec by
+  # name. Put it on PATH rather than substituting a store path into the gschema:
+  # the options dialog writes every command back to dconf verbatim, which would
+  # pin a store path that goes stale on the next garbage collection.
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : ${lib.makeBinPath [ xdg-terminal-exec ]}
+    )
+  '';
 
-  doCheck = false; # gtest requires C/C++17 but the project is written in C/C++11
+  # These tests need a display to run
+  doCheck = false;
 
   meta = {
     description = "Fast and powerful twin-panel file manager for the Linux desktop";
-    homepage = "https://gcmd.github.io";
-    license = lib.licenses.gpl2Plus;
+    homepage = "https://gnome.pages.gitlab.gnome.org/gnome-commander/";
+    license = lib.licenses.gpl3Plus;
     mainProgram = "gnome-commander";
     maintainers = with lib.maintainers; [ aleksana ];
     platforms = lib.platforms.linux;
