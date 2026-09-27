From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/27] ocamlPackages.tw: use the default installPhase
Date: Sun, 27 Sep 2026 09:38:26 +0000
Message-ID: <567406.patch.e8adebafd426@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/e8adebafd426c75befb2c8234c30e370483f4f81
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildDunePackage now installs the OCaml library into a separate dev
output, and man pages and documentation into their own outputs, which
supersedes the custom lib and bin outputs.

The tw executable is now in "out", which tw refers to as a whole again.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 doc/release-notes/rl-2611.section.md          |  2 +-
 pkgs/development/ocaml-modules/tw/default.nix | 13 -------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 2 insertions(+), 15 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index f8721e650b02..a4746c04389a 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -82,7 +82,7 @@
   Code that refers to `${ocamlPackages.foo}/lib/ocaml` must use `${lib.getDev ocamlPackages.foo}/lib/ocaml` instead.
   Installing such a library into a profile or environment (for example with `home.packages`, `environment.systemPackages` or `nix profile add`) no longer provides its `lib/ocaml` directory; install `ocamlPackages.foo.dev` instead.
 
-- The `bin` and `lib` outputs of `ocamlPackages.odoc`, `ocamlPackages.crunch` and `ocamlPackages.mdx` were removed. Use the package itself for the executables, and its `dev` output for the OCaml library.
+- The `bin` and `lib` outputs of `ocamlPackages.odoc`, `ocamlPackages.crunch`, `ocamlPackages.mdx` and `ocamlPackages.tw` were removed. Use the package itself for the executables, and its `dev` output for the OCaml library.
 
 - `bundlerApp` now sets `__structuredAttrs = true` for its result package.
   Out-of-tree packages passing `postBuild` to `bundlerApp` should examine if their `postBuild` commands are compatible with structured attributes.
diff --git a/pkgs/development/ocaml-modules/tw/default.nix b/pkgs/development/ocaml-modules/tw/default.nix
index 55f73dbe105c..64db8d3bec7e 100644
--- a/pkgs/development/ocaml-modules/tw/default.nix
+++ b/pkgs/development/ocaml-modules/tw/default.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   fmt,
   lib,
-  ocaml,
 }:
 
 buildDunePackage (finalAttrs: {
@@ -33,18 +32,6 @@ buildDunePackage (finalAttrs: {
   # and tailwindcss.
   doCheck = false;
 
-  outputs = [
-    "bin"
-    "lib"
-    "out"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    dune install --prefix=$bin --libdir=$lib/lib/ocaml/${ocaml.version}/site-lib
-    runHook postInstall
-  '';
-
   meta = {
     description = "Type-safe Tailwind CSS v4 in OCaml";
     homepage = "https://github.com/samoht/tw";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 49327a4f81e8..8d2719089fc6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1184,7 +1184,7 @@ with pkgs;
     )
   );
 
-  tw = ocamlPackages.tw.bin;
+  tw = ocamlPackages.tw;
 
   wrapRetroArch = retroarch-bare.wrapper;
 
