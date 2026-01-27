From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.uutf: set pname instead of name
Date: Tue, 27 Jan 2026 22:07:18 +0000
Message-ID: <484532.patch.e12c398240c2@nixpkgs.nixlore.dev>
In-Reply-To: <484532@nixpkgs.nixlore.dev>
References: <484532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484532/commits/e12c398240c251ff35285ee643259ac245226186
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/uutf/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/uutf/default.nix b/pkgs/development/ocaml-modules/uutf/default.nix
index 86ce05644618..8c3c333c96a6 100644
--- a/pkgs/development/ocaml-modules/uutf/default.nix
+++ b/pkgs/development/ocaml-modules/uutf/default.nix
@@ -17,8 +17,9 @@
       throw "uutf is not available with OCaml ${ocaml.version}",
 }:
 
-stdenv.mkDerivation {
-  name = "ocaml${ocaml.version}-uutf-${version}";
+stdenv.mkDerivation (finalAttrs: {
+  name = "ocaml${ocaml.version}-${finalAttrs.pname}-${finalAttrs.version}";
+  pname = "uutf";
   inherit version;
 
   src = fetchurl {
@@ -56,4 +57,4 @@ stdenv.mkDerivation {
     mainProgram = "utftrip";
     inherit (ocaml.meta) platforms;
   };
-}
+})
