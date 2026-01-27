From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.vg: set pname and version instead of name
Date: Tue, 27 Jan 2026 22:07:31 +0000
Message-ID: <484533.patch.af85242e1bd9@nixpkgs.nixlore.dev>
In-Reply-To: <484533@nixpkgs.nixlore.dev>
References: <484533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484533/commits/af85242e1bd93ca8af27bf755c0a6e07f867cf12
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/vg/default.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/vg/default.nix b/pkgs/development/ocaml-modules/vg/default.nix
index 8f7dce667f8e..508e4055200f 100644
--- a/pkgs/development/ocaml-modules/vg/default.nix
+++ b/pkgs/development/ocaml-modules/vg/default.nix
@@ -17,17 +17,14 @@
 
 let
   inherit (lib) optionals versionOlder;
-
+in
+stdenv.mkDerivation (finalAttrs: {
+  name = "ocaml${ocaml.version}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "vg";
   version = "0.9.5";
-  webpage = "https://erratique.ch/software/${pname}";
-in
-stdenv.mkDerivation {
-
-  name = "ocaml${ocaml.version}-${pname}-${version}";
 
   src = fetchurl {
-    url = "${webpage}/releases/${pname}-${version}.tbz";
+    url = "https://erratique.ch/software/vg/releases/vg-${finalAttrs.version}.tbz";
     hash = "sha256-qcTtvIfSUwzpUZDspL+54UTNvWY6u3BTvfGWF6c0Jvw=";
   };
 
@@ -71,11 +68,11 @@ stdenv.mkDerivation {
       Renderers for PDF, SVG and the HTML canvas are distributed with the
       module. An API allows to implement new renderers.
     '';
-    homepage = webpage;
+    homepage = "https://erratique.ch/software/vg";
     license = lib.licenses.isc;
     maintainers = [ lib.maintainers.jirkamarsik ];
     mainProgram = "vecho";
     inherit (ocaml.meta) platforms;
     broken = versionOlder ocaml.version "4.14";
   };
-}
+})
