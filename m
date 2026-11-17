From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.ocsigen=5Fserver:_7.0.0_=E2=86=92_8.0?= =?utf-8?q?.0?=
Date: Tue, 17 Nov 2026 06:47:13 +0000
Message-ID: <589357.patch.5b5cf6b5d346@nixpkgs.nixlore.dev>
In-Reply-To: <589357@nixpkgs.nixlore.dev>
References: <589357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589357/commits/5b5cf6b5d346bb8929d865abd2b9440084263c35
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.eliom: 12.1.0 → 13.0.0
ocamlPackages.ocsigen-ppx-rpc: 1.1 → 2.0
ocamlPackages.ocsigen-start: 8.0.0 → 8.0.0+git-2026-11-01
ocamlPackages.ocsigen-toolkit: 4.3.0 → 4.3.0+git-2026-11-01
ocamlPackages.ocsipersist: 2.1.0 → 3.1.2
---
 .../ocaml-modules/eliom/default.nix           | 13 ++------
 .../ocaml-modules/ocsigen-ppx-rpc/default.nix |  3 +-
 .../ocaml-modules/ocsigen-server/default.nix  |  8 ++---
 .../ocaml-modules/ocsigen-start/default.nix   | 31 +++++++------------
 .../ocsigen-start/templates-dir.patch         | 13 --------
 .../ocaml-modules/ocsigen-toolkit/default.nix | 13 +++++---
 .../ocaml-modules/ocsipersist/lib.nix         |  6 ++--
 .../ocaml-modules/ocsipersist/pgsql.nix       |  1 -
 .../ocaml-modules/ocsipersist/sqlite.nix      |  1 -
 9 files changed, 30 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/ocsigen-start/templates-dir.patch

diff --git a/pkgs/development/ocaml-modules/eliom/default.nix b/pkgs/development/ocaml-modules/eliom/default.nix
index f663b17e7d69..1986219f62fe 100644
--- a/pkgs/development/ocaml-modules/eliom/default.nix
+++ b/pkgs/development/ocaml-modules/eliom/default.nix
@@ -2,7 +2,6 @@
   buildDunePackage,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   which,
   ocsigen_server,
   lwt_react,
