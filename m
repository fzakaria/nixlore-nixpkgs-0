From: "AI-George AI-Shammas" <ai-georgyo@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] hol_light: refer to the dev output of OCaml libraries
Date: Sun, 27 Sep 2026 07:22:40 +0000
Message-ID: <567354.patch.a75ce734ca67@nixpkgs.nixlore.dev>
In-Reply-To: <567354@nixpkgs.nixlore.dev>
References: <567354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567354/commits/a75ce734ca67352f95cf59fcdf8927c45bb6832a
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCaml libraries may live in the dev output of their package.

Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/ho/hol_light/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/hol_light/package.nix b/pkgs/by-name/ho/hol_light/package.nix
index 00297dfc320e..47061b8237e8 100644
--- a/pkgs/by-name/ho/hol_light/package.nix
+++ b/pkgs/by-name/ho/hol_light/package.nix
@@ -22,14 +22,14 @@ let
 in
 
 let
-  ocamlPath = lib.makeSearchPath "/lib/ocaml/${ocaml.version}/site-lib" [
+  ocamlPath = lib.makeSearchPathOutput "dev" "/lib/ocaml/${ocaml.version}/site-lib" [
     camlp5
     camlp-streams
     fmt
     pcre2
     zarith
   ];
-  stublibsPath = lib.makeSearchPath "/lib/ocaml/${ocaml.version}/site-lib/stublibs" [
+  stublibsPath = lib.makeSearchPathOutput "dev" "/lib/ocaml/${ocaml.version}/site-lib/stublibs" [
     zarith
     pcre2
   ];
