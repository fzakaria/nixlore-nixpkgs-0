From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnome-color-manager: use wrapGAppsHook3
Date: Tue, 03 Nov 2026 22:57:34 +0000
Message-ID: <582871.patch.31270c83aa7a@nixpkgs.nixlore.dev>
In-Reply-To: <582871@nixpkgs.nixlore.dev>
References: <582871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582871/commits/31270c83aa7ab74b2545f753d2472ba100bdc996
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise opening the file picker to pick a new color profile (+ button)
may fail with:

Settings schema 'org.gtk.Settings.FileChooser' is not installed
---
 pkgs/by-name/gn/gnome-color-manager/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-color-manager/package.nix b/pkgs/by-name/gn/gnome-color-manager/package.nix
index dba4765edd71..f19e36c3aa64 100644
--- a/pkgs/by-name/gn/gnome-color-manager/package.nix
+++ b/pkgs/by-name/gn/gnome-color-manager/package.nix
@@ -8,6 +8,7 @@
   gettext,
   itstool,
   desktop-file-utils,
+  wrapGAppsHook3,
   gnome,
   glib,
   gtk3,
@@ -32,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     itstool
     desktop-file-utils
+    wrapGAppsHook3
   ];
 
   buildInputs = [
