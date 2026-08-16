From: "davidodenwald" <david.odenwald91@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotwell: Fix missing SVG icons
Date: Sun, 16 Aug 2026 21:51:24 +0000
Message-ID: <553455.patch.eb55aa40b710@nixpkgs.nixlore.dev>
In-Reply-To: <553455@nixpkgs.nixlore.dev>
References: <553455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553455/commits/eb55aa40b7106ce0bbfdbb2daf2acfd5c372a4f7
X-GitHub-Login: davidodenwald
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
