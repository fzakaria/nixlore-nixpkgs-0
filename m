From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] lxpanel: remove gtk 2 support
Date: Thu, 23 Jul 2026 02:13:00 +0000
Message-ID: <544746.patch.786a782451f0@nixpkgs.nixlore.dev>
In-Reply-To: <544746@nixpkgs.nixlore.dev>
References: <544746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544746/commits/786a782451f0edbd1e1565920cfe161183830833
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk 2 is unmaintained upstream and is being removed from Nixpkgs where
possible. gtk 3 is already the default, so there's little reason to keep
the support around.
---
 pkgs/by-name/lx/lxpanel/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/lx/lxpanel/package.nix b/pkgs/by-name/lx/lxpanel/package.nix
index d23c0eed34a5..7952ee45f5d6 100644
--- a/pkgs/by-name/lx/lxpanel/package.nix
+++ b/pkgs/by-name/lx/lxpanel/package.nix
@@ -8,14 +8,11 @@
   m4,
   intltool,
   libxmlxx,
-  keybinder,
   keybinder3,
-  gtk2-x11,
   gtk3,
   libx11,
   libfm,
   libwnck,
-  libwnck2,
   libxmu,
   libxpm,
   cairo,
@@ -27,7 +24,6 @@
   curl,
   supportAlsa ? false,
   alsa-lib,
-  withGtk3 ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -53,11 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    (if withGtk3 then keybinder3 else keybinder)
-    (if withGtk3 then gtk3 else gtk2-x11)
+    (libfm.override { withGtk3 = true; })
+    keybinder3
+    gtk3
     libx11
-    (libfm.override { inherit withGtk3; })
-    (if withGtk3 then libwnck else libwnck2)
+    libwnck
     libxmu
     libxpm
     cairo
@@ -71,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional supportAlsa alsa-lib;
 
-  configureFlags = lib.optional withGtk3 "--enable-gtk3";
+  configureFlags = [ "--enable-gtk3" ];
 
   meta = {
     description = "Lightweight X11 desktop panel for LXDE";
