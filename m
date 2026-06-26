From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.linol: fix compatibility with yojson 3.0.0
Date: Fri, 26 Jun 2026 10:58:57 +0000
Message-ID: <535238.c4808895366@nixpkgs.nixlore.dev>
In-Reply-To: <535238@nixpkgs.nixlore.dev>
References: <535238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535238#issuecomment-4808895366
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please properly test PR before approving

```patch
diff --git i/pkgs/top-level/ocaml-packages.nix w/pkgs/top-level/ocaml-packages.nix
index 21a127c3d041..69cb6437f60a 100644
--- i/pkgs/top-level/ocaml-packages.nix
+++ w/pkgs/top-level/ocaml-packages.nix
@@ -455,12 +455,7 @@ let

         dolmen_loop = callPackage ../development/ocaml-modules/dolmen/loop.nix { };

-        dolmen_lsp = callPackage ../development/ocaml-modules/dolmen/lsp.nix {
-          lsp = lsp.override {
-            jsonrpc = jsonrpc.override { yojson = yojson_2; };
-            ppx_yojson_conv_lib = ppx_yojson_conv_lib.override { yojson = yojson_2; };
-          };
-        };
+        dolmen_lsp = callPackage ../development/ocaml-modules/dolmen/lsp.nix { };

         dolmen_model = callPackage ../development/ocaml-modules/dolmen/model.nix { };
```
