From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocamlnet: drop optional ocaml_pcre dependency
Date: Thu, 05 Nov 2026 14:48:19 +0000
Message-ID: <583645.patch.5baaa77822ab@nixpkgs.nixlore.dev>
In-Reply-To: <583645@nixpkgs.nixlore.dev>
References: <583645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583645/commits/5baaa77822abf7dbb9794cee33dca3058da7df2a
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocamlnet/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocamlnet/default.nix b/pkgs/development/ocaml-modules/ocamlnet/default.nix
index e8df6749ac90..59caa6efa31c 100644
--- a/pkgs/development/ocaml-modules/ocamlnet/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlnet/default.nix
@@ -7,7 +7,6 @@
   ncurses,
   ocaml,
   findlib,
-  ocaml_pcre,
   camlzip,
   gnutls,
   nettle,
@@ -30,7 +29,6 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     ncurses
-    ocaml_pcre
     camlzip
     gnutls
     nettle
@@ -49,7 +47,7 @@ stdenv.mkDerivation rec {
       -bindir $out/bin
       -enable-gnutls
       -enable-zip
-      -enable-pcre
+      -disable-pcre
       -disable-gtk2
       -with-nethttpd
       -datadir $out/lib/ocaml/${ocaml.version}/ocamlnet
