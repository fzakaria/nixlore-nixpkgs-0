From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.melange-json: Add comment about why we currently disable doCheck
Date: Tue, 22 Jul 2025 15:46:53 +0000
Message-ID: <427482.patch.063ae3afff9a@nixpkgs.nixlore.dev>
In-Reply-To: <427482@nixpkgs.nixlore.dev>
References: <427482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427482/commits/063ae3afff9abb22b4bfbf22da017f0731035957
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/melange-json/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/melange-json/default.nix b/pkgs/development/ocaml-modules/melange-json/default.nix
index 140eb0029576..32b910b16d50 100644
--- a/pkgs/development/ocaml-modules/melange-json/default.nix
+++ b/pkgs/development/ocaml-modules/melange-json/default.nix
@@ -23,6 +23,7 @@ buildDunePackage rec {
     yojson
     ppxlib
   ];
+  doCheck = false; # Fails due to missing "melange-jest", which in turn fails in command "npx jest"
   meta = {
     description = "Compositional JSON encode/decode library and PPX for Melange and OCaml";
     homepage = "https://github.com/melange-community/melange-json";
