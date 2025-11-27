From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ocamlPackages.vector: small cleaning
Date: Thu, 27 Nov 2025 07:32:35 +0000
Message-ID: <465516.patch.8e47ff9991b6@nixpkgs.nixlore.dev>
In-Reply-To: <465516@nixpkgs.nixlore.dev>
References: <465516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465516/commits/8e47ff9991b67efd5820f0772c3d0014b688ebaa
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/vector/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/vector/default.nix b/pkgs/development/ocaml-modules/vector/default.nix
index e2c3240697bf..4c0ece18e94b 100644
--- a/pkgs/development/ocaml-modules/vector/default.nix
+++ b/pkgs/development/ocaml-modules/vector/default.nix
@@ -4,15 +4,13 @@
   fetchurl,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "vector";
   version = "1.0.0";
 
-  useDune2 = true;
-
   src = fetchurl {
-    url = "https://github.com/backtracking/vector/releases/download/${version}/vector-${version}.tbz";
-    sha256 = "sha256:0hb6prpada4c5z07sxf5ayj5xbahsnwall15vaqdwdyfjgbd24pj";
+    url = "https://github.com/backtracking/vector/releases/download/${finalAttrs.version}/vector-${finalAttrs.version}.tbz";
+    hash = "sha256-8hLR1pPON96w2iVQqrjVUK1epFfFdX3AL4yopm6+ZkE=";
   };
 
   doCheck = true;
@@ -24,4 +22,4 @@ buildDunePackage rec {
     maintainers = [ lib.maintainers.vbgl ];
   };
 
-}
+})
