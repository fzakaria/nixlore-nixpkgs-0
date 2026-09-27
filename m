From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/27] ocamlPackages.crunch: use the default installPhase
Date: Sun, 27 Sep 2026 09:38:24 +0000
Message-ID: <567406.patch.9f1efe4fb015@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/9f1efe4fb01554349c4f048a2236cbfca2df501d
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildDunePackage now installs the OCaml library into a separate dev
output, and man pages and documentation into their own outputs, which
supersedes the custom lib and bin outputs.

The ocaml-crunch executable is now in "out", which ocaml-crunch refers
to as a whole again.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 doc/release-notes/rl-2611.section.md            |  2 +-
 pkgs/development/tools/ocaml/crunch/default.nix | 11 -----------
 pkgs/top-level/all-packages.nix                 |  2 +-
 3 files changed, 2 insertions(+), 13 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index fa6d921e80bc..b7512b2b49a9 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -82,7 +82,7 @@
   Code that refers to `${ocamlPackages.foo}/lib/ocaml` must use `${lib.getDev ocamlPackages.foo}/lib/ocaml` instead.
   Installing such a library into a profile or environment (for example with `home.packages`, `environment.systemPackages` or `nix profile add`) no longer provides its `lib/ocaml` directory; install `ocamlPackages.foo.dev` instead.
 
-- The `bin` and `lib` outputs of `ocamlPackages.odoc` were removed. Use the package itself for the executables, and its `dev` output for the OCaml library.
+- The `bin` and `lib` outputs of `ocamlPackages.odoc` and `ocamlPackages.crunch` were removed. Use the package itself for the executables, and its `dev` output for the OCaml library.
 
 - `bundlerApp` now sets `__structuredAttrs = true` for its result package.
   Out-of-tree packages passing `postBuild` to `bundlerApp` should examine if their `postBuild` commands are compatible with structured attributes.
diff --git a/pkgs/development/tools/ocaml/crunch/default.nix b/pkgs/development/tools/ocaml/crunch/default.nix
index 2a8edc672a6a..af8a55b8bb00 100644
--- a/pkgs/development/tools/ocaml/crunch/default.nix
+++ b/pkgs/development/tools/ocaml/crunch/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildDunePackage,
   fetchurl,
-  ocaml,
   cmdliner,
   ptime,
 }:
@@ -20,16 +19,6 @@ buildDunePackage (finalAttrs: {
 
   propagatedBuildInputs = [ ptime ];
 
-  outputs = [
-    "lib"
-    "bin"
-    "out"
-  ];
-
-  installPhase = ''
-    dune install --prefix=$bin --libdir=$lib/lib/ocaml/${ocaml.version}/site-lib/
-  '';
-
   meta = {
     homepage = "https://github.com/mirage/ocaml-crunch";
     description = "Convert a filesystem into a static OCaml module";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 875b272389c5..49327a4f81e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3899,7 +3899,7 @@ with pkgs;
   ocamlPackages = recurseIntoAttrs ocaml-ng.ocamlPackages;
   ocamlPackages_latest = recurseIntoAttrs ocaml-ng.ocamlPackages_latest;
 
-  ocaml-crunch = ocamlPackages.crunch.bin;
+  ocaml-crunch = ocamlPackages.crunch;
 
   inherit (ocaml-ng.ocamlPackages_4_14)
     ocamlformat_0_19_0
