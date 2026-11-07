From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.inifiles: 1.2 -> 2.0
Date: Sat, 07 Nov 2026 18:13:31 +0000
Message-ID: <584617.patch.7b6b77ebf2e0@nixpkgs.nixlore.dev>
In-Reply-To: <584617@nixpkgs.nixlore.dev>
References: <584617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584617/commits/7b6b77ebf2e049bcb327be0d83f00eefaba4a413
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes the nixpkgs resolution from the `ocaml-inifiles` opam
module to the `inifiles` opam module.
---
 .../ocaml-modules/inifiles/default.nix        | 53 ++++++-------------
 1 file changed, 15 insertions(+), 38 deletions(-)

diff --git a/pkgs/development/ocaml-modules/inifiles/default.nix b/pkgs/development/ocaml-modules/inifiles/default.nix
index f7a906cde029..23baa452509d 100644
--- a/pkgs/development/ocaml-modules/inifiles/default.nix
+++ b/pkgs/development/ocaml-modules/inifiles/default.nix
@@ -1,51 +1,28 @@
 {
-  stdenv,
   lib,
-  fetchurl,
-  fetchpatch,
-  ocaml,
-  findlib,
-  ocaml_pcre,
+  buildDunePackage,
+  fetchFromGitHub,
+  pcre2,
 }:
 
-stdenv.mkDerivation rec {
-  pname = "ocaml${ocaml.version}-inifiles";
-  version = "1.2";
+buildDunePackage (finalAttrs: {
+  pname = "inifiles";
+  version = "2.0";
 
-  src = fetchurl {
-    url = "mirror://ubuntu/pool/universe/o/ocaml-inifiles/ocaml-inifiles_${version}.orig.tar.gz";
-    hash = "sha256-2s7aAmzjml/P86AXHxevbDMQ3Tk43h+25tDAen18H0o=";
+  src = fetchFromGitHub {
+    owner = "ahrefs";
+    repo = "inifiles";
+    tag = finalAttrs.version;
+    hash = "sha256-BZ9rOKnUqSQCyPd/EPmyHRY9kHlE4JVqjxH6UF641Kg=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/ocaml/opam-repository/master/packages/ocaml-inifiles/ocaml-inifiles.1.2/files/ocaml-inifiles.diff";
-      hash = "sha256-lr/2m0ItJTKv0qdce+phv9N5aW/Ta74RPyhoccKY8ww=";
-    })
+  propagatedBuildInputs = [
+    pcre2
   ];
 
-  postPatch = ''
-    substituteInPlace inifiles.ml --replace 'String.lowercase ' 'String.lowercase_ascii '
-  '';
-
-  nativeBuildInputs = [
-    ocaml
-    findlib
-  ];
-  propagatedBuildInputs = [ ocaml_pcre ];
-
-  strictDeps = true;
-
-  buildFlags = [
-    "all"
-    "opt"
-  ];
-
-  createFindlibDestdir = true;
-
   meta = {
     description = "Small OCaml library to read and write .ini files";
+    homepage = "https://github.com/ahrefs/inifiles";
     license = lib.licenses.lgpl21Plus;
-    inherit (ocaml.meta) platforms;
   };
-}
+})
