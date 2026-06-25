From: "Olivier Nicole" <olivier@chnik.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ocamlPackages.{lsp, dolmen_lsp}: bump yojson dependency to 3.0.0
Date: Thu, 25 Jun 2026 10:46:48 +0000
Message-ID: <535238.patch.b2552e5ca07d@nixpkgs.nixlore.dev>
In-Reply-To: <535238@nixpkgs.nixlore.dev>
References: <535238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535238/commits/b2552e5ca07d39146b912cf1a48a4b3c0a5d1715
X-GitHub-Login: OlivierNicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yifei Sun <ysun@hey.com>
---
 .../ocaml-lsp/jsonrpc-yojson3-1.18.0.patch    | 22 +++++++++++++++++++
 .../ocaml-lsp/jsonrpc-yojson3-1.21.0.patch    | 22 +++++++++++++++++++
 .../ocaml-lsp/jsonrpc-yojson3-1.9.0.patch     | 22 +++++++++++++++++++
 .../ocaml-modules/ocaml-lsp/jsonrpc.nix       | 13 +++++++++++
 .../ocaml-modules/ocaml-lsp/lsp.nix           | 11 +++++++---
 pkgs/top-level/ocaml-packages.nix             |  7 +-----
 6 files changed, 88 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.18.0.patch
 create mode 100644 pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.21.0.patch
 create mode 100644 pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.9.0.patch

diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.18.0.patch b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.18.0.patch
new file mode 100644
index 000000000000..c938cdc0f87e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.18.0.patch
@@ -0,0 +1,22 @@
+--- a/jsonrpc/src/import.ml
++++ b/jsonrpc/src/import.ml
+@@ -17,8 +17,6 @@ module Json = struct
+     | `List of t list
+     | `Null
+     | `String of string
+-    | `Tuple of t list
+-    | `Variant of string * t option
+     ]
+
+   exception Of_json of (string * t)
+--- a/jsonrpc/src/jsonrpc.mli
++++ b/jsonrpc/src/jsonrpc.mli
+@@ -10,8 +10,6 @@ module Json : sig
+     | `List of t list
+     | `Null
+     | `String of string
+-    | `Tuple of t list
+-    | `Variant of string * t option
+     ]
+
+   (** Raised when conversions from json fail *)
diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.21.0.patch b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.21.0.patch
new file mode 100644
index 000000000000..d32e13baacc2
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.21.0.patch
@@ -0,0 +1,22 @@
+--- a/jsonrpc/src/import.ml
++++ b/jsonrpc/src/import.ml
+@@ -18,8 +18,6 @@ module Json = struct
+     | `List of t list
+     | `Null
+     | `String of string
+-    | `Tuple of t list
+-    | `Variant of string * t option
+     ]
+
+   exception Of_json of (string * t)
+--- a/jsonrpc/src/jsonrpc.mli
++++ b/jsonrpc/src/jsonrpc.mli
+@@ -10,8 +10,6 @@ module Json : sig
+     | `List of t list
+     | `Null
+     | `String of string
+-    | `Tuple of t list
+-    | `Variant of string * t option
+     ]
+
+   (** Raised when conversions from json fail *)
diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.9.0.patch b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.9.0.patch
new file mode 100644
index 000000000000..6117f5f480e8
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc-yojson3-1.9.0.patch
@@ -0,0 +1,22 @@
+--- a/jsonrpc/src/import.ml
++++ b/jsonrpc/src/import.ml
+@@ -15,8 +15,6 @@ module Json = struct
+     | `List of t list
+     | `Null
+     | `String of string
+-    | `Tuple of t list
+-    | `Variant of string * t option
+     ]
+
+   exception Of_json of (string * t)
+--- a/jsonrpc/src/jsonrpc.mli
++++ b/jsonrpc/src/jsonrpc.mli
+@@ -10,8 +10,6 @@ module Json : sig
+     | `List of t list
+     | `Null
+     | `String of string
+-    | `Tuple of t list
+-    | `Variant of string * t option
+     ]
+
+   (** Raised when conversions from json fail *)
diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
index de8d03343690..85451be44178 100644
--- a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
+++ b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
@@ -107,6 +107,19 @@ buildDunePackage {
     inherit (params) sha256;
   };
 
+  # These jsonrpc versions define Json.t as a standalone polymorphic variant
+  # that includes `Tuple and `Variant, constructors absent from Yojson.Safe.t
+  # in yojson 3.0.0.  The lsp package aliases its own Json.t to
+  # Ppx_yojson_conv_lib.Yojson.Safe.t, so the two types must match.
+  patches =
+    {
+      "1.9.0" = [ ./jsonrpc-yojson3-1.9.0.patch ];
+      "1.10.5" = [ ./jsonrpc-yojson3-1.9.0.patch ];
+      "1.18.0" = [ ./jsonrpc-yojson3-1.18.0.patch ];
+      "1.21.0" = [ ./jsonrpc-yojson3-1.21.0.patch ];
+    }
+    ."${version}" or [ ];
+
   inherit (params) minimalOCamlVersion;
 
   buildInputs =
diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix b/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
index 660c4ff90b7a..3a1e0708ca4a 100644
--- a/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
+++ b/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
@@ -47,6 +47,11 @@ let
   jsonrpc_v = jsonrpc.override {
     inherit version;
   };
+  ppx_yojson_conv_lib_v =
+    if lib.versionAtLeast version "1.17.0" then
+      ppx_yojson_conv_lib
+    else
+      ppx_yojson_conv_lib.override { yojson = yojson_2; };
 in
 buildDunePackage {
   pname = "lsp";
@@ -134,7 +139,7 @@ buildDunePackage {
     else if lib.versionAtLeast version "1.14.0" then
       [
         jsonrpc
-        (ppx_yojson_conv_lib.override { yojson = yojson_2; })
+        ppx_yojson_conv_lib_v
         uutf
       ]
     else if lib.versionAtLeast version "1.10.0" then
@@ -142,7 +147,7 @@ buildDunePackage {
         dyn
         jsonrpc
         ordering
-        (ppx_yojson_conv_lib.override { yojson = yojson_2; })
+        ppx_yojson_conv_lib_v
         stdune
         uutf
       ]
@@ -151,7 +156,7 @@ buildDunePackage {
         csexp
         jsonrpc
         (pp.override { version = "1.2.0"; })
-        (ppx_yojson_conv_lib.override { yojson = yojson_2; })
+        ppx_yojson_conv_lib_v
         result
         uutf
       ]
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index ca3d6c334ce5..1df50e545057 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -469,12 +469,7 @@ let
 
         dolmen_loop = callPackage ../development/ocaml-modules/dolmen/loop.nix { };
 
-        dolmen_lsp = callPackage ../development/ocaml-modules/dolmen/lsp.nix {
-          lsp = lsp.override {
-            jsonrpc = jsonrpc.override { yojson = yojson_2; };
-            ppx_yojson_conv_lib = ppx_yojson_conv_lib.override { yojson = yojson_2; };
-          };
-        };
+        dolmen_lsp = callPackage ../development/ocaml-modules/dolmen/lsp.nix { };
 
         dolmen_model = callPackage ../development/ocaml-modules/dolmen/model.nix { };
 
