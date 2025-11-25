From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocamlPackages.safepass: small cleaning
Date: Tue, 25 Nov 2025 15:02:59 +0000
Message-ID: <464953.patch.8121f7b3b13e@nixpkgs.nixlore.dev>
In-Reply-To: <464953@nixpkgs.nixlore.dev>
References: <464953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464953/commits/8121f7b3b13e1f63e2b7829d02826f91682bdb64
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 68bd08d01ac4bc742f4bc9ad691438ae65cffb3a)
---
 pkgs/development/ocaml-modules/safepass/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/safepass/default.nix b/pkgs/development/ocaml-modules/safepass/default.nix
index 363c8edf71ee..45d89da7f9bb 100644
--- a/pkgs/development/ocaml-modules/safepass/default.nix
+++ b/pkgs/development/ocaml-modules/safepass/default.nix
@@ -4,24 +4,22 @@
   buildDunePackage,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "safepass";
   version = "3.1";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "darioteixeira";
     repo = "ocaml-safepass";
-    rev = "v${version}";
-    sha256 = "1cwslwdb1774lfmhcclj9kymvidbcpjx1vp16jnjirqdqgl4zs5q";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uOhP6MMN5yitNOHu0OVlq8Vd/UySMgaro+ScsBqnmrM=";
   };
 
   meta = {
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/darioteixeira/ocaml-safepass";
     description = "OCaml library offering facilities for the safe storage of user passwords";
     license = lib.licenses.lgpl21;
     maintainers = with lib.maintainers; [ vbgl ];
   };
 
-}
+})
