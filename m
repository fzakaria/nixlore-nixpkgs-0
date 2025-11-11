From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.unionFind: small fixes
Date: Tue, 11 Nov 2025 20:12:38 +0000
Message-ID: <460757.patch.ec2276ccec33@nixpkgs.nixlore.dev>
In-Reply-To: <460757@nixpkgs.nixlore.dev>
References: <460757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460757/commits/ec2276ccec33822014ea7fd878a15c8d501d6837
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/unionFind/default.nix           | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/unionFind/default.nix b/pkgs/development/ocaml-modules/unionFind/default.nix
index 9bb7fcb95cdf..5081131d72b5 100644
--- a/pkgs/development/ocaml-modules/unionFind/default.nix
+++ b/pkgs/development/ocaml-modules/unionFind/default.nix
@@ -4,25 +4,24 @@
   buildDunePackage,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "unionFind";
   version = "20250818";
 
-  useDune2 = true;
-  minimalOCamlVersion = "4.05";
+  minimalOCamlVersion = "4.12";
 
   src = fetchFromGitLab {
     domain = "gitlab.inria.fr";
     owner = "fpottier";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-q/3Wx2/JvFO3m51OvMwO6bz+s7+4Vjs4pFgy5+OinNo=";
+    repo = "unionfind";
+    tag = finalAttrs.version;
+    hash = "sha256-q/3Wx2/JvFO3m51OvMwO6bz+s7+4Vjs4pFgy5+OinNo=";
   };
 
   meta = {
     description = "Implementations of the union-find data structure";
     license = lib.licenses.lgpl2Only;
-    inherit (src.meta) homepage;
+    homepage = "https://gitlab.inria.fr/fpottier/unionfind";
     maintainers = [ lib.maintainers.vbgl ];
   };
-}
+})
