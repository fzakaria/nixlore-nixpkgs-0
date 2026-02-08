From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] ocaml: fix formatting
Date: Sun, 08 Feb 2026 18:01:18 +0000
Message-ID: <488406.patch.464b9d0b9dd1@nixpkgs.nixlore.dev>
In-Reply-To: <488406@nixpkgs.nixlore.dev>
References: <488406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488406/commits/464b9d0b9dd12aa22f448b5d799eec5f24c6da58
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/generic.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index cfca2e9393a5..d074173a8143 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -93,9 +93,13 @@ stdenv.mkDerivation (
     patches = map fetchpatch' patches;
 
     # https://github.com/ocaml/ocaml/issues/14543
-    postPatch = if stdenv.cc.isClang then ''
-      rm testsuite/tests/basic/trigraph.ml
-    '' else null;
+    postPatch =
+      if stdenv.cc.isClang then
+        ''
+          rm testsuite/tests/basic/trigraph.ml
+        ''
+      else
+        null;
 
     strictDeps = true;
 
