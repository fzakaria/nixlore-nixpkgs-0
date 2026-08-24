From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openscreen: fix darwin build
Date: Mon, 24 Aug 2026 22:38:00 +0000
Message-ID: <556241.patch.8048604705cf@nixpkgs.nixlore.dev>
In-Reply-To: <556241@nixpkgs.nixlore.dev>
References: <556241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556241/commits/8048604705cf426186aac77579d8a9129c730b2f
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscreen/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
index 8ba55b156daa..186b15a3048b 100644
--- a/pkgs/by-name/op/openscreen/package.nix
+++ b/pkgs/by-name/op/openscreen/package.nix
@@ -7,13 +7,16 @@
   makeWrapper,
   makeDesktopItem,
   xcbuild,
-  electron_41,
+  electron_42,
   nodejs_22,
   nix-update-script,
   fetchgit,
+  vips,
+  glib,
+  pkg-config,
 }:
 let
-  electron = electron_41;
+  electron = electron_42;
   nodejs = nodejs_22;
 
   # download model
@@ -45,10 +48,17 @@ buildNpmPackage (finalAttrs: {
     makeWrapper
     copyDesktopItems
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
+    pkg-config
     xcbuild
   ];
 
+  # Fix darwin build
+  buildInputs = lib.optionals (stdenv.hostPlatform.isDarwin) [
+    vips
+    glib
+  ];
+
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
   configurePhase = ''
