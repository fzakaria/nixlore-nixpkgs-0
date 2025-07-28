From: "katrinafyi" <39479354+katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_deriving: propagate `ppxlib` dependency
Date: Mon, 28 Jul 2025 06:21:23 +0000
Message-ID: <429003.patch.0f244528ca3e@nixpkgs.nixlore.dev>
In-Reply-To: <429003@nixpkgs.nixlore.dev>
References: <429003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429003/commits/0f244528ca3e7ba0ce589bc6f89dc4c1810dc746
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixes an error when using `ppx_deriving` in a downstream project.

```
ocaml5.3.0-basil_lsp> File "/nix/store/x-ocaml5.3.0-ppx_deriving-6.0.3/lib/ocaml/5.3.0/site-lib/ppx_deriving/META", line 1, characters 0-0:
ocaml5.3.0-basil_lsp> Error: Library "ppxlib.ast" not found.
ocaml5.3.0-basil_lsp> -> required by library "ppx_deriving.show" in
ocaml5.3.0-basil_lsp>    /nix/store/x-ocaml5.3.0-ppx_deriving-6.0.3/lib/ocaml/5.3.0/site-lib/ppx_deriving/show
```
---
 pkgs/development/ocaml-modules/ppx_deriving/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ppx_deriving/default.nix b/pkgs/development/ocaml-modules/ppx_deriving/default.nix
index f1b1828afa98..36f41d0bcccd 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving/default.nix
@@ -47,12 +47,12 @@ buildDunePackage rec {
   nativeBuildInputs = [ cppo ];
   buildInputs = [
     findlib
-    ppxlib
   ];
   propagatedBuildInputs =
     lib.optional (lib.versionOlder version "5.2") ocaml-migrate-parsetree
     ++ [
       ppx_derivers
+      ppxlib
     ]
     ++ lib.optional (lib.versionOlder version "6.0") result;
 
