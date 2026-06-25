From: "Olivier Nicole" <olivier@chnik.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ocamlPackages.jsonrpc: Use a single patch rather than 4
Date: Thu, 25 Jun 2026 10:46:50 +0000
Message-ID: <535238.patch.8caddb4e9204@nixpkgs.nixlore.dev>
In-Reply-To: <535238@nixpkgs.nixlore.dev>
References: <535238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535238/commits/8caddb4e9204bfc3a916556ad8d765a1da42427c
X-GitHub-Login: OlivierNicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yifei Sun <ysun@hey.com>
---
 .../ocaml-lsp/jsonrpc-yojson3-1.18.0.patch    | 22 -----------------
 .../ocaml-lsp/jsonrpc-yojson3-1.21.0.patch    | 22 -----------------
 .../ocaml-lsp/jsonrpc-yojson3-1.9.0.patch     | 22 -----------------
 .../ocaml-modules/ocaml-lsp/jsonrpc.nix       | 24 ++++++++++++-------
 4 files changed, 16 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.18.0.patch
 delete mode 100644 pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.21.0.patch
 delete mode 100644 pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.9.0.patch

diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.18.0.patch b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.18.0.patch
deleted file mode 100644
index c938cdc0f87e..000000000000
--- a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.18.0.patch
+++ /dev/null
@@ -1,22 +0,0 @@
---- a/jsonrpc/src/import.ml
-+++ b/jsonrpc/src/import.ml
-@@ -17,8 +17,6 @@ module Json = struct
-     | `List of t list
-     | `Null
-     | `String of string
--    | `Tuple of t list
--    | `Variant of string * t option
-     ]
-
-   exception Of_json of (string * t)
---- a/jsonrpc/src/jsonrpc.mli
-+++ b/jsonrpc/src/jsonrpc.mli
-@@ -10,8 +10,6 @@ module Json : sig
-     | `List of t list
-     | `Null
-     | `String of string
--    | `Tuple of t list
--    | `Variant of string * t option
-     ]
-
-   (** Raised when conversions from json fail *)
diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.21.0.patch b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.21.0.patch
deleted file mode 100644
index d32e13baacc2..000000000000
--- a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.21.0.patch
+++ /dev/null
@@ -1,22 +0,0 @@
---- a/jsonrpc/src/import.ml
-+++ b/jsonrpc/src/import.ml
-@@ -18,8 +18,6 @@ module Json = struct
-     | `List of t list
-     | `Null
-     | `String of string
--    | `Tuple of t list
--    | `Variant of string * t option
-     ]
-
-   exception Of_json of (string * t)
---- a/jsonrpc/src/jsonrpc.mli
-+++ b/jsonrpc/src/jsonrpc.mli
-@@ -10,8 +10,6 @@ module Json : sig
-     | `List of t list
-     | `Null
-     | `String of string
--    | `Tuple of t list
--    | `Variant of string * t option
-     ]
-
-   (** Raised when conversions from json fail *)
diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.9.0.patch b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.9.0.patch
deleted file mode 100644
index 6117f5f480e8..000000000000
--- a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.9.0.patch
+++ /dev/null
@@ -1,22 +0,0 @@
---- a/jsonrpc/src/import.ml
-+++ b/jsonrpc/src/import.ml
-@@ -15,8 +15,6 @@ module Json = struct
-     | `List of t list
-     | `Null
-     | `String of string
--    | `Tuple of t list
--    | `Variant of string * t option
-     ]
-
-   exception Of_json of (string * t)
---- a/jsonrpc/src/jsonrpc.mli
-+++ b/jsonrpc/src/jsonrpc.mli
-@@ -10,8 +10,6 @@ module Json : sig
-     | `List of t list
-     | `Null
-     | `String of string
--    | `Tuple of t list
--    | `Variant of string * t option
-     ]
-
-   (** Raised when conversions from json fail *)
diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
index 85451be44178..f5020bba3a2d 100644
--- a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
+++ b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
@@ -6,6 +6,7 @@
   yojson,
   result,
   fetchurl,
+  fetchpatch2,
   lib,
   ocaml,
   version ?
@@ -112,13 +113,20 @@ buildDunePackage {
   # in yojson 3.0.0.  The lsp package aliases its own Json.t to
   # Ppx_yojson_conv_lib.Yojson.Safe.t, so the two types must match.
   patches =
-    {
-      "1.9.0" = [ ./jsonrpc-yojson3-1.9.0.patch ];
-      "1.10.5" = [ ./jsonrpc-yojson3-1.9.0.patch ];
-      "1.18.0" = [ ./jsonrpc-yojson3-1.18.0.patch ];
-      "1.21.0" = [ ./jsonrpc-yojson3-1.21.0.patch ];
-    }
-    ."${version}" or [ ];
+    lib.optionals
+      (lib.elem version [
+        "1.17.0"
+        "1.18.0"
+        "1.21.0"
+        "1.22.0"
+      ])
+      [
+        (fetchpatch2 {
+          url = "https://github.com/ocaml/ocaml-lsp/commit/ce94e15c1afcef409a07f9feb99029b4a762eaa3.patch?full_index=1";
+          includes = [ "jsonrpc/src/*" ];
+          hash = "sha256-HUClUbFYwRvhELbJ5g8DYlxPIaHb0NTc7WSLlfuqkSk=";
+        })
+      ];
 
   inherit (params) minimalOCamlVersion;
 
@@ -133,7 +141,7 @@ buildDunePackage {
       ];
 
   propagatedBuildInputs =
-    if lib.versionAtLeast version "1.23.1" then
+    if lib.versionAtLeast version "1.17.0" then
       [ yojson ]
     else if lib.versionAtLeast version "1.7.0" then
       [ ]
