From: "Matthias J. Kannwischer" <matthias@zerorisc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hol_light: 0-unstable-2026-09-02 -> 3.2.0
Date: Sat, 05 Dec 2026 05:45:07 +0000
Message-ID: <597811.patch.4ba7b53e81bf@nixpkgs.nixlore.dev>
In-Reply-To: <597811@nixpkgs.nixlore.dev>
References: <597811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597811/commits/4ba7b53e81bf1dae6c85534e710a3487bddaa374
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/jrh13/hol-light/releases/tag/Release-3.2.0

- Track tagged releases instead of master and add an updateScript.
- Rebase the findlib patch onto the new Makefile.
- Fill in the new __VERSION__/__COMMIT__ placeholders in hol.sh.
- Check the version with versionCheckHook.

Signed-off-by: Matthias J. Kannwischer <matthias@zerorisc.com>
---
 .../0002-link-findlib-into-ocaml-hol.patch    |  6 ++---
 pkgs/by-name/ho/hol_light/package.nix         | 23 +++++++++++++++----
 2 files changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ho/hol_light/0002-link-findlib-into-ocaml-hol.patch b/pkgs/by-name/ho/hol_light/0002-link-findlib-into-ocaml-hol.patch
index 688f2e0506fe..2456743cc18b 100644
--- a/pkgs/by-name/ho/hol_light/0002-link-findlib-into-ocaml-hol.patch
+++ b/pkgs/by-name/ho/hol_light/0002-link-findlib-into-ocaml-hol.patch
@@ -1,12 +1,12 @@
 diff --git a/Makefile b/Makefile
 --- a/Makefile
 +++ b/Makefile
-@@ -128,7 +128,7 @@
- hol.sh: pa_j.cmo ${HOLSRC} bignum.cmo hol_loader.cmo update_database.ml
+@@ -179,7 +179,7 @@ hol.sh: pa_j.cmo ${HOLSRC} bignum.cmo hol_loader.cmo update_database.ml \
+         hol_4.sh hol_4.14.sh $(wildcard opam) | $(CONFIG_FILE)
  	if [ `uname` = "Linux" ] || [ `uname` = "Darwin" ] ; then \
  		if [ ${OCAML_UNARY_VERSION} = "5" ] || [ ${OCAML_VERSION} = "4.14" ] ; then \
 -			ocamlfind ocamlmktop -package zarith -o ocaml-hol zarith.cma bignum.cmo hol_loader.cmo ; \
 +			ocamlfind ocamlmktop -package zarith,findlib -o ocaml-hol zarith.cma bignum.cmo hol_loader.cmo ; \
- 			sed "s^__DIR__^`pwd`^g; s^__USE_MODULE__^$(HOLLIGHT_USE_MODULE)^g" hol_4.14.sh > hol.sh ; \
+ 			sed "s^__DIR__^`pwd`^g; s^__USE_MODULE__^$(HOLLIGHT_USE_MODULE)^g; s^__VERSION__^$(HOLLIGHT_VERSION)^g; s^__COMMIT__^$(HOLLIGHT_COMMIT)^g" hol_4.14.sh > hol.sh ; \
  		else \
  			ocamlmktop -o ocaml-hol nums.cma bignum.cmo hol_loader.cmo ; \
diff --git a/pkgs/by-name/ho/hol_light/package.nix b/pkgs/by-name/ho/hol_light/package.nix
index 47061b8237e8..8e998e9c9b12 100644
--- a/pkgs/by-name/ho/hol_light/package.nix
+++ b/pkgs/by-name/ho/hol_light/package.nix
@@ -7,6 +7,8 @@
   ocamlPackages,
   ledit,
   bash,
+  nix-update-script,
+  versionCheckHook,
 }:
 
 let
@@ -35,15 +37,15 @@ let
   ];
 in
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hol_light";
-  version = "0-unstable-2026-09-02";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "jrh13";
     repo = "hol-light";
-    rev = "72f2059e632021b940636156925a7500a3f253fd";
-    hash = "sha256-oLIqXHwukYyJBgbglIWVcY6S5fJoWnefxMQmcwoOpek=";
+    tag = "Release-${finalAttrs.version}";
+    hash = "sha256-tDkWP0sD9akbIyiRKWfXMx/V+XX/4OYlQA2QahRkI5I=";
   };
 
   patches = [
@@ -99,6 +101,9 @@ stdenv.mkDerivation {
     sed "s^__DIR__^$out/lib/hol_light^g; s^__USE_MODULE__^1^g" hol_4.14.sh \
       > "$out/lib/hol_light/hol.sh"
     chmod +x "$out/lib/hol_light/hol.sh"
+    # Fill in the version printed by `hol_light -version`.
+    sed -i "s^__VERSION__^${finalAttrs.version}^g; s^__COMMIT__^tag ${finalAttrs.src.tag}^g" \
+      "$out/lib/hol_light/hol.sh"
     # Add the findlib site-lib so the toplevel can `#use "topfind"`.
     substituteInPlace "$out/lib/hol_light/hol.sh" \
       --replace-fail '-init ''${HOL_ML_PATH} -I ''${HOLLIGHT_DIR}' \
@@ -118,6 +123,14 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=Release-([\\d.]+)" ];
+  };
+
   meta = {
     description = "Interactive theorem prover based on Higher-Order Logic";
     homepage = "http://www.cl.cam.ac.uk/~jrh13/hol-light/";
@@ -130,4 +143,4 @@ stdenv.mkDerivation {
       mkannwischer
     ];
   };
-}
+})
