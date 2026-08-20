From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-scq30: fix missing icons
Date: Thu, 20 Aug 2026 12:08:11 +0000
Message-ID: <554676.patch.cd15b07f7b52@nixpkgs.nixlore.dev>
In-Reply-To: <554676@nixpkgs.nixlore.dev>
References: <554676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554676/commits/cd15b07f7b52d02032994193a08b6e23fdb2f469
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add cosmic-icons to open-scq30 runtime to fix missing icons and removed unused libs
---
 pkgs/by-name/op/open-scq30/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/open-scq30/package.nix b/pkgs/by-name/op/open-scq30/package.nix
index a3d3da87bfd5..e97fdbecbe8e 100644
--- a/pkgs/by-name/op/open-scq30/package.nix
+++ b/pkgs/by-name/op/open-scq30/package.nix
@@ -9,8 +9,7 @@
   dbus,
   gdk-pixbuf,
   glib,
-  gtk4,
-  libadwaita,
+  cosmic-icons,
   pango,
   just,
   sqlite,
@@ -48,8 +47,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     dbus
     gdk-pixbuf
     glib
-    gtk4
-    libadwaita
     pango
     sqlite
     libxkbcommon
@@ -67,8 +64,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-/dj2LBNcYcewt3Rhz82lZuoyCzaa/QC49CxfKoGfF6w=";
 
-  env.INSTALL_PREFIX = placeholder "out";
-
   # Requires headphones
   doCheck = false;
 
@@ -85,6 +80,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     just install ${placeholder "out"}
   '';
 
+  # fix missing icons
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${cosmic-icons}/share")
+  '';
+
   passthru.updateScript = nix-update-script { };
   meta = {
     description = "Cross platform application for controlling settings of Soundcore headphones";
