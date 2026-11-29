From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.goblint-cil: 2.1.1 -> 2.2.1
Date: Sun, 29 Nov 2026 04:15:24 +0000
Message-ID: <594879.patch.89b55abe6331@nixpkgs.nixlore.dev>
In-Reply-To: <594879@nixpkgs.nixlore.dev>
References: <594879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594879/commits/89b55abe633102687dc50a012be5c33d89409c31
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fix the cilly cli tool, wrapping it and setting arguments so it properly runs
---
 .../ocaml-modules/goblint-cil/default.nix     | 37 +++++++++++++++----
 1 file changed, 30 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/goblint-cil/default.nix b/pkgs/development/ocaml-modules/goblint-cil/default.nix
index 552585e1d0d2..c0932aed79e1 100644
--- a/pkgs/development/ocaml-modules/goblint-cil/default.nix
+++ b/pkgs/development/ocaml-modules/goblint-cil/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildDunePackage,
-  fetchFromGitHub,
+  fetchurl,
   hevea,
   zarith,
   dune-configurator,
@@ -12,26 +12,27 @@
   cppo,
   gcc,
   perl,
+  makeWrapper,
+  versionCheckHook,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "goblint-cil";
-  version = "2.1.1";
+  version = "2.2.1";
 
   minimalOCamlVersion = "4.12";
   __structuredAttrs = true;
 
-  src = fetchFromGitHub {
-    owner = "goblint";
-    repo = "cil";
-    tag = finalAttrs.version;
-    hash = "sha256-nfu8LqTNyx/pkTlAHSay8q3KSYQ+asNAnnZjPUhkNwg=";
+  src = fetchurl {
+    url = "https://github.com/goblint/cil/releases/download/${finalAttrs.version}/goblint-cil-${finalAttrs.version}.tbz";
+    hash = "sha256-wfq1wg7tc7LwIMBYta6IL8MUZdEztaBtxjuBFNik+ZE=";
   };
 
   nativeBuildInputs = [
     hevea
     cppo
     gcc
+    makeWrapper
   ];
 
   propagatedBuildInputs = [
@@ -45,12 +46,34 @@ buildDunePackage (finalAttrs: {
   ];
 
   # Currently broken, doesn't properly pass all tests, fails with many compile errors
+  # Need to properly investigate, may be how it calls the wrapped gcc/whether
+  # cilly.native needs to be wrapped like a compiler itself
   doCheck = false;
 
+  postInstall = ''
+    substituteInPlace $out/bin/cilly --replace-fail \
+      '$FindBin::RealBin/../lib/perl5' \
+      "''${OCAMLFIND_DESTDIR}perl5"
+    substituteInPlace $OCAMLFIND_DESTDIR/perl5/App/Cilly/CilConfig.pm \
+      --replace-fail "gcc" "${lib.getExe gcc}"
+  '';
+
+  propagatedBuildOutputs = [ ];
+
+  postFixup = ''
+    wrapProgram $out/bin/cilly.native \
+      --prefix OCAMLPATH : $OCAMLPATH \
+      --prefix OCAMLPATH : $OCAMLFIND_DESTDIR
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "Front-end for the C programming language that facilitates program analysis and transformation";
     homepage = "https://goblint.github.io/cil/";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.sempiternal-aurora ];
+    mainProgram = "cilly";
   };
 })
