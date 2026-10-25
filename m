From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] ocamlPackages.pcre: mark broken due to pcre removal
Date: Sun, 25 Oct 2026 16:50:13 +0000
Message-ID: <578893.patch.fa900f9e3014@nixpkgs.nixlore.dev>
In-Reply-To: <578893@nixpkgs.nixlore.dev>
References: <578893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578893/commits/fa900f9e3014e2497c2bfc57846a30c1914f5f87
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/pcre/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pcre/default.nix b/pkgs/development/ocaml-modules/pcre/default.nix
index 11a345cebeb4..792a74632fc3 100644
--- a/pkgs/development/ocaml-modules/pcre/default.nix
+++ b/pkgs/development/ocaml-modules/pcre/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildDunePackage,
   fetchurl,
-  pcre,
+  pcre2,
   dune-configurator,
 }:
 
@@ -17,9 +17,10 @@ buildDunePackage (finalAttrs: {
 
   buildInputs = [ dune-configurator ];
 
-  propagatedBuildInputs = [ pcre ];
+  propagatedBuildInputs = [ pcre2 ];
 
   meta = {
+    broken = true; # stuck on legacy pcre
     homepage = "https://mmottl.github.io/pcre-ocaml";
     description = "Efficient C-library for pattern matching with Perl-style regular expressions in OCaml";
     license = lib.licenses.lgpl21Plus;
