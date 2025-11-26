From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ocamlPackages.hashcons: small cleaning
Date: Wed, 26 Nov 2025 04:40:48 +0000
Message-ID: <465149.patch.f5acb63359d3@nixpkgs.nixlore.dev>
In-Reply-To: <465149@nixpkgs.nixlore.dev>
References: <465149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465149/commits/f5acb63359d38de9ee8ba9632a6dede23f564298
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
