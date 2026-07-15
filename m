From: "Anton Tayanovskyy" <anton.tayanovskyy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecl: use fixDarwinDylibNames
Date: Wed, 15 Jul 2026 04:01:19 +0000
Message-ID: <542059.patch.cd506216058d@nixpkgs.nixlore.dev>
In-Reply-To: <542059@nixpkgs.nixlore.dev>
References: <542059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542059/commits/cd506216058d07cf2bb361daac54f2dbc4a2b6f9
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change makes sure dynamic libraries such as result/lib/libecl.dylib have no runtime-resolved paths
left, e.g. otool -L result/lib/libecl.dylib results have no "@rpath" entries.
---
 pkgs/development/compilers/ecl/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/ecl/default.nix b/pkgs/development/compilers/ecl/default.nix
index 14cc4f5b2466..c1b63fceeab6 100644
--- a/pkgs/development/compilers/ecl/default.nix
+++ b/pkgs/development/compilers/ecl/default.nix
@@ -18,6 +18,7 @@
   useBoehmgc ? false,
   boehmgc,
   sbcl,
+  fixDarwinDylibNames,
 }:
 
 let
@@ -38,7 +39,11 @@ stdenv.mkDerivation rec {
     automake
     texinfo
     makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    fixDarwinDylibNames
   ];
+
   propagatedBuildInputs = [
     libffi
     gmp
