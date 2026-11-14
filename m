From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.cil: remove broken
Date: Sat, 14 Nov 2026 15:25:32 +0000
Message-ID: <588233.patch.ea05273f27f6@nixpkgs.nixlore.dev>
In-Reply-To: <588233@nixpkgs.nixlore.dev>
References: <588233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588233/commits/ea05273f27f6a8cbbf30405457ab47d7878840fc
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/cil/default.nix | 45 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 -
 2 files changed, 47 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/cil/default.nix

diff --git a/pkgs/development/ocaml-modules/cil/default.nix b/pkgs/development/ocaml-modules/cil/default.nix
deleted file mode 100644
index ebb5a77e4c46..000000000000
--- a/pkgs/development/ocaml-modules/cil/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  perl,
-  ocaml,
-  findlib,
-  ocamlbuild,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ocaml-cil";
-  version = "1.7.3";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/cil/cil-${version}.tar.gz";
-    hash = "sha256-abfykNKxXdROK4N9PeCSIkW+hB95q1an6bqCBVRL4xQ=";
-  };
-
-  nativeBuildInputs = [
-    perl
-    ocaml
-    findlib
-    ocamlbuild
-  ];
-
-  strictDeps = true;
-
-  createFindlibDestdir = true;
-
-  preConfigure = ''
-    substituteInPlace Makefile.in --replace 'MACHDEPCC=gcc' 'MACHDEPCC=$(CC)'
-    export FORCE_PERL_PREFIX=1
-  '';
-  prefixKey = "-prefix=";
-
-  meta = {
-    homepage = "https://sourceforge.net/projects/cil/";
-    description = "Front-end for the C programming language that facilitates program analysis and transformation";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.vbgl ];
-    broken = lib.versionAtLeast ocaml.version "4.06";
-    platforms = ocaml.meta.platforms or [ ];
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index a5cb126c6e60..e54af693010a 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -271,8 +271,6 @@ let
 
         chrome-trace = callPackage ../development/ocaml-modules/chrome-trace { };
 
-        cil = callPackage ../development/ocaml-modules/cil { };
-
         clap = callPackage ../development/ocaml-modules/clap { };
 
         class_group_vdf = callPackage ../development/ocaml-modules/class_group_vdf { };
