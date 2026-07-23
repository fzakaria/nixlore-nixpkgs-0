From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] pcmanfm: remove gtk 2 support
Date: Thu, 23 Jul 2026 02:12:58 +0000
Message-ID: <544746.patch.a2ba8dd70df0@nixpkgs.nixlore.dev>
In-Reply-To: <544746@nixpkgs.nixlore.dev>
References: <544746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544746/commits/a2ba8dd70df0f7b9405f91011bc7fa08f98ab7d0
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk 2 is unmaintained upstream and is being removed from Nixpkgs where
possible. gtk 3 is already the default, so there's little reason to keep
the support around.
---
 pkgs/by-name/pc/pcmanfm/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pc/pcmanfm/package.nix b/pkgs/by-name/pc/pcmanfm/package.nix
index ed916d3ffb9b..6eaa493ed6ba 100644
--- a/pkgs/by-name/pc/pcmanfm/package.nix
+++ b/pkgs/by-name/pc/pcmanfm/package.nix
@@ -11,17 +11,13 @@
   pkg-config,
   wrapGAppsHook3,
   adwaita-icon-theme,
-  withGtk3 ? true,
-  gtk2,
   gtk3,
   gettext,
   nix-update-script,
 }:
 
 let
-  libfm' = libfm.override { inherit withGtk3; };
-  gtk = if withGtk3 then gtk3 else gtk2;
-  inherit (lib) optional;
+  libfm' = libfm.override { withGtk3 = true; };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pcmanfm";
@@ -43,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    gtk
+    gtk3
     libfm'
     libx11
     pango
@@ -52,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.ACLOCAL = "aclocal -I ${gettext}/share/gettext/m4";
 
-  configureFlags = optional withGtk3 "--with-gtk=3";
+  configureFlags = [ "--with-gtk=3" ];
 
   passthru.updateScript = nix-update-script { };
 
