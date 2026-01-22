From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] ocamlPackages.pprint: migrate to finalAttrs
Date: Thu, 22 Jan 2026 18:30:30 +0000
Message-ID: <482768.patch.6d3a9bc092e3@nixpkgs.nixlore.dev>
In-Reply-To: <482768@nixpkgs.nixlore.dev>
References: <482768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482768/commits/6d3a9bc092e3eb6e7aa15e981f27ab25727dda64
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/pprint/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pprint/default.nix b/pkgs/development/ocaml-modules/pprint/default.nix
index 0284d133d73d..369f075f8893 100644
--- a/pkgs/development/ocaml-modules/pprint/default.nix
+++ b/pkgs/development/ocaml-modules/pprint/default.nix
@@ -4,7 +4,7 @@
   buildDunePackage,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "pprint";
   version = "20230830";
 
@@ -12,15 +12,15 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "fpottier";
-    repo = pname;
-    rev = version;
+    repo = "pprint";
+    rev = finalAttrs.version;
     sha256 = "sha256-avf71vAgCL1MU8O7Q3FNN3wEdCDtbNZP0ipETnn8AqA=";
   };
 
   meta = {
-    inherit (src.meta) homepage;
+    inherit (finalAttrs.src.meta) homepage;
     description = "OCaml library for pretty-printing textual documents";
     license = lib.licenses.lgpl2Only;
     maintainers = [ lib.maintainers.vbgl ];
   };
-}
+})
