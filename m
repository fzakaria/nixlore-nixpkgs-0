From: "davidodenwald" <david.odenwald91@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] shotwell: Fix missing SVG icons
Date: Wed, 02 Sep 2026 23:15:02 +0000
Message-ID: <559318.patch.32ba95a597f3@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/32ba95a597f3b09d44bb94dedbc1a5387bb66254
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shotwell relies on gdk-pixbuf to render SVG icons, but was missing the
librsvg loader at runtime.
Adding librsvg to the extraLoaders fixes this issue.
---
 pkgs/by-name/sh/shotwell/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sh/shotwell/package.nix b/pkgs/by-name/sh/shotwell/package.nix
index b202ed843ccf..c81377d2fba2 100644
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
