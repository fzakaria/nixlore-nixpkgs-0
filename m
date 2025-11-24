From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.graphics:_5.1.2_=E2=86=92_5.2.0?=
Date: Mon, 24 Nov 2025 20:30:55 +0000
Message-ID: <464693.patch.7641c499ec84@nixpkgs.nixlore.dev>
In-Reply-To: <464693@nixpkgs.nixlore.dev>
References: <464693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464693/commits/7641c499ec84ae2b82a255d47c5bace27714677a
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/graphics/default.nix        | 25 +++++++++++--------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/ocaml-modules/graphics/default.nix b/pkgs/development/ocaml-modules/graphics/default.nix
index eab2c1b12ee6..f95f2bef0b11 100644
--- a/pkgs/development/ocaml-modules/graphics/default.nix
+++ b/pkgs/development/ocaml-modules/graphics/default.nix
@@ -1,29 +1,32 @@
 {
   lib,
-  fetchurl,
+  fetchFromGitHub,
   buildDunePackage,
   dune-configurator,
   libX11,
+  libXft,
 }:
 
-buildDunePackage rec {
-
+buildDunePackage (finalAttrs: {
   pname = "graphics";
-  version = "5.1.2";
-
-  useDune2 = true;
+  version = "5.2.0";
 
-  src = fetchurl {
-    url = "https://github.com/ocaml/graphics/releases/download/${version}/graphics-${version}.tbz";
-    sha256 = "sha256-QA/YHSPxy0FGuWl5NCwkeXHdVPWHn/0vgOx80CEuMtQ=";
+  src = fetchFromGitHub {
+    owner = "ocaml";
+    repo = "graphics";
+    tag = finalAttrs.version;
+    hash = "sha256-0lpeZW1U//J5lH04x2ReBeug4s79KCyb5QYaiVgcBZI=";
   };
 
   buildInputs = [ dune-configurator ];
-  propagatedBuildInputs = [ libX11 ];
+  propagatedBuildInputs = [
+    libX11
+    libXft
+  ];
 
   meta = {
     homepage = "https://github.com/ocaml/graphics";
     description = "Set of portable drawing primitives";
     license = lib.licenses.lgpl2;
   };
-}
+})
