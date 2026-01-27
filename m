From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocaml_mysql: set pname instead of name
Date: Tue, 27 Jan 2026 22:09:23 +0000
Message-ID: <484543.patch.ba4e308b3270@nixpkgs.nixlore.dev>
In-Reply-To: <484543@nixpkgs.nixlore.dev>
References: <484543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484543/commits/ba4e308b32700b8ce078854802e770f0a05d7c39
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mysql/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mysql/default.nix b/pkgs/development/ocaml-modules/mysql/default.nix
index 0bd9a412a316..08a7ce0db2a6 100644
--- a/pkgs/development/ocaml-modules/mysql/default.nix
+++ b/pkgs/development/ocaml-modules/mysql/default.nix
@@ -12,16 +12,13 @@
 # qualche cambiamento negli header .h
 # TODO: compilazione di moduli dipendenti da zip, ssl, tcl, gtk, gtk2
 
-let
+stdenv.mkDerivation (finalAttrs: {
+  name = "ocaml${ocaml.version}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "ocaml-mysql";
-in
-
-stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
   version = "1.2.1";
 
   src = fetchurl {
-    url = "http://ygrek.org.ua/p/release/ocaml-mysql/${name}.tar.gz";
+    url = "http://ygrek.org.ua/p/release/ocaml-mysql/ocaml-mysql-${finalAttrs.version}.tar.gz";
     sha256 = "06mb2bq7v37wn0lza61917zqgb4bsg1xxb73myjyn88p6khl6yl2";
   };
 
@@ -54,4 +51,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.lgpl21Plus;
     maintainers = [ lib.maintainers.roconnor ];
   };
-}
+})
