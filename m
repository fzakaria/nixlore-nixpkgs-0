From: "davidodenwald" <david.odenwald91@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotwell: Fix missing SVG icons
Date: Mon, 21 Sep 2026 01:23:23 +0000
Message-ID: <565390.patch.c15ba2553eb9@nixpkgs.nixlore.dev>
In-Reply-To: <565390@nixpkgs.nixlore.dev>
References: <565390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565390/commits/c15ba2553eb924b8260b4b26244f433eefbde94d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shotwell relies on gdk-pixbuf to render SVG icons, but was missing the
librsvg loader at runtime.
Adding librsvg to the extraLoaders fixes this issue.

(cherry picked from commit eb55aa40b7106ce0bbfdbb2daf2acfd5c372a4f7)
---
 pkgs/by-name/sh/shotwell/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sh/shotwell/package.nix b/pkgs/by-name/sh/shotwell/package.nix
index 491773b9b6f5..60c5e761cb40 100644
--- a/pkgs/by-name/sh/shotwell/package.nix
+++ b/pkgs/by-name/sh/shotwell/package.nix
@@ -93,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
       gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
         extraLoaders = [
           libheif.lib
+          librsvg
         ];
       }
     }"
