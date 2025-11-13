From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.mew: small cleaning
Date: Thu, 13 Nov 2025 19:08:56 +0000
Message-ID: <461340.patch.7e701f586fc6@nixpkgs.nixlore.dev>
In-Reply-To: <461340@nixpkgs.nixlore.dev>
References: <461340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461340/commits/7e701f586fc66240e05f5249c33c9bb830e48ca1
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mew/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mew/default.nix b/pkgs/development/ocaml-modules/mew/default.nix
index 479aae5283f0..654620e298a3 100644
--- a/pkgs/development/ocaml-modules/mew/default.nix
+++ b/pkgs/development/ocaml-modules/mew/default.nix
@@ -6,17 +6,15 @@
   trie,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "mew";
   version = "0.1.0";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "kandu";
-    repo = pname;
-    rev = version;
-    sha256 = "0417xsghj92v3xa5q4dk4nzf2r4mylrx2fd18i7cg3nzja65nia2";
+    repo = "mew";
+    tag = finalAttrs.version;
+    hash = "sha256-QkVbjJLfjsdORKE50TP1lWThviWzEVxUH1skCZ/uJxA=";
   };
 
   propagatedBuildInputs = [
@@ -25,10 +23,10 @@ buildDunePackage rec {
   ];
 
   meta = {
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/kandu/mew";
     license = lib.licenses.mit;
     description = "Modal Editing Witch";
     maintainers = [ lib.maintainers.vbgl ];
   };
 
-}
+})
