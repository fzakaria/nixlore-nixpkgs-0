From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] ocamlPackages.lablgtk: remove gtksourceview and libgnomecanvas
Date: Thu, 23 Jul 2026 14:52:35 +0000
Message-ID: <544888.patch.9a61172a09d5@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888/commits/9a61172a09d5eb87ab5be9ebd36f2f52bdb57f22
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

both of this libraries are part of the long-deprecated GNOME 2 desktop
and being removed from Nixpkgs. since they are optional dependencies for
lablgtk, we remove them from here as well.
---
 pkgs/development/ocaml-modules/lablgtk/default.nix | 9 +--------
 pkgs/top-level/ocaml-packages.nix                  | 4 +---
 2 files changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lablgtk/default.nix b/pkgs/development/ocaml-modules/lablgtk/default.nix
index ff29dfed7268..104aa7d98e53 100644
--- a/pkgs/development/ocaml-modules/lablgtk/default.nix
+++ b/pkgs/development/ocaml-modules/lablgtk/default.nix
@@ -8,8 +8,6 @@
   findlib,
   pkg-config,
   gtk2,
-  libgnomecanvas,
-  gtksourceview,
   camlp-streams,
 }:
 
@@ -64,12 +62,7 @@ stdenv.mkDerivation {
     ocaml
     findlib
   ];
-  buildInputs = [
-    gtk2
-    libgnomecanvas
-    gtksourceview
-  ]
-  ++ param.buildInputs or [ ];
+  buildInputs = [ gtk2 ] ++ param.buildInputs or [ ];
 
   configureFlags = [ "--with-libdir=$(out)/lib/ocaml/${ocaml.version}/site-lib" ];
   buildFlags = [ "world" ];
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index ba3abf469dce..8a9c28fdc0d0 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1077,9 +1077,7 @@ let
 
         lablgl = callPackage ../development/ocaml-modules/lablgl { };
 
-        lablgtk = callPackage ../development/ocaml-modules/lablgtk {
-          inherit (pkgs.gnome2) libgnomecanvas gtksourceview;
-        };
+        lablgtk = callPackage ../development/ocaml-modules/lablgtk { };
 
         lablgtk-extras =
           if lib.versionOlder "4.02" ocaml.version then
