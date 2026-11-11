From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x11basic: fix build with gcc13
Date: Wed, 11 Nov 2026 18:32:01 +0000
Message-ID: <586844.patch.f4712c47ad56@nixpkgs.nixlore.dev>
In-Reply-To: <586844@nixpkgs.nixlore.dev>
References: <586844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586844/commits/f4712c47ad56ad5d1a48f0908c5c857d7bb29e69
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/352558298
---
 pkgs/by-name/x1/x11basic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/x1/x11basic/package.nix b/pkgs/by-name/x1/x11basic/package.nix
index 1e2d2956389e..7631fdf96a8d 100644
--- a/pkgs/by-name/x1/x11basic/package.nix
+++ b/pkgs/by-name/x1/x11basic/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  gcc13Stdenv,
   fetchFromCodeberg,
   autoreconfHook,
   fig2dev,
@@ -10,7 +10,7 @@
   SDL2,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+gcc13Stdenv.mkDerivation (finalAttrs: {
   pname = "x11basic";
   version = "1.28-65";
 
