From: "Arthur Azevedo de Amorim" <arthur.aa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages_8_20.coq-elpi: 2.6.0 -> 2.2.0
Date: Wed, 15 Apr 2026 17:48:27 +0000
Message-ID: <510373.patch.4cf17f460f84@nixpkgs.nixlore.dev>
In-Reply-To: <510373@nixpkgs.nixlore.dev>
References: <510373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510373/commits/4cf17f460f84a2fb676efa93661cc6be37715a31
X-GitHub-Login: arthuraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin coqPackages_8_20.coq-elpi to the 2024-07-01 to 2025-05-01 era
default (2.2.0 with elpi 1.19.2) to work around a build failure on
aarch64.

ocamlPackages.elpi-2.0.7's menhir-generated grammar.ml overflows
OCaml 4.14.3's aarch64 conditional-branch range, so the elpi 2.0.7
that coqPackages_8_20.coq-elpi has pulled in since
952c7177e0aef7eb15d2cf196d2c3527d27c44a4 ("coqPackages.hierarchy-
builder: 1.8.1 -> 1.9.1", 2025-05-01) is unbuildable from source on
aarch64-linux and aarch64-darwin with the current ocamlPackages_4_14.
Adjacent elpi versions (1.18.x, 3.6.x) build fine, confirming the
issue is specific to the 2.0.7 grammar.

The 2.2.0/1.19.2 pair was the previous master default for Coq 8.20
(introduced in 383e9b5696798029f18360701c6d3fb3e673b918, "coq-elpi:
2.0.1 -> 2.2.0"), so this is a historically validated combination.
However, naively restoring it no longer builds: coq-elpi >= 2.2.0
propagates ocamlPackages.ppx_optcomp (ppxlib 0.34.0, the current
coq.ocamlPackages default) while elpi < 2.0.7 propagates
ocamlPackages.ppx_deriving_0_33 (hard-pinned to ppxlib 0.33.0 by
pkgs/top-level/ocaml-packages.nix:571).  findlib's conflict detector
then refuses the duplicate ppxlib META and the build fails before
the coq-elpi compilation phase ("Conflicting ocaml packages
detected").  Override the elpi instance used by coq-elpi to swap
ppx_deriving_0_33 for the unified ppx_deriving; the override is
scoped to the coq-elpi closure so ocamlPackages.elpi is unaffected,
and ppx_deriving 6.x's user-facing API is compatible with elpi
1.19.2's ppx attributes.

Other Coq versions are unaffected; 9.0/9.1 still go through the
rocqPackages.rocq-elpi shim.

Verified: coqPackages_8_20.coq-elpi builds from source on
x86_64-linux with elpi 1.19.2 and ppx_optcomp 0.16.0 in the
propagated closure.
---
 pkgs/development/coq-modules/coq-elpi/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
index b0134851418b..2a5d7da1e558 100644
--- a/pkgs/development/coq-modules/coq-elpi/default.nix
+++ b/pkgs/development/coq-modules/coq-elpi/default.nix
@@ -20,7 +20,7 @@ let
         in
         with lib.versions;
         lib.switch coq.coq-version [
-          (case (range "8.20" "8.20") "2.0.7")
+          (case (range "8.20" "8.20") "1.19.2")
           (case (range "8.18" "8.19") "1.18.1")
           (case (range "8.16" "8.17") "1.17.0")
           (case "8.15" "1.15.0")
@@ -29,7 +29,10 @@ let
           (case "8.11" "1.11.4")
         ] coq.ocamlPackages.elpi.version
       );
-  elpi = coq.ocamlPackages.elpi.override { version = default-elpi-version; };
+  elpi = coq.ocamlPackages.elpi.override {
+    version = default-elpi-version;
+    ppx_deriving_0_33 = coq.ocamlPackages.ppx_deriving;
+  };
   propagatedBuildInputs_wo_elpi = [
     coq.ocamlPackages.findlib
   ];
@@ -44,7 +47,7 @@ let
       in
       with lib.versions;
       lib.switch coq.coq-version [
-        (case (range "8.20" "8.20") "2.6.0")
+        (case (range "8.20" "8.20") "2.2.0")
         (case (range "8.20" "8.20") "2.5.2")
         (case "8.19" "2.0.1")
         (case "8.18" "2.0.0")
