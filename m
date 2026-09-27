From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/27] ocamlPackages.menhir: refer to the dev output of menhirLib
Date: Sun, 27 Sep 2026 09:38:02 +0000
Message-ID: <567406.patch.a9283f29874b@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/a9283f29874bb31f4d8c004c6c58dc8b76ff2004
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OCaml library of menhirLib may live in its dev output.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 pkgs/development/ocaml-modules/menhir/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/menhir/default.nix b/pkgs/development/ocaml-modules/menhir/default.nix
index bac69d28ba81..4f366d4742f7 100644
--- a/pkgs/development/ocaml-modules/menhir/default.nix
+++ b/pkgs/development/ocaml-modules/menhir/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   buildDunePackage,
   replaceVars,
   ocaml,
@@ -20,7 +21,7 @@ buildDunePackage {
 
   patches = [
     (replaceVars ./menhir-suggest-menhirLib.patch {
-      libdir = "${menhirLib}/lib/ocaml/${ocaml.version}/site-lib/menhirLib";
+      libdir = "${lib.getDev menhirLib}/lib/ocaml/${ocaml.version}/site-lib/menhirLib";
     })
   ];
 
