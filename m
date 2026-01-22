From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/81] ocamlPackages.dap: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:32:00 +0000
Message-ID: <482503.patch.f109013edb27@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/f109013edb27b5efe2658d6aa764897d99e25f15
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dap/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dap/default.nix b/pkgs/development/ocaml-modules/dap/default.nix
index c10229c62d3f..3d549e5a7a4f 100644
--- a/pkgs/development/ocaml-modules/dap/default.nix
+++ b/pkgs/development/ocaml-modules/dap/default.nix
@@ -12,12 +12,12 @@
   react,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "dap";
   version = "1.0.6";
   duneVersion = "3";
   src = fetchurl {
-    url = "https://github.com/hackwaly/ocaml-dap/releases/download/${version}/dap-${version}.tbz";
+    url = "https://github.com/hackwaly/ocaml-dap/releases/download/${finalAttrs.version}/dap-${finalAttrs.version}.tbz";
     sha256 = "1zq0f8429m38a4x3h9n3rv7n1vsfjbs72pfi5902a89qwyilkcp0";
   };
 
@@ -42,4 +42,4 @@ buildDunePackage rec {
     homepage = "https://github.com/hackwaly/ocaml-dap";
     license = lib.licenses.mit;
   };
-}
+})
