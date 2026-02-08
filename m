From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] ocaml: fixup build on darwin
Date: Sun, 08 Feb 2026 18:01:16 +0000
Message-ID: <488406.patch.6ec6fb0a7c64@nixpkgs.nixlore.dev>
In-Reply-To: <488406@nixpkgs.nixlore.dev>
References: <488406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488406/commits/6ec6fb0a7c64ad98dd2d21caf5246138c691ce0d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/321382407/nixlog/1/tail
I presume that this is about gcc vs. clang toolchain,
but I haven't tested.
---
 pkgs/development/compilers/ocaml/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index b2a1896622c1..cfca2e9393a5 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -92,6 +92,11 @@ stdenv.mkDerivation (
 
     patches = map fetchpatch' patches;
 
+    # https://github.com/ocaml/ocaml/issues/14543
+    postPatch = if stdenv.cc.isClang then ''
+      rm testsuite/tests/basic/trigraph.ml
+    '' else null;
+
     strictDeps = true;
 
     prefixKey = "-prefix ";
