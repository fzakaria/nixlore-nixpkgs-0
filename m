From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.ocaml_cryptgps: remove broken
Date: Sat, 14 Nov 2026 15:25:33 +0000
Message-ID: <588233.patch.a8e85169b88d@nixpkgs.nixlore.dev>
In-Reply-To: <588233@nixpkgs.nixlore.dev>
References: <588233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588233/commits/a8e85169b88d8afad6be75b9515224756e10a4e4
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/cryptgps/default.nix        | 42 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 -
 2 files changed, 44 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/cryptgps/default.nix

diff --git a/pkgs/development/ocaml-modules/cryptgps/default.nix b/pkgs/development/ocaml-modules/cryptgps/default.nix
deleted file mode 100644
index 1eb5e0c20bc9..000000000000
--- a/pkgs/development/ocaml-modules/cryptgps/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  ocaml,
-  findlib,
-}:
-
-stdenv.mkDerivation {
-  pname = "ocaml-cryptgps";
-  version = "0.2.1";
-
-  src = fetchurl {
-    url = "http://download.camlcity.org/download/cryptgps-0.2.1.tar.gz";
-    hash = "sha256-emxlUxeB6YxkJ36Qi4gy9jIf4KjJKM1qfomnygSJ59Y=";
-  };
-
-  nativeBuildInputs = [
-    ocaml
-    findlib
-  ];
-
-  strictDeps = true;
-
-  dontConfigure = true; # Skip configure phase
-
-  createFindlibDestdir = true;
-
-  meta = {
-    homepage = "http://projects.camlcity.org/projects/cryptgps.html";
-    description = "Cryptographic functions for OCaml";
-    longDescription = ''
-      This library implements the symmetric cryptographic algorithms
-      Blowfish, DES, and 3DES. The algorithms are written in O'Caml,
-      i.e. this is not a binding to some C library, but the implementation
-      itself.
-    '';
-    license = lib.licenses.mit;
-    broken = lib.versionAtLeast ocaml.version "4.06";
-    inherit (ocaml.meta) platforms;
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index e54af693010a..d5248e4d1b64 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1489,8 +1489,6 @@ let
 
         ocaml_cairo = callPackage ../development/ocaml-modules/ocaml-cairo { };
 
-        ocaml_cryptgps = callPackage ../development/ocaml-modules/cryptgps { };
-
         ocaml_expat = callPackage ../development/ocaml-modules/expat { };
 
         ocaml_gettext = callPackage ../development/ocaml-modules/ocaml-gettext { };
