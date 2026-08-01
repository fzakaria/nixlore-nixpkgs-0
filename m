From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coin3d: unvendor expat
Date: Sat, 01 Aug 2026 11:14:24 +0000
Message-ID: <548045.patch.e1060cde30ae@nixpkgs.nixlore.dev>
In-Reply-To: <548045@nixpkgs.nixlore.dev>
References: <548045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548045/commits/e1060cde30ae73d0ce2f3aedcd1c2e6ace6486a6
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #544607

Using the ancient vendored `expat` 2.2.10 from 2020-10-03 is a security
nightmare. It also recently started exploding due to symbol collisions
with the significantly newer expat used in python3, crashing FreeCAD.

Co-authored-by: Patrick Lawrence <patrick.lawrence@gmail.com>
---
 pkgs/by-name/co/coin3d/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/coin3d/package.nix b/pkgs/by-name/co/coin3d/package.nix
index c5faea3690d1..e6631df9b49d 100644
--- a/pkgs/by-name/co/coin3d/package.nix
+++ b/pkgs/by-name/co/coin3d/package.nix
@@ -7,6 +7,7 @@
   libGL,
   libGLU,
   libx11,
+  expat,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,9 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     libGL
     libGLU
+    expat
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux libx11;
 
+  cmakeFlags = [
+    (lib.cmakeBool "USE_EXTERNAL_EXPAT" true)
+  ];
+
   meta = {
     homepage = "https://github.com/coin3d/coin";
     description = "High-level, retained-mode toolkit for effective 3D graphics development";
