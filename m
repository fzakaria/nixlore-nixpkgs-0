From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/81] ocamlPackages.config: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:31:50 +0000
Message-ID: <482503.patch.e423e1537ef8@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/e423e1537ef8c96edd5e53cd1857fa420540c305
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/config/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/config/default.nix b/pkgs/development/ocaml-modules/config/default.nix
index 8971f66d2036..a3d4f39bfab2 100644
--- a/pkgs/development/ocaml-modules/config/default.nix
+++ b/pkgs/development/ocaml-modules/config/default.nix
@@ -7,12 +7,12 @@
   spices,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "config";
   version = "0.0.3";
 
   src = fetchurl {
-    url = "https://github.com/ocaml-sys/config.ml/releases/download/${version}/config-${version}.tbz";
+    url = "https://github.com/ocaml-sys/config.ml/releases/download/${finalAttrs.version}/config-${finalAttrs.version}.tbz";
     hash = "sha256-bcRCfLX2ro8vnQTJiX2aYGJC+eD26vkPynMYg817YFM=";
   };
 
@@ -32,4 +32,4 @@ buildDunePackage rec {
     homepage = "https://github.com/ocaml-sys/config.ml";
     license = lib.licenses.mit;
   };
-}
+})
