From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocaml_pcre: drop
Date: Thu, 05 Nov 2026 18:08:50 +0000
Message-ID: <583709.patch.a63af63d8142@nixpkgs.nixlore.dev>
In-Reply-To: <583709@nixpkgs.nixlore.dev>
References: <583709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583709/commits/a63af63d81423c798bfb55c1d85cf25051f47c4c
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/pcre/default.nix            | 29 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 --
 2 files changed, 31 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/pcre/default.nix

diff --git a/pkgs/development/ocaml-modules/pcre/default.nix b/pkgs/development/ocaml-modules/pcre/default.nix
deleted file mode 100644
index 792a74632fc3..000000000000
--- a/pkgs/development/ocaml-modules/pcre/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildDunePackage,
-  fetchurl,
-  pcre2,
-  dune-configurator,
-}:
-
-buildDunePackage (finalAttrs: {
-  pname = "pcre";
-  version = "8.0.5";
-
-  src = fetchurl {
-    url = "https://github.com/mmottl/pcre-ocaml/releases/download/${finalAttrs.version}/pcre-${finalAttrs.version}.tbz";
-    hash = "sha256-7ZvPiNeBdnrWp8BICv8J1YifL8UA3aDRYgoXhtTkRJA=";
-  };
-
-  buildInputs = [ dune-configurator ];
-
-  propagatedBuildInputs = [ pcre2 ];
-
-  meta = {
-    broken = true; # stuck on legacy pcre
-    homepage = "https://mmottl.github.io/pcre-ocaml";
-    description = "Efficient C-library for pattern matching with Perl-style regular expressions in OCaml";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index e7a6b034200d..726ed5d703be 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1519,8 +1519,6 @@ let
 
         ocaml_oasis = callPackage ../development/tools/ocaml/oasis { };
 
-        ocaml_pcre = callPackage ../development/ocaml-modules/pcre { };
-
         ocaml-print-intf = callPackage ../development/ocaml-modules/ocaml-print-intf { };
 
         ocaml-protoc = callPackage ../development/ocaml-modules/ocaml-protoc { };
