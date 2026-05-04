From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.seq: don't override meta
Date: Mon, 04 May 2026 14:13:06 +0000
Message-ID: <516521.patch.1f9ac8fbbed8@nixpkgs.nixlore.dev>
In-Reply-To: <516521@nixpkgs.nixlore.dev>
References: <516521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516521/commits/1f9ac8fbbed88208745527e4a7e91752e54d8550
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/seq/default.nix | 25 +++++++++++--------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/ocaml-modules/seq/default.nix b/pkgs/development/ocaml-modules/seq/default.nix
index 9a4a6db31ce8..a7074d16c717 100644
--- a/pkgs/development/ocaml-modules/seq/default.nix
+++ b/pkgs/development/ocaml-modules/seq/default.nix
@@ -7,18 +7,19 @@
   ocamlbuild,
 }:
 
+let
+  meta = {
+    license = lib.licenses.lgpl21;
+    maintainers = [ lib.maintainers.vbgl ];
+    homepage = "https://github.com/c-cube/seq";
+    inherit (ocaml.meta) platforms;
+  };
+
+in
 stdenv.mkDerivation (
   {
     version = "0.1";
     pname = "ocaml${ocaml.version}-seq";
-
-    meta = {
-      license = lib.licenses.lgpl21;
-      maintainers = [ lib.maintainers.vbgl ];
-      homepage = "https://github.com/c-cube/seq";
-      inherit (ocaml.meta) platforms;
-    };
-
   }
   // (
     if lib.versionOlder ocaml.version "4.07" then
@@ -40,7 +41,9 @@ stdenv.mkDerivation (
 
         createFindlibDestdir = true;
 
-        meta.description = "Compatibility package for OCaml’s standard iterator type starting from 4.07";
+        meta = meta // {
+          description = "Compatibility package for OCaml’s standard iterator type starting from 4.07";
+        };
 
       }
     else
@@ -55,7 +58,9 @@ stdenv.mkDerivation (
           cp META $out/lib/ocaml/${ocaml.version}/site-lib/seq
         '';
 
-        meta.description = "Dummy backward-compatibility package for iterators";
+        meta = {
+          description = "Dummy backward-compatibility package for iterators";
+        };
 
       }
   )
