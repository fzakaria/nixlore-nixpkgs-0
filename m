From: "Olivier Nicole" <olivier@chnik.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ocamlPackages.linol: fix compatibility with yojson 3.0.0
Date: Thu, 25 Jun 2026 10:46:47 +0000
Message-ID: <535238.patch.9adb4ab43899@nixpkgs.nixlore.dev>
In-Reply-To: <535238@nixpkgs.nixlore.dev>
References: <535238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535238/commits/9adb4ab43899f44610d6a99e0f4ef3b42809c064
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

Co-authored-by: Yifei Sun <ysun@hey.com>
Assisted-by: Claude Sonnet 4.6 (Anthropic)
---
 .../ocaml-modules/linol/default.nix           | 13 +++++++-----
 .../ocaml-modules/linol/linol-yojson3.patch   | 20 -------------------
 2 files changed, 8 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/linol/linol-yojson3.patch

diff --git a/pkgs/development/ocaml-modules/linol/default.nix b/pkgs/development/ocaml-modules/linol/default.nix
index 8754d275e8e3..fff22bef8fd1 100644
--- a/pkgs/development/ocaml-modules/linol/default.nix
+++ b/pkgs/development/ocaml-modules/linol/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   buildDunePackage,
   logs,
   ppx_yojson_conv_lib,
@@ -21,11 +22,13 @@ buildDunePackage (finalAttrs: {
     hash = "sha256-9n610J62IPUXYQ/u+WjGTtowYFKQ45wE8M7UkLdEKVM=";
   };
 
-  # linol 0.11 vendors a jsonrpc library whose Json.t type included `Tuple and
-  # `Variant, constructors removed from Yojson.Safe.t in yojson 3.0.0.  They
-  # are never constructed anywhere in the compiled code, so removing them from
-  # the type definition is safe.
-  patches = [ ./linol-yojson3.patch ];
+  # backport yojson 3 support merged after v0.11
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/c-cube/linol/commit/cf50e29c358ece3a417cb47bf7d17b06b6219d65.patch?full_index=1";
+      hash = "sha256-oguHTX20Jr7IatCN1mQZ1JfuX1bN1Fz7trJb8yyNzZM=";
+    })
+  ];
 
   propagatedBuildInputs = [
     logs
diff --git a/pkgs/development/ocaml-modules/linol/linol-yojson3.patch b/pkgs/development/ocaml-modules/linol/linol-yojson3.patch
deleted file mode 100644
index 787347cf2e45..000000000000
--- a/pkgs/development/ocaml-modules/linol/linol-yojson3.patch
+++ /dev/null
@@ -1,20 +0,0 @@
---- a/thirdparty/lsp/jsonrpc/src/import.ml
-+++ b/thirdparty/lsp/jsonrpc/src/import.ml
-@@ -18,8 +18,6 @@ module Json = struct
-     | `List of t list
-     | `Null
-     | `String of string
--    | `Tuple of t list
--    | `Variant of string * t option
-     ]
-
-   exception Of_json of (string * t)
---- a/thirdparty/lsp/jsonrpc/src/jsonrpc.mli
-+++ b/thirdparty/lsp/jsonrpc/src/jsonrpc.mli
-@@ -10,8 +10,6 @@ module Json : sig
-     | `List of t list
-     | `Null
-     | `String of string
--    | `Tuple of t list
--    | `Variant of string * t option
-     ]
