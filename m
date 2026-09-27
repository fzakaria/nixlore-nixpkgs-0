From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/27] ocamlPackages.odoc: use the default installPhase
Date: Sun, 27 Sep 2026 09:38:23 +0000
Message-ID: <567406.patch.a985c1fff0f9@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/a985c1fff0f9a183e70d448daa5454dc05883425
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildDunePackage now installs the OCaml library into a separate dev
output, and man pages and documentation into their own outputs, which
is what the custom installPhase did with its bin and lib outputs.

The odoc executable is now in "out" instead of "bin", and its closure
stays the same.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 doc/release-notes/rl-2611.section.md            |  2 ++
 pkgs/development/ocaml-modules/odoc/default.nix | 13 ++-----------
 2 files changed, 4 insertions(+), 11 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index f514d86693ea..fa6d921e80bc 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -82,6 +82,8 @@
   Code that refers to `${ocamlPackages.foo}/lib/ocaml` must use `${lib.getDev ocamlPackages.foo}/lib/ocaml` instead.
   Installing such a library into a profile or environment (for example with `home.packages`, `environment.systemPackages` or `nix profile add`) no longer provides its `lib/ocaml` directory; install `ocamlPackages.foo.dev` instead.
 
+- The `bin` and `lib` outputs of `ocamlPackages.odoc` were removed. Use the package itself for the executables, and its `dev` output for the OCaml library.
+
 - `bundlerApp` now sets `__structuredAttrs = true` for its result package.
   Out-of-tree packages passing `postBuild` to `bundlerApp` should examine if their `postBuild` commands are compatible with structured attributes.
 
diff --git a/pkgs/development/ocaml-modules/odoc/default.nix b/pkgs/development/ocaml-modules/odoc/default.nix
index 300854591f7e..4de15dc11a96 100644
--- a/pkgs/development/ocaml-modules/odoc/default.nix
+++ b/pkgs/development/ocaml-modules/odoc/default.nix
@@ -58,17 +58,8 @@ buildDunePackage (self: {
     patchShebangs test
   '';
 
-  outputs = [
-    "bin"
-    "lib"
-    "out"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    dune install --prefix=$bin --libdir=$lib/lib/ocaml/${ocaml.version}/site-lib odoc
-    remove-references-to -t ${ocaml} $bin/bin/odoc
-    runHook postInstall
+  postInstall = ''
+    remove-references-to -t ${ocaml} $out/bin/odoc
   '';
 
   meta = {
