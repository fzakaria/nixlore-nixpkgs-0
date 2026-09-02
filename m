From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] ocamlPackages.odoc.bin: remove references to OCaml
Date: Wed, 02 Sep 2026 05:18:27 +0000
Message-ID: <559002.patch.bb3f30606fef@nixpkgs.nixlore.dev>
In-Reply-To: <559002@nixpkgs.nixlore.dev>
References: <559002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559002/commits/bb3f30606fefc836df1037cfd900da91a977a676
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/odoc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/odoc/default.nix b/pkgs/development/ocaml-modules/odoc/default.nix
index cd377738a9c7..300854591f7e 100644
--- a/pkgs/development/ocaml-modules/odoc/default.nix
+++ b/pkgs/development/ocaml-modules/odoc/default.nix
@@ -1,6 +1,8 @@
 {
   lib,
+  ocaml,
   buildDunePackage,
+  removeReferencesTo,
   ocaml-crunch,
   astring,
   cmdliner,
@@ -25,6 +27,7 @@ buildDunePackage (self: {
   nativeBuildInputs = [
     cppo
     ocaml-crunch
+    removeReferencesTo
   ];
   buildInputs = [
     astring
@@ -64,6 +67,7 @@ buildDunePackage (self: {
   installPhase = ''
     runHook preInstall
     dune install --prefix=$bin --libdir=$lib/lib/ocaml/${ocaml.version}/site-lib odoc
+    remove-references-to -t ${ocaml} $bin/bin/odoc
     runHook postInstall
   '';
 
