From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boohu: 0.14.0 -> 0.14.1
Date: Tue, 20 Oct 2026 18:42:01 +0000
Message-ID: <576502.patch.c95edcdf5f67@nixpkgs.nixlore.dev>
In-Reply-To: <576502@nixpkgs.nixlore.dev>
References: <576502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576502/commits/c95edcdf5f67679ff0be1792e9735239020dea97
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved from tuxfamily to Codeberg and no longer publishes
release tarballs, so fetch the tagged source from Codeberg instead.
0.14.1 only updates the README for the move.

Changelog: https://codeberg.org/anaseto/boohu/compare/v0.14.0...v0.14.1

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/bo/boohu/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bo/boohu/package.nix b/pkgs/by-name/bo/boohu/package.nix
index 2d0c98ce05b4..501e1c465efc 100644
--- a/pkgs/by-name/bo/boohu/package.nix
+++ b/pkgs/by-name/bo/boohu/package.nix
@@ -1,16 +1,18 @@
 {
   lib,
-  fetchurl,
+  fetchFromCodeberg,
   buildGoModule,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "boohu";
-  version = "0.14.0";
+  version = "0.14.1";
 
-  src = fetchurl {
-    url = "https://download.tuxfamily.org/boohu/downloads/boohu-${finalAttrs.version}.tar.gz";
-    hash = "sha256-IB59C5/uuHP6LtKLypjpgHOo0MR9bFdCbudaRa+h7lI=";
+  src = fetchFromCodeberg {
+    owner = "anaseto";
+    repo = "boohu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Yt5B5VjZJO64pmuYR8jSIMdCMK01gwNhFKltIR1ZCHY=";
   };
 
   vendorHash = "sha256-AVK4zE/Hs9SN8Qj2WYj/am2B0R74QKYoMNf3sRRjnU4=";
@@ -29,7 +31,7 @@ buildGoModule (finalAttrs: {
       aiming for very short games, almost no character building, and a
       simplified inventory.
     '';
-    homepage = "https://download.tuxfamily.org/boohu/index.html";
+    homepage = "https://codeberg.org/anaseto/boohu";
     license = lib.licenses.isc;
     platforms = lib.platforms.unix;
     maintainers = [ ];
