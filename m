From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ocamlPackages.ppx_deriving_hash: 0.1.4 -> 0.1.5
Date: Sun, 06 Dec 2026 20:01:52 +0000
Message-ID: <598431.patch.6bc7f2c6e58f@nixpkgs.nixlore.dev>
In-Reply-To: <598431@nixpkgs.nixlore.dev>
References: <598431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598431/commits/6bc7f2c6e58fc651f41901a8eb87a6ecb31af811
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

assisted by codex
---
 .../ocaml-modules/ppx_deriving_hash/default.nix      | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppx_deriving_hash/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_hash/default.nix
index a3ebb1afa970..59e9993ac919 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving_hash/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving_hash/default.nix
@@ -12,8 +12,8 @@ let
   param =
     if lib.versionAtLeast ppxlib.version "0.36" then
       {
-        version = "0.1.4";
-        hash = "sha256-5EYz9DwAdFW+KmE+9B+iTpsBvHJ9sMt3Dhamgz6oLUU=";
+        version = "0.1.5";
+        hash = "sha256-zpHpRd54yzMvVb5C5buMXnW8LhP3L4LE2rTkWwmaaU8=";
       }
     else
       {
@@ -31,6 +31,14 @@ buildDunePackage (finalAttrs: {
     inherit (param) hash;
   };
 
+  # OCaml 5.5 allocates in these two polymorphic recursive list tests.
+  postPatch = lib.optionalString (lib.versionAtLeast finalAttrs.version "0.1.4") ''
+    sed -i '/"list2" >::/i #if OCAML_VERSION < (5, 5, 0) || OCAML_VERSION >= (5, 6, 0)' test/alloc.ml
+    sed -i '/"list2" >::/a #endif' test/alloc.ml
+    sed -i '/"list" >::/i #if OCAML_VERSION < (5, 5, 0) || OCAML_VERSION >= (5, 6, 0)' test/giltho/alloc.ml
+    sed -i '/"list" >::/a #endif' test/giltho/alloc.ml
+  '';
+
   propagatedBuildInputs = [
     ppxlib
     ppx_deriving
