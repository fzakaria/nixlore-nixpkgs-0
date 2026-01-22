From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/81] ocamlPackages.gen_js_api: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:32:56 +0000
Message-ID: <482503.patch.2dd1ea075f7d@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/2dd1ea075f7db0ced81904b120a20d1a61a04cf3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/gen_js_api/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/gen_js_api/default.nix b/pkgs/development/ocaml-modules/gen_js_api/default.nix
index 0d7438949493..aafae7b6ff9e 100644
--- a/pkgs/development/ocaml-modules/gen_js_api/default.nix
+++ b/pkgs/development/ocaml-modules/gen_js_api/default.nix
@@ -9,14 +9,14 @@
   nodejs,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "gen_js_api";
   version = "1.1.5";
 
   src = fetchFromGitHub {
     owner = "LexiFi";
-    repo = pname;
-    rev = "v${version}";
+    repo = "gen_js_api";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-baK+/y0s08hHC8/+P7RKOboFnALQpndxBMuhI1WKf2o=";
   };
 
@@ -46,4 +46,4 @@ buildDunePackage rec {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.bcc32 ];
   };
-}
+})
