From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/27] hol_light: refer to the dev output of OCaml libraries
Date: Sun, 27 Sep 2026 09:38:09 +0000
Message-ID: <567406.patch.c590f8dbc60a@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/c590f8dbc60adf58cac04c680b7387ed964f6ef5
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCaml libraries may live in the dev output of their package.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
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
