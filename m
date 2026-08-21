From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages: remove dead code
Date: Fri, 21 Aug 2026 08:26:40 +0000
Message-ID: <554979.patch.b1b9a199ba29@nixpkgs.nixlore.dev>
In-Reply-To: <554979@nixpkgs.nixlore.dev>
References: <554979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554979/commits/b1b9a199ba294bcd59eb32da4cb9284b4fb9ba6a
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/camomile/0.8.5.nix          | 43 -------------------
 pkgs/top-level/ocaml-packages.nix             | 36 +++-------------
 2 files changed, 6 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/camomile/0.8.5.nix

diff --git a/pkgs/development/ocaml-modules/camomile/0.8.5.nix b/pkgs/development/ocaml-modules/camomile/0.8.5.nix
deleted file mode 100644
index ebf33cec061d..000000000000
--- a/pkgs/development/ocaml-modules/camomile/0.8.5.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  fetchpatch,
-  ocaml,
-  findlib,
-  camlp4,
-}:
-
-stdenv.mkDerivation {
-  pname = "camomile";
-  version = "0.8.5";
-
-  src = fetchurl {
-    url = "https://github.com/yoriyuki/Camomile/releases/download/rel-0.8.5/camomile-0.8.5.tar.bz2";
-    sha256 = "003ikpvpaliy5hblhckfmln34zqz0mk3y2m1fqvbjngh3h2np045";
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/ocaml/opam-repository/master/packages/camomile/camomile.0.8.5/files/4.05-typing-fix.patch";
-      sha256 = "167279lia6qx62mdcyc5rjsi4gf4yi52wn9mhgd9y1v3754z7fwb";
-    })
-  ];
-
-  nativeBuildInputs = [
-    ocaml
-    findlib
-    camlp4
-  ];
-
-  strictDeps = true;
-
-  createFindlibDestdir = true;
-
-  meta = {
-    homepage = "https://github.com/yoriyuki/Camomile/tree/master/Camomile";
-    description = "Comprehensive Unicode library for OCaml";
-    license = lib.licenses.lgpl21;
-    inherit (ocaml.meta) platforms;
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 0709daa1beba..031181bc8632 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -196,11 +196,7 @@ let
 
         camlp-streams = callPackage ../development/ocaml-modules/camlp-streams { };
 
-        camlp4 =
-          if lib.versionOlder "4.02" ocaml.version then
-            callPackage ../development/tools/ocaml/camlp4 { }
-          else
-            null;
+        camlp4 = callPackage ../development/tools/ocaml/camlp4 { };
 
         camlp5 = callPackage ../development/tools/ocaml/camlp5 { };
 
@@ -211,11 +207,7 @@ let
 
         camlzip = callPackage ../development/ocaml-modules/camlzip { };
 
-        camomile =
-          if lib.versionOlder "4.02" ocaml.version then
-            callPackage ../development/ocaml-modules/camomile { }
-          else
-            callPackage ../development/ocaml-modules/camomile/0.8.5.nix { };
+        camomile = callPackage ../development/ocaml-modules/camomile { };
 
         capnp = callPackage ../development/ocaml-modules/capnp { };
 
@@ -788,11 +780,7 @@ let
 
         grace = callPackage ../development/ocaml-modules/grace { };
 
-        graphics =
-          if lib.versionOlder "4.09" ocaml.version then
-            callPackage ../development/ocaml-modules/graphics { }
-          else
-            null;
+        graphics = callPackage ../development/ocaml-modules/graphics { };
 
         graphql = callPackage ../development/ocaml-modules/graphql { };
 
@@ -1463,11 +1451,7 @@ let
           inherit (pkgs.python3Packages) numpy;
         };
 
-        num =
-          if lib.versionOlder "4.06" ocaml.version then
-            callPackage ../development/ocaml-modules/num { }
-          else
-            null;
+        num = callPackage ../development/ocaml-modules/num { };
 
         ### O ###
 
@@ -1519,11 +1503,7 @@ let
 
         ocaml-version = callPackage ../development/ocaml-modules/ocaml-version { };
 
-        ocamlbuild =
-          if lib.versionOlder "4.03" ocaml.version then
-            callPackage ../development/tools/ocaml/ocamlbuild { }
-          else
-            null;
+        ocamlbuild = callPackage ../development/tools/ocaml/ocamlbuild { };
 
         ocamlc-loc = callPackage ../development/ocaml-modules/ocamlc-loc { };
 
@@ -1846,11 +1826,7 @@ let
 
         ppx_show = callPackage ../development/ocaml-modules/ppx_show { };
 
-        ppx_tools =
-          if lib.versionAtLeast ocaml.version "4.02" then
-            callPackage ../development/ocaml-modules/ppx_tools { }
-          else
-            null;
+        ppx_tools = callPackage ../development/ocaml-modules/ppx_tools { };
 
         ppx_tools_versioned = callPackage ../development/ocaml-modules/ppx_tools_versioned { };
 
