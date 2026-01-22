From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] ocamlPackages.pp: migrate to finalAttrs
Date: Thu, 22 Jan 2026 18:30:28 +0000
Message-ID: <482768.patch.4f50e9dda266@nixpkgs.nixlore.dev>
In-Reply-To: <482768@nixpkgs.nixlore.dev>
References: <482768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482768/commits/4f50e9dda266511ef9a1c92833970e143ce438eb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/pp/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pp/default.nix b/pkgs/development/ocaml-modules/pp/default.nix
index 15d553de737e..d6b94c0a6e2e 100644
--- a/pkgs/development/ocaml-modules/pp/default.nix
+++ b/pkgs/development/ocaml-modules/pp/default.nix
@@ -6,18 +6,18 @@
   version ? "2.0.0",
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "pp";
   inherit version;
 
   src = fetchurl {
-    url = "https://github.com/ocaml-dune/pp/releases/download/${version}/pp-${version}.tbz";
+    url = "https://github.com/ocaml-dune/pp/releases/download/${finalAttrs.version}/pp-${finalAttrs.version}.tbz";
     hash =
       {
         "2.0.0" = "sha256-hlE1FRiwkrSi3vTggXHCdhUvkvtqhKixm2uSnM20RBk=";
         "1.2.0" = "sha256-pegiVzxVr7Qtsp7FbqzR8qzY9lzy3yh44pHeN0zmkJw=";
       }
-      ."${version}";
+      ."${finalAttrs.version}";
   };
 
   minimalOCamlVersion = "4.08";
@@ -31,4 +31,4 @@ buildDunePackage rec {
     platforms = lib.platforms.unix;
     maintainers = [ ];
   };
-}
+})
