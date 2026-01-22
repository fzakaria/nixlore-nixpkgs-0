From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/81] ocamlPackages.decoders-jsonm: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:32:08 +0000
Message-ID: <482503.patch.579120e8b475@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/579120e8b4758dfad1d93b1e1c85c70ba88fa99a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/decoders-jsonm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/decoders-jsonm/default.nix b/pkgs/development/ocaml-modules/decoders-jsonm/default.nix
index c354ae20d076..031ff6796c45 100644
--- a/pkgs/development/ocaml-modules/decoders-jsonm/default.nix
+++ b/pkgs/development/ocaml-modules/decoders-jsonm/default.nix
@@ -7,7 +7,7 @@
   ounit2,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "decoders-jsonm";
 
   # sub-package built separately from the same source
@@ -29,8 +29,8 @@ buildDunePackage rec {
   meta = {
     description = "Jsonm backend for decoders";
     homepage = "https://github.com/mattjbray/ocaml-decoders";
-    changelog = "https://github.com/mattjbray/ocaml-decoders/blob/${version}/CHANGES.md";
+    changelog = "https://github.com/mattjbray/ocaml-decoders/blob/${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ infinidoge ];
   };
-}
+})
