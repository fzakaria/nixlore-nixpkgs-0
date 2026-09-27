From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] ocamlPackages.mdx: use the default installPhase
Date: Sun, 27 Sep 2026 09:38:25 +0000
Message-ID: <567406.patch.855dbfa40334@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/855dbfa40334f769305bafc7914966d3148a60b5
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildDunePackage now installs the OCaml library into a separate dev
output, and man pages and documentation into their own outputs, which
supersedes the custom lib and bin outputs.

The executables are now in "out", so the packages that only need them
to run their tests refer to mdx.out instead of mdx.bin.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 doc/release-notes/rl-2611.section.md                 |  2 +-
 pkgs/development/ocaml-modules/capnp-rpc/unix.nix    |  2 +-
 pkgs/development/ocaml-modules/cascade/default.nix   |  2 +-
 pkgs/development/ocaml-modules/colors/default.nix    |  2 +-
 pkgs/development/ocaml-modules/containers/data.nix   |  2 +-
 pkgs/development/ocaml-modules/dolmen/loop.nix       |  2 +-
 .../ocaml-modules/domain-local-await/default.nix     |  2 +-
 .../ocaml-modules/domain-local-timeout/default.nix   |  2 +-
 pkgs/development/ocaml-modules/eio/default.nix       |  2 +-
 pkgs/development/ocaml-modules/iter/default.nix      |  2 +-
 pkgs/development/ocaml-modules/kcas/default.nix      |  2 +-
 pkgs/development/ocaml-modules/mdx/default.nix       | 12 ------------
 pkgs/development/ocaml-modules/msat/default.nix      |  2 +-
 .../ocaml-modules/patricia-tree/default.nix          |  2 +-
 .../ocaml-modules/ppx_deriving_yaml/default.nix      |  2 +-
 pkgs/development/ocaml-modules/printbox/default.nix  |  2 +-
 pkgs/development/ocaml-modules/printbox/text.nix     |  2 +-
 pkgs/development/ocaml-modules/saturn/default.nix    |  2 +-
 pkgs/development/ocaml-modules/smtml/default.nix     |  2 +-
 .../ocaml-modules/thread-table/default.nix           |  2 +-
 pkgs/development/ocaml-modules/tls/eio.nix           |  2 +-
 pkgs/development/ocaml-modules/uring/default.nix     |  2 +-
 pkgs/development/ocaml-modules/yaml/default.nix      |  2 +-
 23 files changed, 22 insertions(+), 34 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index b7512b2b49a9..f8721e650b02 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -82,7 +82,7 @@
   Code that refers to `${ocamlPackages.foo}/lib/ocaml` must use `${lib.getDev ocamlPackages.foo}/lib/ocaml` instead.
   Installing such a library into a profile or environment (for example with `home.packages`, `environment.systemPackages` or `nix profile add`) no longer provides its `lib/ocaml` directory; install `ocamlPackages.foo.dev` instead.
 
-- The `bin` and `lib` outputs of `ocamlPackages.odoc` and `ocamlPackages.crunch` were removed. Use the package itself for the executables, and its `dev` output for the OCaml library.
+- The `bin` and `lib` outputs of `ocamlPackages.odoc`, `ocamlPackages.crunch` and `ocamlPackages.mdx` were removed. Use the package itself for the executables, and its `dev` output for the OCaml library.
 
 - `bundlerApp` now sets `__structuredAttrs = true` for its result package.
   Out-of-tree packages passing `postBuild` to `bundlerApp` should examine if their `postBuild` commands are compatible with structured attributes.
diff --git a/pkgs/development/ocaml-modules/capnp-rpc/unix.nix b/pkgs/development/ocaml-modules/capnp-rpc/unix.nix
index f65db1a13e5a..4a30b03df8d9 100644
--- a/pkgs/development/ocaml-modules/capnp-rpc/unix.nix
+++ b/pkgs/development/ocaml-modules/capnp-rpc/unix.nix
@@ -50,7 +50,7 @@ buildDunePackage {
     (mdx.override { inherit logs; })
   ];
 
-  nativeCheckInputs = [ mdx.bin ];
+  nativeCheckInputs = [ mdx.out ];
 
   doCheck = true;
   __darwinAllowLocalNetworking = true;
