From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] ocamlPackages.patricia-tree: migrate to finalAttrs
Date: Thu, 22 Jan 2026 18:30:17 +0000
Message-ID: <482768.patch.05f0e15386ed@nixpkgs.nixlore.dev>
In-Reply-To: <482768@nixpkgs.nixlore.dev>
References: <482768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482768/commits/05f0e15386edaa1389cd4940dffa211f7c2232b7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/patricia-tree/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/patricia-tree/default.nix b/pkgs/development/ocaml-modules/patricia-tree/default.nix
index a3f548664a5d..a407e578bf38 100644
--- a/pkgs/development/ocaml-modules/patricia-tree/default.nix
+++ b/pkgs/development/ocaml-modules/patricia-tree/default.nix
@@ -9,7 +9,7 @@
   ppx_inline_test,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "patricia-tree";
   version = "0.11.0";
 
@@ -23,7 +23,7 @@ buildDunePackage rec {
   src = fetchFromGitHub {
     owner = "codex-semantics-library";
     repo = "patricia-tree";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-lpmU0KhsyIHxPBiw38ssA7XFEMsRvOT03MByoJG88Xs=";
   };
 
@@ -43,8 +43,8 @@ buildDunePackage rec {
     description = "Patricia Tree data structure in OCaml";
     homepage = "https://codex.top/api/patricia-tree/";
     downloadPage = "https://github.com/codex-semantics-library/patricia-tree";
-    changelog = "https://github.com/codex-semantics-library/patricia-tree/releases/tag/v${version}";
+    changelog = "https://github.com/codex-semantics-library/patricia-tree/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.lgpl21Only;
     maintainers = [ lib.maintainers.ethancedwards8 ];
   };
-}
+})
