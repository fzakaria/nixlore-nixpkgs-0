From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.linol: fix compatibility with yojson 3.0.0
Date: Wed, 01 Jul 2026 10:58:14 +0000
Message-ID: <535238.c4853600570@nixpkgs.nixlore.dev>
In-Reply-To: <535238@nixpkgs.nixlore.dev>
References: <535238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535238#issuecomment-4853600570
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i would prefer something more like this (drop/rename the patches):

```patch
diff --git i/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix w/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
index 957111984ea0..9821287d8e92 100644
--- i/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
+++ w/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
@@ -99,14 +99,12 @@ buildDunePackage {
   # that includes `Tuple and `Variant, constructors absent from Yojson.Safe.t
   # in yojson 3.0.0.  The lsp package aliases its own Json.t to
   # Ppx_yojson_conv_lib.Yojson.Safe.t, so the two types must match.
-  patches =
-    {
-      "1.9.0" = [ ./jsonrpc-yojson3-1.9.0.patch ];
-      "1.10.5" = [ ./jsonrpc-yojson3-1.9.0.patch ];
-      "1.18.0" = [ ./jsonrpc-yojson3-1.18.0.patch ];
-      "1.21.0" = [ ./jsonrpc-yojson3-1.21.0.patch ];
-    }
-    ."${version}" or [ ];
+  patches = lib.optionals (lib.elem version [
+    "1.9.0"
+    "1.10.5"
+    "1.18.0"
+    "1.21.0"
+  ]) [ ./jsonrpc-yojson3-1.18.0.patch ];

   inherit (params) minimalOCamlVersion;

```
