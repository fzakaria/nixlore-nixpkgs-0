From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.ocaml=5Fpcre:_8.0.4_=E2=86=92_8.0.5?=
Date: Thu, 04 Dec 2025 04:31:23 +0000
Message-ID: <467722.patch.8ab12d5f86ab@nixpkgs.nixlore.dev>
In-Reply-To: <467722@nixpkgs.nixlore.dev>
References: <467722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467722/commits/8ab12d5f86aba2619fbabf23e060a1686c0de901
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8b075ebb4692b8dac9af12c98db4016c5ea4854)
---
 .../ocaml-modules/pcre/default.nix            | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pcre/default.nix b/pkgs/development/ocaml-modules/pcre/default.nix
index cf0a68ef576a..b5c6020c5947 100644
--- a/pkgs/development/ocaml-modules/pcre/default.nix
+++ b/pkgs/development/ocaml-modules/pcre/default.nix
@@ -6,29 +6,25 @@
   dune-configurator,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "pcre";
-  version = "8.0.4";
-
-  useDune2 = true;
-
-  minimalOCamlVersion = "4.12";
+  version = "8.0.5";
 
   src = fetchurl {
-    url = "https://github.com/mmottl/pcre-ocaml/releases/download/${version}/pcre-${version}.tbz";
-    sha256 = "sha256-CIoy3Co4YnVZ5AkEjkUarqV0u08ZAqU0IQsaL1SnuCA=";
+    url = "https://github.com/mmottl/pcre-ocaml/releases/download/${finalAttrs.version}/pcre-${finalAttrs.version}.tbz";
+    hash = "sha256-7ZvPiNeBdnrWp8BICv8J1YifL8UA3aDRYgoXhtTkRJA=";
   };
 
   buildInputs = [ dune-configurator ];
 
   propagatedBuildInputs = [ pcre ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://mmottl.github.io/pcre-ocaml";
     description = "Efficient C-library for pattern matching with Perl-style regular expressions in OCaml";
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [
       vbmithr
     ];
   };
-}
+})
