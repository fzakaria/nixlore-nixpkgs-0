From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.mirage:_4.4.2_=E2=86=92_4.10.1?=
Date: Mon, 29 Sep 2025 19:22:27 +0000
Message-ID: <447277.patch.ebb14544edeb@nixpkgs.nixlore.dev>
In-Reply-To: <447277@nixpkgs.nixlore.dev>
References: <447277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447277/commits/ebb14544edebcb045907acf527659db710111bb1
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/functoria/default.nix       | 48 -------------------
 .../ocaml-modules/functoria/runtime.nix       | 27 -----------
 .../ocaml-modules/mirage/default.nix          | 29 ++++++-----
 .../ocaml-modules/mirage/runtime.nix          | 15 ++++--
 pkgs/top-level/ocaml-packages.nix             |  4 --
 5 files changed, 26 insertions(+), 97 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/functoria/default.nix
 delete mode 100644 pkgs/development/ocaml-modules/functoria/runtime.nix

diff --git a/pkgs/development/ocaml-modules/functoria/default.nix b/pkgs/development/ocaml-modules/functoria/default.nix
deleted file mode 100644
index 79cf437d87fe..000000000000
--- a/pkgs/development/ocaml-modules/functoria/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildDunePackage,
-  cmdliner,
-  functoria-runtime,
-  rresult,
-  astring,
-  fmt,
-  logs,
-  bos,
-  fpath,
-  emile,
-  uri,
-  alcotest,
-}:
-
-buildDunePackage {
-  pname = "functoria";
-  inherit (functoria-runtime) version src;
-
-  minimalOCamlVersion = "4.08";
-
-  propagatedBuildInputs = [
-    cmdliner
-    rresult
-    astring
-    fmt
-    logs
-    bos
-    fpath
-    emile
-    uri
-  ];
-
-  # Tests are not compatible with cmdliner 1.3
-  doCheck = false;
-  checkInputs = [
-    alcotest
-    functoria-runtime
-  ];
-
-  meta = with lib; {
-    description = "DSL to organize functor applications";
-    homepage = "https://github.com/mirage/functoria";
-    license = licenses.isc;
-    maintainers = [ maintainers.vbgl ];
-  };
-}
diff --git a/pkgs/development/ocaml-modules/functoria/runtime.nix b/pkgs/development/ocaml-modules/functoria/runtime.nix
deleted file mode 100644
index 16978f71fbdd..000000000000
--- a/pkgs/development/ocaml-modules/functoria/runtime.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildDunePackage,
-  fetchurl,
-  cmdliner,
-}:
-
-buildDunePackage rec {
-  pname = "functoria-runtime";
-  version = "4.4.2";
-
-  src = fetchurl {
-    url = "https://github.com/mirage/mirage/releases/download/v${version}/mirage-${version}.tbz";
-    hash = "sha256-fPJou5EYmIFfa54BMiFvS7BKQq0u1pkA9MVHXt8boPk=";
-  };
-
-  minimalOCamlVersion = "4.08";
-
-  propagatedBuildInputs = [ cmdliner ];
-
-  meta = with lib; {
-    homepage = "https://github.com/mirage/functoria";
-    license = licenses.isc;
-    description = "Runtime support library for functoria-generated code";
-    maintainers = [ maintainers.sternenseemann ];
-  };
-}
diff --git a/pkgs/development/ocaml-modules/mirage/default.nix b/pkgs/development/ocaml-modules/mirage/default.nix
index 018f818d6350..090df1651e9c 100644
--- a/pkgs/development/ocaml-modules/mirage/default.nix
+++ b/pkgs/development/ocaml-modules/mirage/default.nix
@@ -1,21 +1,24 @@
 {
   buildDunePackage,
   ocaml,
-  alcotest,
-  functoria,
   mirage-runtime,
+  astring,
   bos,
+  cmdliner,
+  emile,
+  fmt,
+  fpath,
   ipaddr,
-  astring,
   logs,
-  stdlib-shims,
+  rresult,
+  uri,
 }:
 
 buildDunePackage rec {
   pname = "mirage";
   inherit (mirage-runtime) version src;
 
-  minimalOCamlVersion = "4.08";
+  minimalOCamlVersion = "4.13";
 
   outputs = [
     "out"
@@ -23,20 +26,20 @@ buildDunePackage rec {
   ];
 
   propagatedBuildInputs = [
-    ipaddr
-    functoria
-    mirage-runtime
-    bos
     astring
+    bos
+    cmdliner
+    emile
+    fmt
+    fpath
+    ipaddr
     logs
-    stdlib-shims
+    rresult
+    uri
   ];
 
   # Tests need opam-monorepo
   doCheck = false;
-  checkInputs = [
-    alcotest
-  ];
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/development/ocaml-modules/mirage/runtime.nix b/pkgs/development/ocaml-modules/mirage/runtime.nix
index c3843217a9c0..f3c185ab7555 100644
--- a/pkgs/development/ocaml-modules/mirage/runtime.nix
+++ b/pkgs/development/ocaml-modules/mirage/runtime.nix
@@ -1,22 +1,27 @@
 {
   lib,
+  fetchurl,
   buildDunePackage,
+  cmdliner,
   ipaddr,
-  functoria-runtime,
   logs,
   lwt,
   alcotest,
 }:
 
-buildDunePackage {
+buildDunePackage (finalAttrs: {
   pname = "mirage-runtime";
-  inherit (functoria-runtime) src version;
+  version = "4.10.1";
+  src = fetchurl {
+    url = "https://github.com/mirage/mirage/releases/download/v${finalAttrs.version}/mirage-${finalAttrs.version}.tbz";
+    hash = "sha256:1155b5e9a585d3b44dfdd72777d94a7222b0f88a1737593bfb1f09954b6fb914";
+  };
 
   minimalOCamlVersion = "4.08";
 
   propagatedBuildInputs = [
+    cmdliner
     ipaddr
-    functoria-runtime
     logs
     lwt
   ];
@@ -29,4 +34,4 @@ buildDunePackage {
     license = licenses.isc;
     maintainers = with maintainers; [ sternenseemann ];
   };
-}
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f884a3d7ad7f..ba6c7253d0ec 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -661,10 +661,6 @@ let
 
         frontc = callPackage ../development/ocaml-modules/frontc { };
 
-        functoria = callPackage ../development/ocaml-modules/functoria { };
-
-        functoria-runtime = callPackage ../development/ocaml-modules/functoria/runtime.nix { };
-
         functory = callPackage ../development/ocaml-modules/functory { };
 
         ### G ###
