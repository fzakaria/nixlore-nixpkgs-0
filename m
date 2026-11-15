From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.ppx=5Fimport:_1.12.0_=E2=86=92_1.13.0?=
Date: Sun, 15 Nov 2026 10:38:47 +0000
Message-ID: <588541.patch.3092b6967e53@nixpkgs.nixlore.dev>
In-Reply-To: <588541@nixpkgs.nixlore.dev>
References: <588541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588541/commits/3092b6967e5349db55537f2c9de790174a53113d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ppx_import/default.nix        | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppx_import/default.nix b/pkgs/development/ocaml-modules/ppx_import/default.nix
index 4d55edb6570c..df5fba055f7e 100644
--- a/pkgs/development/ocaml-modules/ppx_import/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_import/default.nix
@@ -1,8 +1,6 @@
 {
   lib,
   fetchurl,
-  fetchpatch,
-  ocaml,
   buildDunePackage,
   ounit,
   ppx_deriving,
@@ -10,7 +8,7 @@
   ppxlib,
   version ?
     if lib.versionAtLeast ppxlib.version "0.36" then
-      "1.12.0"
+      "1.13.0"
     else if lib.versionAtLeast ppxlib.version "0.26" then
       "1.11.0"
     else if lib.versionAtLeast ppxlib.version "0.24.0" then
@@ -27,26 +25,19 @@ buildDunePackage {
     url =
       let
         dir = if lib.versionAtLeast version "1.11" then "v${version}" else "${version}";
+        ext = if lib.versionAtLeast version "1.13" then "tar.gz" else "tbz";
       in
-      "https://github.com/ocaml-ppx/ppx_import/releases/download/${dir}/ppx_import-${version}.tbz";
+      "https://github.com/ocaml-ppx/ppx_import/releases/download/${dir}/ppx_import-${version}.${ext}";
 
     hash =
       {
         "1.9.1" = "sha256-0bSY4u44Ds84XPIbcT5Vt4AG/4PkzFKMl9CDGFZyIdI=";
         "1.11.0" = "sha256-Jmfv1IkQoaTkyxoxp9FI0ChNESqCaoDsA7D4ZUbOrBo=";
-        "1.12.0" = "sha256-1vpYHFl0rEdG3hE+6BCpWmfLvdLvoEx+Jxq0DFrRdJc=";
+        "1.13.0" = "sha256-QQcbV5hAhsEkhvOFbdFSlu5kJ1jg258EBk5KvozFO2k=";
       }
       ."${version}";
   };
 
-  patches =
-    # Compatibility with OCaml 5.5
-    # See https://github.com/ocaml-ppx/ppx_import/pull/107
-    lib.optional (lib.versionAtLeast ocaml.version "5.5") (fetchpatch {
-      url = "https://github.com/ocaml-ppx/ppx_import/commit/ddff918dc86f3d336af60ea67de4a0b5373b7409.patch";
-      hash = "sha256-PenEGKPltvzJY//YoU5iNqZIYGz3vBGXZONBcwgQgjY=";
-    });
-
   propagatedBuildInputs = [
     ppxlib
   ];
