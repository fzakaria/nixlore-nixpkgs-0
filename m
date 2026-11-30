From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mezzo: remove broken
Date: Mon, 30 Nov 2026 08:30:22 +0000
Message-ID: <595458.patch.1a85eeda0a3a@nixpkgs.nixlore.dev>
In-Reply-To: <595458@nixpkgs.nixlore.dev>
References: <595458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595458/commits/1a85eeda0a3a928ddc354046d15271086c574404
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mezzo/default.nix | 80 --------------------
 pkgs/top-level/ocaml-packages.nix            |  3 +-
 2 files changed, 1 insertion(+), 82 deletions(-)
 delete mode 100644 pkgs/development/compilers/mezzo/default.nix

diff --git a/pkgs/development/compilers/mezzo/default.nix b/pkgs/development/compilers/mezzo/default.nix
deleted file mode 100644
index 202c3d12049a..000000000000
--- a/pkgs/development/compilers/mezzo/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  ocaml,
-  findlib,
-  ocamlbuild,
-  camlp4,
-  menhir,
-  menhirLib,
-  yojson,
-  ulex,
-  pprint,
-  fix,
-  functory,
-}:
-
-let
-  check-ocaml-version = lib.versionAtLeast (lib.getVersion ocaml);
-in
-
-assert check-ocaml-version "4";
-
-stdenv.mkDerivation {
-
-  pname = "mezzo";
-  version = "0.0.m8";
-
-  src = fetchFromGitHub {
-    owner = "protz";
-    repo = "mezzo";
-    rev = "m8";
-    sha256 = "0yck5r6di0935s3iy2mm9538jkf77ssr789qb06ms7sivd7g3ip6";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    ocaml
-    findlib
-    ocamlbuild
-    camlp4
-    menhir
-  ];
-  buildInputs = [
-    yojson
-    menhirLib
-    ulex
-    pprint
-    fix
-    functory
-    ocamlbuild
-  ];
-
-  # Sets warning 3 as non-fatal
-  prePatch =
-    lib.optionalString (check-ocaml-version "4.02") ''
-      substituteInPlace myocamlbuild.pre.ml \
-      --replace '@1..3' '@1..2+3'
-    ''
-    # Compatibility with PPrint ≥ 20220103
-    + ''
-      substituteInPlace typing/Fact.ml --replace PPrintOCaml PPrint.OCaml
-    '';
-
-  createFindlibDestdir = true;
-
-  postInstall = ''
-    mkdir $out/bin
-    cp mezzo $out/bin/
-  '';
-
-  meta = {
-    homepage = "http://protz.github.io/mezzo/";
-    description = "Programming language in the ML tradition, which places strong emphasis on the control of aliasing and access to mutable memory";
-    license = lib.licenses.gpl2;
-    broken = lib.versionAtLeast ocaml.version "4.06";
-    platforms = ocaml.meta.platforms or [ ];
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 8cd34f9c30bb..1a013a396592 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1306,8 +1306,6 @@ let
 
         mew_vi = callPackage ../development/ocaml-modules/mew_vi { };
 
-        mezzo = callPackage ../development/compilers/mezzo { };
-
         middleware = callPackage ../development/ocaml-modules/middleware { };
 
         mimic = callPackage ../development/ocaml-modules/mimic { };
@@ -2423,6 +2421,7 @@ let
           version = "0.5.12";
           __intentionallyOverridingVersion = true;
         });
+        mezzo = throw "mezzo has been removed because it is incompatible with OCaml >= 4.06 since 2018"; # Added 2026-12-01
         mirage-bootvar-unix = throw "ocamlPackages.mirage-bootvar-unix has been removed, superseded by ocamlPackages.mirage-bootvar"; # Added 2026-08-18
         mirage-bootvar-xen = throw "ocamlPackages.mirage-bootvar-xen has been removed, superseded by ocamlPackages.mirage-bootvar"; # Added 2026-08-18
         notty = throw "2026-05-05: notty is no longer maintained, use notty-community instead";
