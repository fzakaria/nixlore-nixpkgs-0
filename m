From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnome-color-manager: use wrapGAppsHook3
Date: Wed, 04 Nov 2026 11:04:16 +0000
Message-ID: <583145.patch.38452c85339a@nixpkgs.nixlore.dev>
In-Reply-To: <583145@nixpkgs.nixlore.dev>
References: <583145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583145/commits/38452c85339a9176b1914dd93c727856f12ac857
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise opening the file picker to pick a new color profile (+ button)
may fail with:

Settings schema 'org.gtk.Settings.FileChooser' is not installed

(cherry picked from commit 31270c83aa7ab74b2545f753d2472ba100bdc996)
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
