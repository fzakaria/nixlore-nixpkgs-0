From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocamlPackages.melange-json: Remove dependencies that are only needed by melange-json-native
Date: Tue, 22 Jul 2025 15:46:54 +0000
Message-ID: <427482.patch.09d44b510baf@nixpkgs.nixlore.dev>
In-Reply-To: <427482@nixpkgs.nixlore.dev>
References: <427482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427482/commits/09d44b510baf1a80556d3ec24d1a236d20dcedc5
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/melange-json/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/melange-json/default.nix b/pkgs/development/ocaml-modules/melange-json/default.nix
index 32b910b16d50..aa4df6c9ca33 100644
--- a/pkgs/development/ocaml-modules/melange-json/default.nix
+++ b/pkgs/development/ocaml-modules/melange-json/default.nix
@@ -18,11 +18,7 @@ buildDunePackage rec {
   };
 
   nativeBuildInputs = [ melange ];
-  buildInputs = [
-    melange
-    yojson
-    ppxlib
-  ];
+  propagatedBuildInputs = [ melange ];
   doCheck = false; # Fails due to missing "melange-jest", which in turn fails in command "npx jest"
   meta = {
     description = "Compositional JSON encode/decode library and PPX for Melange and OCaml";
