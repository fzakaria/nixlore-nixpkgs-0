From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.mariadb:_1.1.6_=E2=86=92_1.3.0?=
Date: Mon, 13 Apr 2026 21:21:06 +0000
Message-ID: <509739.patch.822792e19fdf@nixpkgs.nixlore.dev>
In-Reply-To: <509739@nixpkgs.nixlore.dev>
References: <509739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509739/commits/822792e19fdf1b5d0ecdc5d3ef2cd4b8be76e301
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mariadb/default.nix         | 62 ++++---------------
 1 file changed, 11 insertions(+), 51 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mariadb/default.nix b/pkgs/development/ocaml-modules/mariadb/default.nix
index a53a996da8a4..fa939862f3cb 100644
--- a/pkgs/development/ocaml-modules/mariadb/default.nix
+++ b/pkgs/development/ocaml-modules/mariadb/default.nix
@@ -1,74 +1,34 @@
 {
   lib,
   fetchurl,
-  stdenv,
-  fetchpatch,
-  ocaml,
-  findlib,
-  ocamlbuild,
-  camlp-streams,
+  buildDunePackage,
   ctypes,
   mariadb,
   libmysqlclient,
+  dune-configurator,
 }:
 
-stdenv.mkDerivation rec {
-  pname = "ocaml${ocaml.version}-mariadb";
-  version = "1.1.6";
+buildDunePackage (finalAttrs: {
+  pname = "mariadb";
+  version = "1.3.0";
 
   src = fetchurl {
-    url = "https://github.com/andrenth/ocaml-mariadb/releases/download/${version}/ocaml-mariadb-${version}.tar.gz";
-    sha256 = "sha256-3/C1Gz6luUzS7oaudLlDHMT6JB2v5OdbLVzJhtayHGM=";
+    url = "https://github.com/ocaml-community/ocaml-mariadb/releases/download/${finalAttrs.version}/mariadb-${finalAttrs.version}.tbz";
+    hash = "sha256-mYktFTUDaA///SzTMgQDNXtYiXxnkMrf4EujijpmjMY=";
   };
 
-  patches =
-    lib.lists.map
-      (
-        x:
-        fetchpatch {
-          url = "https://github.com/andrenth/ocaml-mariadb/commit/${x.path}.patch";
-          inherit (x) hash;
-        }
-      )
-      [
-        {
-          path = "9db2e4d8dec7c584213d0e0f03d079a36a35d9d5";
-          hash = "sha256-heROtU02cYBJ5edIHMdYP1xNXcLv8h79GYGBuudJhgE=";
-        }
-        {
-          path = "40cd3102bc7cce4ed826ed609464daeb1bbb4581";
-          hash = "sha256-YVsAMJiOgWRk9xPaRz2sDihBYLlXv+rhWtQIMOVLtSg=";
-        }
-      ];
-
-  postPatch = ''
-    substituteInPlace setup.ml --replace '#use "topfind"' \
-      '#directory "${findlib}/lib/ocaml/${ocaml.version}/site-lib/";; #use "topfind"'
-  '';
-
-  nativeBuildInputs = [
-    ocaml
-    findlib
-    ocamlbuild
-  ];
   buildInputs = [
     mariadb
     libmysqlclient
-    camlp-streams
-    ocamlbuild
+    dune-configurator
   ];
-  propagatedBuildInputs = [ ctypes ];
-
-  strictDeps = true;
 
-  preInstall = "mkdir -p $OCAMLFIND_DESTDIR/stublibs";
+  propagatedBuildInputs = [ ctypes ];
 
   meta = {
     description = "OCaml bindings for MariaDB";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcc32 ];
-    homepage = "https://github.com/andrenth/ocaml-mariadb";
-    inherit (ocaml.meta) platforms;
-    broken = !(lib.versionAtLeast ocaml.version "4.07");
+    homepage = "https://github.com/ocaml-community/ocaml-mariadb";
   };
-}
+})