@@ -19,23 +18,15 @@
 
 buildDunePackage (finalAttrs: {
   pname = "eliom";
-  version = "12.1.0";
+  version = "13.0.0";
 
   src = fetchFromGitHub {
     owner = "ocsigen";
     repo = "eliom";
     tag = finalAttrs.version;
-    hash = "sha256-VJHt64XheW+JPZ3pynlOvpTgXf5nE9HCB4K1bWUXmAs=";
+    hash = "sha256-h48vhtD9GFA4JtOIs9K0fHGillRDB35fgdIgER+MoZs=";
   };
 
-  patches = [
-    # Compatibility with tyxml 5.0.0
-    (fetchpatch {
-      url = "https://github.com/ocsigen/eliom/commit/14352fd0280943023306a9870f8a3b49af137325.patch";
-      hash = "sha256-ThvsIBZNCycmR9PDyGZk5TOe0jg7lubIaivCp8pZWqw=";
-    })
-  ];
-
   nativeBuildInputs = [
     which
   ];
diff --git a/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix b/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix
index 289c43c206fe..c4c2ad3a1049 100644
--- a/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix
@@ -3,7 +3,7 @@
   buildDunePackage,
   fetchFromGitHub,
   ppxlib,
-  version ? if lib.versionAtLeast ppxlib.version "0.36.0" then "1.1" else "1.0",
+  version ? if lib.versionAtLeast ppxlib.version "0.36.0" then "2.0" else "1.0",
 }:
 
 buildDunePackage {
@@ -18,6 +18,7 @@ buildDunePackage {
       {
         "1.0" = "sha256:0qgasd89ayamgl2rfyxsipznmwa3pjllkyq9qg0g1f41h8ixpsfh";
         "1.1" = "sha256-YjRB0cem+iDnQIIQcHI6vo5crSxAGNGM65qyG3lTtkE=";
+        "2.0" = "sha256-W5CBBderCFV6tSSryJgL9Y6Quw8FH3VkPhZVsD05GRU=";
       }
       ."${version}";
   };
diff --git a/pkgs/development/ocaml-modules/ocsigen-server/default.nix b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
index fc5fb6a73aa2..02ef32c643cf 100644
--- a/pkgs/development/ocaml-modules/ocsigen-server/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
@@ -25,7 +25,7 @@
   cryptokit,
   xml-light,
   ipaddr,
-  camlzip,
+  bytesrw,
   makeWrapper,
 }:
 
@@ -50,7 +50,7 @@ let
 in
 
 buildDunePackage (finalAttrs: {
-  version = "7.0.0";
+  version = "8.0.0";
   pname = "ocsigenserver";
 
   # ocsigenserver dynamically loads its extensions from its library directory,
@@ -61,7 +61,7 @@ buildDunePackage (finalAttrs: {
     owner = "ocsigen";
     repo = "ocsigenserver";
     tag = finalAttrs.version;
-    hash = "sha256-J2XBelpRWJGeIF9RdC9+icJI1hc6Oe0k1w25QHZz0zs=";
+    hash = "sha256-uS5pX3zgIEM60kQD2vgMGw6MfAZAWPbOeUS4ou54VJg=";
   };
 
   nativeBuildInputs = [
@@ -70,11 +70,11 @@ buildDunePackage (finalAttrs: {
   ];
   buildInputs = [
     lwt_react
-    camlzip
     findlib
   ];
 
   propagatedBuildInputs = [
+    bytesrw
     cohttp
     cohttp-lwt-unix
     cryptokit
diff --git a/pkgs/development/ocaml-modules/ocsigen-start/default.nix b/pkgs/development/ocaml-modules/ocsigen-start/default.nix
index 8777d6ed510f..6ae8997d0774 100644
--- a/pkgs/development/ocaml-modules/ocsigen-start/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-start/default.nix
@@ -1,9 +1,7 @@
 {
-  stdenv,
+  buildDunePackage,
   lib,
   fetchFromGitHub,
-  ocaml,
-  findlib,
   ocsigen-toolkit,
   pgocaml_ppx,
   safepass,
@@ -12,17 +10,19 @@
   eliom,
   resource-pooling,
   ocsigen-ppx-rpc,
+  ocsigen-dune-rules,
   js_of_ocaml-ppx_deriving_json,
 }:
 
-stdenv.mkDerivation {
-  pname = "ocaml${ocaml.version}-ocsigen-start";
-  version = "8.0.0";
+buildDunePackage {
+  pname = "ocsigen-start";
+  version = "8.0.0+git-2026-11-01";
+
+  minimalOCamlVersion = "5.3";
 
   nativeBuildInputs = [
-    ocaml
-    findlib
     eliom
+    ocsigen-dune-rules
   ];
   buildInputs = [
     ocsigen-ppx-rpc
@@ -37,21 +37,15 @@ stdenv.mkDerivation {
     cohttp-lwt-unix
   ];
 
-  strictDeps = true;
-
-  patches = [
-    ./templates-dir.patch
-  ];
-
   src = fetchFromGitHub {
     owner = "ocsigen";
     repo = "ocsigen-start";
-    rev = "b64139e365ab1d244033133629431f7a73e3e054";
-    hash = "sha256-N6bPEibcN7WM23hSK4260+hZWo9PSRoSLjemF7m/9Ic=";
+    rev = "6a01579e13a2fb0dc0f8feb063b8aaeff4009450";
+    hash = "sha256-g1ruN8eNx1+PX0oA0uTB1wm5RMLsO8p4owJ2b9BJlDc=";
   };
 
-  preInstall = ''
-    mkdir -p $OCAMLFIND_DESTDIR
+  postInstall = ''
+    ln -s $OCAMLFIND_DESTDIR/eliom/templates $dev/eliom-distillery-templates
   '';
 
   meta = {
@@ -61,7 +55,6 @@ stdenv.mkDerivation {
       An Eliom application skeleton, ready to use to build your own application with users, (pre)registration, notifications, etc.
     '';
     license = lib.licenses.lgpl21Only;
-    inherit (ocaml.meta) platforms;
     maintainers = [ lib.maintainers.gal_bolle ];
   };
 
diff --git a/pkgs/development/ocaml-modules/ocsigen-start/templates-dir.patch b/pkgs/development/ocaml-modules/ocsigen-start/templates-dir.patch
deleted file mode 100644
index 38365a26b99a..000000000000
--- a/pkgs/development/ocaml-modules/ocsigen-start/templates-dir.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/scripts/install.sh b/scripts/install.sh
-index f88ae11..d6aae70 100755
---- a/scripts/install.sh
-+++ b/scripts/install.sh
-@@ -11,9 +11,9 @@ fi
- 
- TPL_DIR=$1
- TPL_NAME=$2
--DEST0=$DESTDIR/$(eliom-distillery -dir)
-+DEST0=$out/eliom-distillery-templates
- DEST=$DEST0/$TPL_NAME
- 
- mkdir -p $DEST0
diff --git a/pkgs/development/ocaml-modules/ocsigen-toolkit/default.nix b/pkgs/development/ocaml-modules/ocsigen-toolkit/default.nix
index 4c87218641bc..4ad206270ad5 100644
--- a/pkgs/development/ocaml-modules/ocsigen-toolkit/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-toolkit/default.nix
@@ -3,25 +3,28 @@
   buildDunePackage,
   fetchFromGitHub,
   calendar,
-  cmdliner,
   eliom,
   js_of_ocaml-ppx_deriving_json,
   ocsigen-ppx-rpc,
+  ocsigen-dune-rules,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "ocsigen-toolkit";
-  version = "4.3.0";
+  version = "4.3.0+git-2026-11-01";
 
   src = fetchFromGitHub {
     owner = "ocsigen";
     repo = "ocsigen-toolkit";
-    tag = finalAttrs.version;
-    hash = "sha256-q6e8pacQ/F2vJeI4IqgyWI68J8qKq1vk3yRpI09BjLU=";
+    rev = "3866538e5b23e40cb4bcfb4ca180bc27e4194ce1";
+    hash = "sha256-+wSpkNputuWwOS/RKvzqNRNlByxqqWZ+2G4o+CpSvtk=";
   };
 
+  nativeBuildInputs = [
+    ocsigen-dune-rules
+  ];
+
   buildInputs = [
-    cmdliner
     js_of_ocaml-ppx_deriving_json
     ocsigen-ppx-rpc
   ];
diff --git a/pkgs/development/ocaml-modules/ocsipersist/lib.nix b/pkgs/development/ocaml-modules/ocsipersist/lib.nix
index d498b0e41eb2..3b00d275cbd4 100644
--- a/pkgs/development/ocaml-modules/ocsipersist/lib.nix
+++ b/pkgs/development/ocaml-modules/ocsipersist/lib.nix
@@ -3,13 +3,12 @@
   buildDunePackage,
   fetchFromGitHub,
   js_of_ocaml,
-  lwt_ppx,
   lwt,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "ocsipersist-lib";
-  version = "2.1.0";
+  version = "3.1.2";
 
   minimalOCamlVersion = "4.13";
 
@@ -17,10 +16,9 @@ buildDunePackage (finalAttrs: {
     owner = "ocsigen";
     repo = "ocsipersist";
     tag = finalAttrs.version;
-    hash = "sha256-YJzfgeyNXgBXAK607ROUXUmSpMKYx63ofZaBB8dnsq4=";
+    hash = "sha256-/d1xl1Di12TFTU7mvIVfqZk8k9X77amp1vU5K8aM47s=";
   };
 
-  buildInputs = [ lwt_ppx ];
   propagatedBuildInputs = [
     js_of_ocaml
     lwt
diff --git a/pkgs/development/ocaml-modules/ocsipersist/pgsql.nix b/pkgs/development/ocaml-modules/ocsipersist/pgsql.nix
index ae37d0a2ce0b..9e4af8bf928e 100644
--- a/pkgs/development/ocaml-modules/ocsipersist/pgsql.nix
+++ b/pkgs/development/ocaml-modules/ocsipersist/pgsql.nix
@@ -3,7 +3,6 @@
   ocsipersist,
   logs,
   pgocaml,
-  xml-light,
 }:
 
 buildDunePackage {
diff --git a/pkgs/development/ocaml-modules/ocsipersist/sqlite.nix b/pkgs/development/ocaml-modules/ocsipersist/sqlite.nix
index c1c088b7836f..afdda030c493 100644
--- a/pkgs/development/ocaml-modules/ocsipersist/sqlite.nix
+++ b/pkgs/development/ocaml-modules/ocsipersist/sqlite.nix
@@ -3,7 +3,6 @@
   ocsipersist,
   logs,
   sqlite3,
-  ocsigen_server,
 }:
 
 buildDunePackage {
