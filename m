From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/81] ocamlPackages.capnp: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:31:41 +0000
Message-ID: <482503.patch.86c98721c2e9@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/86c98721c2e975b0cd78cbab247364215a09cec0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/capnp/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/capnp/default.nix b/pkgs/development/ocaml-modules/capnp/default.nix
index e81c1252edc3..4d854924faba 100644
--- a/pkgs/development/ocaml-modules/capnp/default.nix
+++ b/pkgs/development/ocaml-modules/capnp/default.nix
@@ -12,7 +12,7 @@
   stdio,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "capnp";
   version = "3.6.0";
 
@@ -21,7 +21,7 @@ buildDunePackage rec {
   src = fetchFromGitHub {
     owner = "capnproto";
     repo = "capnp-ocaml";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-G4B1llsHnGcuGIarDB248QMaRBvS47IEQB5B93wY7nA=";
   };
 
@@ -50,8 +50,8 @@ buildDunePackage rec {
   meta = {
     description = "OCaml code generation plugin for the Cap'n Proto serialization framework";
     homepage = "https://github.com/capnproto/capnp-ocaml";
-    changelog = "https://github.com/capnproto/capnp-ocaml/blob/${version}/CHANGES.md";
+    changelog = "https://github.com/capnproto/capnp-ocaml/blob/${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ sixstring982 ];
   };
-}
+})
