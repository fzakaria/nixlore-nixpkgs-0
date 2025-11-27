From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ocamlPackages.hashcons: small cleaning
Date: Thu, 27 Nov 2025 10:03:26 +0000
Message-ID: <465553.patch.7e5f5876bfd9@nixpkgs.nixlore.dev>
In-Reply-To: <465553@nixpkgs.nixlore.dev>
References: <465553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465553/commits/7e5f5876bfd9bb0e0cbe5f1d9ef3acd6074afd16
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f5acb63359d38de9ee8ba9632a6dede23f564298)
---
 pkgs/development/ocaml-modules/hashcons/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/hashcons/default.nix b/pkgs/development/ocaml-modules/hashcons/default.nix
index 72f81ca051de..a8649341c964 100644
--- a/pkgs/development/ocaml-modules/hashcons/default.nix
+++ b/pkgs/development/ocaml-modules/hashcons/default.nix
@@ -4,19 +4,17 @@
   buildDunePackage,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "hashcons";
-  version = "1.4";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "backtracking";
-    repo = "ocaml-${pname}";
+    repo = "ocaml-hashcons";
     rev = "d733325eeb55878bed285120c2c088daf78f0e2b";
-    sha256 = "0h4pvwj34pndaw3pajkhl710ywwinhc9pqimgllfmkl37wz2d8zq";
+    hash = "sha256-+KMmPj+DzuoofTXimxi0kXMPwqFwSnUHV81eMiTfl0A=";
   };
 
-  useDune2 = true;
-
   doCheck = true;
 
   meta = {
@@ -24,4 +22,4 @@ buildDunePackage rec {
     license = lib.licenses.lgpl21;
     maintainers = [ lib.maintainers.ulrikstrid ];
   };
-}
+})
