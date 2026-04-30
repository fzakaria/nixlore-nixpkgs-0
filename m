From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.carton-lwt: 0.7.0 -> 1.2.0
Date: Thu, 30 Apr 2026 09:08:19 +0000
Message-ID: <515014.patch.fce100473866@nixpkgs.nixlore.dev>
In-Reply-To: <515014@nixpkgs.nixlore.dev>
References: <515014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515014/commits/fce100473866125c3a0e0a831f9a0b6ea6df9825
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/carton/lwt.nix | 50 +++----------------
 1 file changed, 7 insertions(+), 43 deletions(-)

diff --git a/pkgs/development/ocaml-modules/carton/lwt.nix b/pkgs/development/ocaml-modules/carton/lwt.nix
index eacc9e195050..18ba0f091e06 100644
--- a/pkgs/development/ocaml-modules/carton/lwt.nix
+++ b/pkgs/development/ocaml-modules/carton/lwt.nix
@@ -1,64 +1,28 @@
 {
   buildDunePackage,
-  carton,
-  lwt,
-  decompress,
-  optint,
-  bigstringaf,
-  alcotest,
   alcotest-lwt,
-  cstruct,
-  fmt,
-  logs,
-  mirage-flow,
-  result,
-  rresult,
-  ke,
-  base64,
-  bos,
-  checkseum,
+  cachet-lwt,
+  carton,
   digestif,
-  fpath,
-  stdlib-shims,
-  git-binary, # pkgs.git
+  lwt,
 }:
 
 buildDunePackage {
   pname = "carton-lwt";
 
-  inherit (carton) version src postPatch;
-  duneVersion = "3";
+  inherit (carton) version src;
 
   propagatedBuildInputs = [
+    cachet-lwt
     carton
     lwt
-    decompress
-    optint
-    bigstringaf
   ];
 
-  # Tests fail with git 2.41
-  # see https://github.com/mirage/ocaml-git/issues/617
-  doCheck = false;
-  nativeCheckInputs = [
-    git-binary
-  ];
+  doCheck = true;
+
   checkInputs = [
-    alcotest
     alcotest-lwt
-    cstruct
-    fmt
-    logs
-    mirage-flow
-    result
-    rresult
-    ke
-    base64
-    bos
-    checkseum
     digestif
-    fpath
-    stdlib-shims
   ];
 
   inherit (carton) meta;
