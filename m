From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocaml_cairo: set pname instead of name
Date: Tue, 27 Jan 2026 22:08:39 +0000
Message-ID: <484540.patch.24a778155c39@nixpkgs.nixlore.dev>
In-Reply-To: <484540@nixpkgs.nixlore.dev>
References: <484540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484540/commits/24a778155c399cc9133958bd6bf9c309d1f66a4b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocaml-cairo/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-cairo/default.nix b/pkgs/development/ocaml-modules/ocaml-cairo/default.nix
index 6a5a696aa20e..beaea2284c37 100644
--- a/pkgs/development/ocaml-modules/ocaml-cairo/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-cairo/default.nix
@@ -17,15 +17,13 @@
   pango,
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
+  name = "ocaml${ocaml.version}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "ocaml-cairo";
-in
-stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
   version = "1.2.0";
 
   src = fetchurl {
-    url = "http://cgit.freedesktop.org/cairo-ocaml/snapshot/cairo-ocaml-${version}.zip";
+    url = "http://cgit.freedesktop.org/cairo-ocaml/snapshot/cairo-ocaml-${finalAttrs.version}.zip";
     sha256 = "0l4p9bp6kclr570mxma8wafibr1g5fsjj8h10yr4b507g0hmlh0l";
   };
 
@@ -75,4 +73,4 @@ stdenv.mkDerivation rec {
     broken = lib.versionAtLeast ocaml.version "4.06";
     inherit (ocaml.meta) platforms;
   };
-}
+})
