From: "Olivier Nicole" <olivier@chnik.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ocamlPackages.linol: fix compatibility with yojson 3.0.0
Date: Thu, 25 Jun 2026 10:46:46 +0000
Message-ID: <535238.patch.7e9ab389e198@nixpkgs.nixlore.dev>
In-Reply-To: <535238@nixpkgs.nixlore.dev>
References: <535238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535238/commits/7e9ab389e198fc30bc5efb73051b0ce52f3142ac
X-GitHub-Login: OlivierNicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linol 0.11 vendors a jsonrpc library whose Json.t type includes `Tuple
and `Variant constructors that were removed from Yojson.Safe.t in
yojson 3.0.0.  Patch them out of the vendored source (they are only in
the type definition; nothing in linol's compiled code constructs them),
and remove the ppx_yojson_conv_lib.override { yojson = yojson_2; }
workaround from ocaml-packages.nix.

This avoids a duplicate-yojson link conflict in packages that combine
linol-lwt with yojson-3.0.0-dependent packages such as dream.

Assisted-by: Claude Sonnet 4.6 (Anthropic)
---
 .../ocaml-modules/linol/default.nix           |  6 ++++++
 pkgs/development/ocaml-modules/linol/eio.nix  |  2 +-
 .../ocaml-modules/linol/linol-yojson3.patch   | 20 +++++++++++++++++++
 pkgs/development/ocaml-modules/linol/lwt.nix  |  2 +-
 pkgs/top-level/ocaml-packages.nix             |  6 +-----
 5 files changed, 29 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/linol/linol-yojson3.patch

diff --git a/pkgs/development/ocaml-modules/linol/default.nix b/pkgs/development/ocaml-modules/linol/default.nix
index b478f85bcebd..8754d275e8e3 100644
--- a/pkgs/development/ocaml-modules/linol/default.nix
+++ b/pkgs/development/ocaml-modules/linol/default.nix
@@ -21,6 +21,12 @@ buildDunePackage (finalAttrs: {
     hash = "sha256-9n610J62IPUXYQ/u+WjGTtowYFKQ45wE8M7UkLdEKVM=";
   };
 
+  # linol 0.11 vendors a jsonrpc library whose Json.t type included `Tuple and
+  # `Variant, constructors removed from Yojson.Safe.t in yojson 3.0.0.  They
+  # are never constructed anywhere in the compiled code, so removing them from
+  # the type definition is safe.
+  patches = [ ./linol-yojson3.patch ];
+
   propagatedBuildInputs = [
     logs
     ppx_yojson_conv_lib
diff --git a/pkgs/development/ocaml-modules/linol/eio.nix b/pkgs/development/ocaml-modules/linol/eio.nix
index 703da109c67f..52fb055a9df3 100644
--- a/pkgs/development/ocaml-modules/linol/eio.nix
+++ b/pkgs/development/ocaml-modules/linol/eio.nix
@@ -6,7 +6,7 @@
 
 buildDunePackage {
   pname = "linol-eio";
-  inherit (linol) version src;
+  inherit (linol) version src patches;
 
   propagatedBuildInputs = [
     eio
diff --git a/pkgs/development/ocaml-modules/linol/linol-yojson3.patch b/pkgs/development/ocaml-modules/linol/linol-yojson3.patch
new file mode 100644
index 000000000000..787347cf2e45
--- /dev/null
+++ b/pkgs/development/ocaml-modules/linol/linol-yojson3.patch
@@ -0,0 +1,20 @@
+--- a/thirdparty/lsp/jsonrpc/src/import.ml
++++ b/thirdparty/lsp/jsonrpc/src/import.ml
+@@ -18,8 +18,6 @@ module Json = struct
+     | `List of t list
+     | `Null
+     | `String of string
+-    | `Tuple of t list
+-    | `Variant of string * t option
+     ]
+
+   exception Of_json of (string * t)
+--- a/thirdparty/lsp/jsonrpc/src/jsonrpc.mli
++++ b/thirdparty/lsp/jsonrpc/src/jsonrpc.mli
+@@ -10,8 +10,6 @@ module Json : sig
+     | `List of t list
+     | `Null
+     | `String of string
+-    | `Tuple of t list
+-    | `Variant of string * t option
+     ]
diff --git a/pkgs/development/ocaml-modules/linol/lwt.nix b/pkgs/development/ocaml-modules/linol/lwt.nix
index 57585e0e8c0a..2842abdd5bd3 100644
--- a/pkgs/development/ocaml-modules/linol/lwt.nix
+++ b/pkgs/development/ocaml-modules/linol/lwt.nix
@@ -6,7 +6,7 @@
 
 buildDunePackage {
   pname = "linol-lwt";
-  inherit (linol) version src;
+  inherit (linol) version src patches;
 
   propagatedBuildInputs = [
     linol
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 42b00740951d..ca3d6c334ce5 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1143,11 +1143,7 @@ let
 
         linksem = callPackage ../development/ocaml-modules/linksem { };
 
-        linol = callPackage ../development/ocaml-modules/linol {
-          ppx_yojson_conv_lib = ppx_yojson_conv_lib.override {
-            yojson = yojson_2;
-          };
-        };
+        linol = callPackage ../development/ocaml-modules/linol { };
 
         linol-eio = callPackage ../development/ocaml-modules/linol/eio.nix { };
 