diff --git a/pkgs/development/ocaml-modules/cascade/default.nix b/pkgs/development/ocaml-modules/cascade/default.nix
index 2dfaa637fb83..2fcc64a6c9c3 100644
--- a/pkgs/development/ocaml-modules/cascade/default.nix
+++ b/pkgs/development/ocaml-modules/cascade/default.nix
@@ -36,7 +36,7 @@ buildDunePackage (finalAttrs: {
     lambdasoup
   ];
 
-  nativeCheckInputs = [ mdx.bin ];
+  nativeCheckInputs = [ mdx.out ];
   checkInputs = [
     (mdx.override { inherit logs; })
     alcobar
diff --git a/pkgs/development/ocaml-modules/colors/default.nix b/pkgs/development/ocaml-modules/colors/default.nix
index c368c6ea3af3..285c2cadff44 100644
--- a/pkgs/development/ocaml-modules/colors/default.nix
+++ b/pkgs/development/ocaml-modules/colors/default.nix
@@ -24,7 +24,7 @@ buildDunePackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    mdx.bin
+    mdx.out
   ];
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/containers/data.nix b/pkgs/development/ocaml-modules/containers/data.nix
index 243a60a7a2c6..45c7505e221f 100644
--- a/pkgs/development/ocaml-modules/containers/data.nix
+++ b/pkgs/development/ocaml-modules/containers/data.nix
@@ -17,7 +17,7 @@ buildDunePackage {
   doCheck = containers.doCheck && ocaml.meta.branch != "5.0";
 
   buildInputs = [ dune-configurator ];
-  nativeCheckInputs = [ mdx.bin ];
+  nativeCheckInputs = [ mdx.out ];
   checkInputs = [
     gen
     iter
diff --git a/pkgs/development/ocaml-modules/dolmen/loop.nix b/pkgs/development/ocaml-modules/dolmen/loop.nix
index 8d9b05ca7058..9ffea0980c41 100644
--- a/pkgs/development/ocaml-modules/dolmen/loop.nix
+++ b/pkgs/development/ocaml-modules/dolmen/loop.nix
@@ -32,7 +32,7 @@ buildDunePackage {
   ];
 
   doCheck = true;
-  nativeCheckInputs = [ mdx.bin ];
+  nativeCheckInputs = [ mdx.out ];
   checkInputs = [ mdx ];
 
   meta = dolmen.meta // {
diff --git a/pkgs/development/ocaml-modules/domain-local-await/default.nix b/pkgs/development/ocaml-modules/domain-local-await/default.nix
index 49801ed55740..2661827efbd3 100644
--- a/pkgs/development/ocaml-modules/domain-local-await/default.nix
+++ b/pkgs/development/ocaml-modules/domain-local-await/default.nix
@@ -39,7 +39,7 @@ buildDunePackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    mdx.bin
+    mdx.out
   ];
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/domain-local-timeout/default.nix b/pkgs/development/ocaml-modules/domain-local-timeout/default.nix
index 75825d94a25b..660ddda58425 100644
--- a/pkgs/development/ocaml-modules/domain-local-timeout/default.nix
+++ b/pkgs/development/ocaml-modules/domain-local-timeout/default.nix
@@ -29,7 +29,7 @@ buildDunePackage (finalAttrs: {
   ];
 
   doCheck = lib.versionAtLeast ocaml.version "5.1";
-  nativeCheckInputs = [ mdx.bin ];
+  nativeCheckInputs = [ mdx.out ];
   checkInputs = [
     alcotest
     domain-local-await
diff --git a/pkgs/development/ocaml-modules/eio/default.nix b/pkgs/development/ocaml-modules/eio/default.nix
index 0ed758900b75..1a6f45ca61cc 100644
--- a/pkgs/development/ocaml-modules/eio/default.nix
+++ b/pkgs/development/ocaml-modules/eio/default.nix
@@ -74,7 +74,7 @@ buildDunePackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    mdx.bin
+    mdx.out
   ];
 
   doCheck = lib.versionAtLeast ocaml.version "5.1";
diff --git a/pkgs/development/ocaml-modules/iter/default.nix b/pkgs/development/ocaml-modules/iter/default.nix
index ed1f44a3b0fc..4cc95f5d9f07 100644
--- a/pkgs/development/ocaml-modules/iter/default.nix
+++ b/pkgs/development/ocaml-modules/iter/default.nix
@@ -19,7 +19,7 @@ buildDunePackage (finalAttrs: {
   };
 
   doCheck = true;
-  nativeCheckInputs = [ mdx.bin ];
+  nativeCheckInputs = [ mdx.out ];
   checkInputs = [
     ounit2
     qcheck-core
diff --git a/pkgs/development/ocaml-modules/kcas/default.nix b/pkgs/development/ocaml-modules/kcas/default.nix
index c2e01340021f..682862a7d2e9 100644
--- a/pkgs/development/ocaml-modules/kcas/default.nix
+++ b/pkgs/development/ocaml-modules/kcas/default.nix
@@ -29,7 +29,7 @@ buildDunePackage (finalAttrs: {
   ];
 
   doCheck = lib.versionAtLeast ocaml.version "5.1" && !lib.versionAtLeast ocaml.version "5.4";
-  nativeCheckInputs = [ mdx.bin ];
+  nativeCheckInputs = [ mdx.out ];
   checkInputs = [
     alcotest
     domain_shims
diff --git a/pkgs/development/ocaml-modules/mdx/default.nix b/pkgs/development/ocaml-modules/mdx/default.nix
index c639885a7fab..98bb15b83a72 100644
--- a/pkgs/development/ocaml-modules/mdx/default.nix
+++ b/pkgs/development/ocaml-modules/mdx/default.nix
@@ -60,18 +60,6 @@ buildDunePackage (finalAttrs: {
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
-  outputs = [
-    "bin"
-    "lib"
-    "out"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    dune install --prefix=$bin --libdir=$lib/lib/ocaml/${ocaml.version}/site-lib mdx
-    runHook postInstall
-  '';
-
   passthru.updateScript = gitUpdater { };
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/msat/default.nix b/pkgs/development/ocaml-modules/msat/default.nix
index e7bbe9b936ad..4d93d0680b33 100644
--- a/pkgs/development/ocaml-modules/msat/default.nix
+++ b/pkgs/development/ocaml-modules/msat/default.nix
@@ -28,7 +28,7 @@ buildDunePackage (finalAttrs: {
 
   doCheck = true;
   checkInputs = [ containers ];
-  nativeCheckInputs = [ mdx.bin ];
+  nativeCheckInputs = [ mdx.out ];
 
   meta = {
     description = "Modular sat/smt solver with proof output";
diff --git a/pkgs/development/ocaml-modules/patricia-tree/default.nix b/pkgs/development/ocaml-modules/patricia-tree/default.nix
index 5e6d051ad6fe..9a18b436b84c 100644
--- a/pkgs/development/ocaml-modules/patricia-tree/default.nix
+++ b/pkgs/development/ocaml-modules/patricia-tree/default.nix
@@ -30,7 +30,7 @@ buildDunePackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
-    mdx.bin
+    mdx.out
   ];
 
   checkInputs = [
diff --git a/pkgs/development/ocaml-modules/ppx_deriving_yaml/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_yaml/default.nix
index 4f1fedbb9165..3fbfe8f9d156 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving_yaml/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving_yaml/default.nix
@@ -52,7 +52,7 @@ buildDunePackage (finalAttrs: {
     alcotest
     mdx
   ];
-  nativeCheckInputs = [ mdx.bin ];
+  nativeCheckInputs = [ mdx.out ];
 
   meta = {
     description = "YAML codec generator for OCaml";
diff --git a/pkgs/development/ocaml-modules/printbox/default.nix b/pkgs/development/ocaml-modules/printbox/default.nix
index 3440313bcb1a..8dd0ac5f6822 100644
--- a/pkgs/development/ocaml-modules/printbox/default.nix
+++ b/pkgs/development/ocaml-modules/printbox/default.nix
@@ -20,7 +20,7 @@ buildDunePackage (finalAttrs: {
     sha256 = "sha256-PQbr2sjASoWz0OHAMV6buAJERpnUJxVpLAigIVnADIc=";
   };
 
-  nativeCheckInputs = [ mdx.bin ];
+  nativeCheckInputs = [ mdx.out ];
 
   # mdx is not available for OCaml < 4.08
   doCheck = lib.versionAtLeast ocaml.version "4.08";
diff --git a/pkgs/development/ocaml-modules/printbox/text.nix b/pkgs/development/ocaml-modules/printbox/text.nix
index a3f1596905a4..73c4dd53163d 100644
--- a/pkgs/development/ocaml-modules/printbox/text.nix
+++ b/pkgs/development/ocaml-modules/printbox/text.nix
@@ -19,7 +19,7 @@ buildDunePackage {
   ];
 
   doCheck = printbox.doCheck && lib.versionOlder ocaml.version "5.0";
-  nativeCheckInputs = [ mdx.bin ];
+  nativeCheckInputs = [ mdx.out ];
 
   meta = printbox.meta // {
     description = "Text renderer for printbox, using unicode edges";
diff --git a/pkgs/development/ocaml-modules/saturn/default.nix b/pkgs/development/ocaml-modules/saturn/default.nix
index afd2dd6018c6..0fdf4cc68c8f 100644
--- a/pkgs/development/ocaml-modules/saturn/default.nix
+++ b/pkgs/development/ocaml-modules/saturn/default.nix
@@ -44,7 +44,7 @@ buildDunePackage {
     qcheck-alcotest
     qcheck-stm
   ];
-  nativeCheckInputs = [ mdx.bin ];
+  nativeCheckInputs = [ mdx.out ];
 
   meta = {
     description = "Parallelism-safe data structures for multicore OCaml";
diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
index f32b7e351008..2de1bee2a8a0 100644
--- a/pkgs/development/ocaml-modules/smtml/default.nix
+++ b/pkgs/development/ocaml-modules/smtml/default.nix
@@ -79,7 +79,7 @@ buildDunePackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    mdx.bin
+    mdx.out
   ];
 
   doCheck =
diff --git a/pkgs/development/ocaml-modules/thread-table/default.nix b/pkgs/development/ocaml-modules/thread-table/default.nix
index 313fad83569a..f7f160c4ce2a 100644
--- a/pkgs/development/ocaml-modules/thread-table/default.nix
+++ b/pkgs/development/ocaml-modules/thread-table/default.nix
@@ -25,7 +25,7 @@ buildDunePackage rec {
   ];
 
   nativeCheckInputs = [
-    mdx.bin
+    mdx.out
   ];
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/tls/eio.nix b/pkgs/development/ocaml-modules/tls/eio.nix
index 26543b4d9be7..41d6d1bd5e44 100644
--- a/pkgs/development/ocaml-modules/tls/eio.nix
+++ b/pkgs/development/ocaml-modules/tls/eio.nix
@@ -23,7 +23,7 @@ buildDunePackage {
 
   doCheck = lib.versionAtLeast ocaml.version "5.1";
   nativeCheckInputs = [
-    mdx.bin
+    mdx.out
   ];
   checkInputs = [
     crowbar
diff --git a/pkgs/development/ocaml-modules/uring/default.nix b/pkgs/development/ocaml-modules/uring/default.nix
index 2085401e0f35..57e180bb50e9 100644
--- a/pkgs/development/ocaml-modules/uring/default.nix
+++ b/pkgs/development/ocaml-modules/uring/default.nix
@@ -65,7 +65,7 @@ buildDunePackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    mdx.bin
+    mdx.out
   ];
 
   # Tests use io_uring, which is blocked by Lix's sandbox because it's
diff --git a/pkgs/development/ocaml-modules/yaml/default.nix b/pkgs/development/ocaml-modules/yaml/default.nix
index 003a0ea1b374..c69a650663b9 100644
--- a/pkgs/development/ocaml-modules/yaml/default.nix
+++ b/pkgs/development/ocaml-modules/yaml/default.nix
@@ -32,7 +32,7 @@ buildDunePackage rec {
   ];
 
   doCheck = true;
-  nativeCheckInputs = [ mdx.bin ];
+  nativeCheckInputs = [ mdx.out ];
   checkInputs = [
     fmt
     logs
