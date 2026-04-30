From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.omd: 1.3.2 -> 2.0.0.alpha4
Date: Thu, 30 Apr 2026 09:15:35 +0000
Message-ID: <515015.patch.d80b27ea6728@nixpkgs.nixlore.dev>
In-Reply-To: <515015@nixpkgs.nixlore.dev>
References: <515015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515015/commits/d80b27ea67280812d62e3ac0bb1bdfefbaa5c6a4
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/omd/default.nix | 43 +++++++++++++------
 1 file changed, 31 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/ocaml-modules/omd/default.nix b/pkgs/development/ocaml-modules/omd/default.nix
index cb0697188eb4..3f46e4538c4e 100644
--- a/pkgs/development/ocaml-modules/omd/default.nix
+++ b/pkgs/development/ocaml-modules/omd/default.nix
@@ -1,29 +1,48 @@
 {
   lib,
   buildDunePackage,
-  fetchurl,
+  fetchFromGitHub,
+  dune-build-info,
+  ppx_expect,
+  uucp,
+  uunf,
+  uutf,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "omd";
-  version = "1.3.2";
+  version = "2.0.0.alpha4";
 
-  minimalOCamlVersion = "4.03";
+  minimalOCamlVersion = "4.13";
 
-  src = fetchurl {
-    url = "https://github.com/ocaml/omd/releases/download/${version}/omd-${version}.tbz";
-    sha256 = "sha256-YCPhZCYx8I9njrVyWCCHnte7Wj/+53fN7evCjB+F+ts=";
+  src = fetchFromGitHub {
+    owner = "ocaml-community";
+    repo = "omd";
+    tag = finalAttrs.version;
+    hash = "sha256-5eZitDaNKSkLOsyPf5g5v9wdZZ3iVQGu8Ot4FHZZ3AI=";
   };
 
-  preBuild = ''
-    substituteInPlace src/dune --replace "bytes)" ")"
-  '';
+  buildInputs = [
+    dune-build-info
+  ];
+
+  propagatedBuildInputs = [
+    uucp
+    uunf
+    uutf
+  ];
+
+  doCheck = true;
+
+  checkInputs = [
+    ppx_expect
+  ];
 
   meta = {
     description = "Extensible Markdown library and tool in OCaml";
-    homepage = "https://github.com/ocaml/omd";
+    homepage = "https://github.com/ocaml-community/omd";
     license = lib.licenses.isc;
     maintainers = [ lib.maintainers.vbgl ];
     mainProgram = "omd";
   };
-}
+})
