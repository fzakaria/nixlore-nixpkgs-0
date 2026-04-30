From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.carton: 0.7.0 -> 1.2.0
Date: Thu, 30 Apr 2026 09:08:18 +0000
Message-ID: <515014.patch.0b35e02870ca@nixpkgs.nixlore.dev>
In-Reply-To: <515014@nixpkgs.nixlore.dev>
References: <515014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515014/commits/0b35e02870ca67597d5d3def7dc21b13ea8a9129
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../carton/carton-find-getconf.patch          | 13 ---
 .../ocaml-modules/carton/default.nix          | 90 ++++---------------
 pkgs/top-level/ocaml-packages.nix             |  4 +-
 3 files changed, 20 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/carton/carton-find-getconf.patch

diff --git a/pkgs/development/ocaml-modules/carton/carton-find-getconf.patch b/pkgs/development/ocaml-modules/carton/carton-find-getconf.patch
deleted file mode 100644
index 8c7176ee16c8..000000000000
--- a/pkgs/development/ocaml-modules/carton/carton-find-getconf.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/bin/fiber/fiber.ml b/bin/fiber/fiber.ml
-index 188a92cc9..6087a8687 100644
---- a/bin/fiber/fiber.ml
-+++ b/bin/fiber/fiber.ml
-@@ -129,7 +129,7 @@ let worker pool =
- 
- let get_concurrency () =
-   try
--    let ic = Unix.open_process_in "getconf _NPROCESSORS_ONLN" in
-+    let ic = Unix.open_process_in "@getconf@/bin/getconf _NPROCESSORS_ONLN" in
-     let close () = ignore (Unix.close_process_in ic) in
-     let sc = Scanf.Scanning.from_channel ic in
-     try
diff --git a/pkgs/development/ocaml-modules/carton/default.nix b/pkgs/development/ocaml-modules/carton/default.nix
index d55250dc81dd..f1a2090342cf 100644
--- a/pkgs/development/ocaml-modules/carton/default.nix
+++ b/pkgs/development/ocaml-modules/carton/default.nix
@@ -1,95 +1,43 @@
 {
   lib,
   buildDunePackage,
-  fetchurl,
-  ke,
-  duff,
-  decompress,
-  cstruct,
-  optint,
-  bigstringaf,
+  fetchzip,
+  bstr,
+  cachet,
   checkseum,
+  decompress,
+  duff,
   logs,
-  psq,
-  fmt,
-  result,
-  rresult,
-  fpath,
-  base64,
-  bos,
-  digestif,
-  alcotest,
-  crowbar,
-  alcotest-lwt,
-  lwt,
-  findlib,
-  mirage-flow,
-  cmdliner,
-  hxd,
-  getconf,
-  replaceVars,
+  ohex,
+  optint,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "carton";
-  version = "0.7.0";
+  version = "1.2.0";
 
-  src = fetchurl {
-    url = "https://github.com/mirage/ocaml-git/releases/download/carton-v${finalAttrs.version}/git-carton-v${finalAttrs.version}.tbz";
-    hash = "sha256-vWkBJdP4ZpRCEwzrFMzsdHay4VyiXix/+1qzk+7yDvk=";
+  src = fetchzip {
+    url = "https://github.com/robur-coop/carton/releases/download/${finalAttrs.version}/carton-${finalAttrs.version}.tbz";
+    hash = "sha256-W+S/ICD7vHRQOb0dNEI6SZbBW4QJQs46ARxWf1WZ6Ps=";
   };
 
-  patches = [
-    (replaceVars ./carton-find-getconf.patch {
-      getconf = "${getconf}";
-    })
-  ];
-
-  # remove changelogs for mimic and the git* packages
-  postPatch = ''
-    rm CHANGES.md
-  '';
-
-  buildInputs = [
-    cmdliner
-    digestif
-    result
-    rresult
-    fpath
-    bos
-    hxd
-  ];
   propagatedBuildInputs = [
-    ke
-    duff
-    decompress
-    cstruct
-    optint
-    bigstringaf
+    bstr
+    cachet
     checkseum
+    decompress
+    duff
     logs
-    psq
-    fmt
+    ohex
+    optint
   ];
 
-  # Alcotest depends on cmdliner ≥ 2.0
-  doCheck = false;
-  nativeBuildInputs = [
-    findlib
-  ];
-  checkInputs = [
-    base64
-    alcotest
-    alcotest-lwt
-    crowbar
-    lwt
-    mirage-flow
-  ];
+  doCheck = true;
 
   meta = {
     description = "Implementation of PACKv2 file in OCaml";
     license = lib.licenses.mit;
-    homepage = "https://github.com/mirage/ocaml-git";
+    homepage = "https://github.com/robur-coop/carton";
     maintainers = [ lib.maintainers.sternenseemann ];
   };
 })
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 4c129821501e..5063ac532ce8 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -231,9 +231,7 @@ let
 
         caqti-type-calendar = callPackage ../development/ocaml-modules/caqti/type-calendar.nix { };
 
-        carton = callPackage ../development/ocaml-modules/carton {
-          cmdliner = cmdliner_1;
-        };
+        carton = callPackage ../development/ocaml-modules/carton { };
 
         carton-git = callPackage ../development/ocaml-modules/carton/git.nix { };
 
