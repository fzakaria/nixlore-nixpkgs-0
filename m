From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ocamlPackages.ladspa: small cleaning
Date: Thu, 27 Nov 2025 10:03:29 +0000
Message-ID: <465553.patch.e13c2bfbadb4@nixpkgs.nixlore.dev>
In-Reply-To: <465553@nixpkgs.nixlore.dev>
References: <465553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465553/commits/e13c2bfbadb4fd716038ed57b025f2615fce5b7c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e4bea0f1c3e11990bdb7d8ad929fb30efc83dbdb)
---
 .../development/ocaml-modules/ladspa/default.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ladspa/default.nix b/pkgs/development/ocaml-modules/ladspa/default.nix
index 7ff7a0311356..2abd00b92f29 100644
--- a/pkgs/development/ocaml-modules/ladspa/default.nix
+++ b/pkgs/development/ocaml-modules/ladspa/default.nix
@@ -6,26 +6,24 @@
   ladspaH,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "ladspa";
   version = "0.2.2";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-ladspa";
-    rev = "v${version}";
-    sha256 = "1y83infjaz9apzyvaaqw331zqdysmn3bpidfab061v3bczv4jzbz";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-f31J9mdr7GDAUq7Fu4at2jf8wxgcK7X9vyp9JZ2NA/k=";
   };
 
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ ladspaH ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/savonet/ocaml-alsa";
     description = "Bindings for the LADSPA API which provides audio effects";
-    license = licenses.lgpl21Only;
-    maintainers = with maintainers; [ dandellion ];
+    license = lib.licenses.lgpl21Only;
+    maintainers = [ lib.maintainers.dandellion ];
   };
-}
+})
