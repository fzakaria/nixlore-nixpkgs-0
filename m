From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/49] ocamlPackages.bistro: migrate to finalAttrs
Date: Wed, 21 Jan 2026 22:05:14 +0000
Message-ID: <482440.patch.cd83d2f2c75f@nixpkgs.nixlore.dev>
In-Reply-To: <482440@nixpkgs.nixlore.dev>
References: <482440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482440/commits/cd83d2f2c75fd8c17b28f71c2c86f743a5a3c781
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/bistro/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/bistro/default.nix b/pkgs/development/ocaml-modules/bistro/default.nix
index e717ae737d51..62ae1e930232 100644
--- a/pkgs/development/ocaml-modules/bistro/default.nix
+++ b/pkgs/development/ocaml-modules/bistro/default.nix
@@ -16,13 +16,13 @@
   ppxlib,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "bistro";
   version = "unstable-2024-05-17";
 
   src = fetchFromGitHub {
     owner = "pveber";
-    repo = pname;
+    repo = "bistro";
     rev = "d44c44b52148e58ca3842c3efedf3115e376d800";
     sha256 = "sha256-naoCEVBfydqSeGGbXYBXfg0PP+Fzk05jFoul7XAz/tM=";
   };
@@ -44,10 +44,10 @@ buildDunePackage rec {
   minimalOCamlVersion = "4.14";
 
   meta = {
-    inherit (src.meta) homepage;
+    inherit (finalAttrs.src.meta) homepage;
     description = "Build and execute typed scientific workflows";
     maintainers = [ lib.maintainers.vbgl ];
     license = lib.licenses.gpl2;
     broken = lib.versionAtLeast ppxlib.version "0.36";
   };
-}
+})
