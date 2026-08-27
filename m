From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.installed-tests.gjs: fix build
Date: Thu, 27 Aug 2026 22:48:18 +0000
Message-ID: <557190.patch.107da3649cd0@nixpkgs.nixlore.dev>
In-Reply-To: <557190@nixpkgs.nixlore.dev>
References: <557190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557190/commits/107da3649cd032de86c3d720d7e7680e960fde4a
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests require cairo and xlib typelibs.

Hydra: https://hydra.nixos.org/build/343716867
---
 pkgs/by-name/gj/gjs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gj/gjs/package.nix b/pkgs/by-name/gj/gjs/package.nix
index 08cfe8bd2db4..8f6e794042aa 100644
--- a/pkgs/by-name/gj/gjs/package.nix
+++ b/pkgs/by-name/gj/gjs/package.nix
@@ -37,6 +37,7 @@ let
     gdk-pixbuf
     harfbuzz
     glib.out
+    gobject-introspection
   ];
 in
 stdenv.mkDerivation (finalAttrs: {
