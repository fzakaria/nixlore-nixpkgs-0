From: "Archit Gupta" <archit@accelbread.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nautilus: Add glycin-loaders to wrapper XDG_DATA_DIRS
Date: Mon, 24 Aug 2026 04:10:21 +0000
Message-ID: <555938.patch.1d94e81d6419@nixpkgs.nixlore.dev>
In-Reply-To: <555938@nixpkgs.nixlore.dev>
References: <555938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555938/commits/1d94e81d6419787e7451a4b9a5532b058667c380
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Gnome 50, nautilus uses glycin to load custom dir icons instead of
gdk-pixbuf. Without having glycin on XDG_DATA_DIRS, custom icons show as
blank file icons instead of the configured icon.
---
 pkgs/by-name/na/nautilus/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
index d210135a1d87..68101b9c2b3e 100644
--- a/pkgs/by-name/na/nautilus/package.nix
+++ b/pkgs/by-name/na/nautilus/package.nix
@@ -40,6 +40,7 @@
   gsettings-desktop-schemas,
   gnome-user-share,
   gobject-introspection,
+  glycin-loaders,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -100,6 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     gnome-autoar
     libglycin
     libglycin-gtk4
+    glycin-loaders
   ];
 
   propagatedBuildInputs = [
