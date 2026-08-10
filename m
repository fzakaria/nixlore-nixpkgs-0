From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_deriving_variant_string: disable tests with OCaml < 4.12
Date: Mon, 10 Aug 2026 07:27:40 +0000
Message-ID: <551028.patch.4348e45a8dd0@nixpkgs.nixlore.dev>
In-Reply-To: <551028@nixpkgs.nixlore.dev>
References: <551028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551028/commits/4348e45a8dd0cdc1997524f60e0e988711066d18
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ppx_deriving_variant_string/default.nix      | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ppx_deriving_variant_string/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_variant_string/default.nix
index 59ac33fbfa35..40bca0d6ead7 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving_variant_string/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving_variant_string/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchurl,
+  ocaml,
   buildDunePackage,
   ppxlib,
   ounit2,
@@ -19,7 +20,7 @@ buildDunePackage (finalAttrs: {
     ppxlib
   ];
 
-  doCheck = true;
+  doCheck = lib.versionAtLeast ocaml.version "4.12";
   checkInputs = [
     ounit2
   ];
