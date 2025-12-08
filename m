From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.crowbar: 0.2.1 -> 0.2.2
Date: Mon, 08 Dec 2025 14:11:52 +0000
Message-ID: <468998.patch.4c8359600bbc@nixpkgs.nixlore.dev>
In-Reply-To: <468998@nixpkgs.nixlore.dev>
References: <468998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468998/commits/4c8359600bbc5692300a33c6bdb9b599188a371e
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/crowbar/default.nix          | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/ocaml-modules/crowbar/default.nix b/pkgs/development/ocaml-modules/crowbar/default.nix
index 70a22674185f..279fdb8a392b 100644
--- a/pkgs/development/ocaml-modules/crowbar/default.nix
+++ b/pkgs/development/ocaml-modules/crowbar/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildDunePackage,
   fetchFromGitHub,
-  ocplib-endian,
   cmdliner,
   afl-persistent,
   calendar,
@@ -14,24 +13,21 @@
   uucp,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "crowbar";
-  version = "0.2.1";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "stedolan";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-0jjwiOZ9Ut+dv5Iw4xNvf396WTehT1VClxY9VHicw4U=";
+    repo = "crowbar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KGDOm9PMymFwyHoe7gp+rl+VxbbkLvnb8ypTXbImSgs=";
   };
 
-  minimalOCamlVersion = "4.08";
-
   # disable xmldiff tests, so we don't need to package unmaintained and legacy pkgs
   postPatch = "rm -rf examples/xmldiff";
 
   propagatedBuildInputs = [
-    ocplib-endian
     cmdliner
     afl-persistent
   ];
@@ -50,6 +46,6 @@ buildDunePackage rec {
     description = "Property fuzzing for OCaml";
     homepage = "https://github.com/stedolan/crowbar";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.sternenseemann ];
+    maintainers = with lib.maintainers; [ sternenseemann ];
   };
-}
+})
