From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fstar: fix installation of OCaml libraries
Date: Wed, 13 Aug 2025 04:59:33 +0000
Message-ID: <433279.patch.653074d96ac2@nixpkgs.nixlore.dev>
In-Reply-To: <433279@nixpkgs.nixlore.dev>
References: <433279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433279/commits/653074d96ac20b8a0060d9fc033ed41aa8cfdf8d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #415308

(cherry picked from commit d9925285842828a696ec6ecd69b3a89aae93d2f6)
---
 pkgs/by-name/fs/fstar/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fs/fstar/package.nix b/pkgs/by-name/fs/fstar/package.nix
index 5d2561fbb7e7..ffb82e70ed20 100644
--- a/pkgs/by-name/fs/fstar/package.nix
+++ b/pkgs/by-name/fs/fstar/package.nix
@@ -45,8 +45,11 @@ ocamlPackages.buildDunePackage rec {
   '';
 
   buildInputs = with ocamlPackages; [
+    memtrace
+  ];
+
+  propagatedBuildInputs = with ocamlPackages; [
     batteries
-    menhir
     menhirLib
     pprint
     ppx_deriving
@@ -57,7 +60,6 @@ ocamlPackages.buildDunePackage rec {
     stdint
     yojson
     zarith
-    memtrace
     mtime
   ];
 
@@ -79,6 +81,10 @@ ocamlPackages.buildDunePackage rec {
 
     make install
 
+    # Ensure ocamlfind can locate fstar OCaml libraries
+    mkdir -p $OCAMLFIND_DESTDIR
+    ln -s -t $OCAMLFIND_DESTDIR/ $out/lib/fstar
+
     remove-references-to -t '${ocamlPackages.ocaml}' $out/bin/fstar.exe
 
     for binary in $out/bin/*; do
