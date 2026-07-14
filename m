From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] coqPackages: stop building from coq-packages.nix for >= 9
Date: Tue, 14 Jul 2026 13:28:44 +0000
Message-ID: <541797.patch.124e44e7fa9a@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797/commits/124e44e7fa9a3f7079de8ca8b14a194be84811a0
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce aliases.

coqPackages.rocq-core: introduce as alias of coq for Coq < 9

To facilitate the merging of coq-modules and rocq-modules derivations.
---
 doc/languages-frameworks/rocq.section.md      |  11 +-
 .../science/logic/coq/default.nix             |   2 +
 .../rocq-modules/coq-elpi/default.nix         |  42 ++--
 pkgs/top-level/all-packages.nix               |  31 ++-
 pkgs/top-level/coq-packages.nix               |  12 +-
 pkgs/top-level/rocq-packages.nix              | 208 +++++++++++++++++-
 6 files changed, 246 insertions(+), 60 deletions(-)

diff --git a/doc/languages-frameworks/rocq.section.md b/doc/languages-frameworks/rocq.section.md
index 8346d208b123..4133a3dee8a3 100644
--- a/doc/languages-frameworks/rocq.section.md
+++ b/doc/languages-frameworks/rocq.section.md
@@ -3,11 +3,12 @@
 Note that "The Rocq Prover" (Rocq for short) is the new name of the
 proof assistant formerly known as Coq. The `coq` and `coqPackages`
 derivations currently remain for both older versions of Coq, but also
-some versions of Rocq during the renaming transition. In the latter
-case, the `coq` derivation encompasses the compatibility binaries
-(`coqtop`, `coqc`, etc.) in addition to the `rocq` binary. The packages
-only in `coqPackages` are the ones which currently still depend on these
-compatibility binaries.
+as compatibility aliases for some versions of Rocq. In both cases, the
+`coq` and `rocq-core` attributes exist. In the case of Coq (< 9),
+`rocq-core` is just an alias for `coq`, while in the case of Rocq (>= 9),
+`rocq-core` is the main Rocq derivation, while `coq` provides
+compatibility binaries (`coqc`, `coqtop`, etc.) for packages that still
+depend on them.
 
 ## Rocq derivation: `rocq-core` {#rocq-derivation-rocq}
 
diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
index 39c8278a232e..70326bbdf59e 100644
--- a/pkgs/applications/science/logic/coq/default.nix
+++ b/pkgs/applications/science/logic/coq/default.nix
@@ -100,6 +100,7 @@ let
   version = fetched.version;
   coq-version =
     args.coq-version or (if version != "dev" then lib.versions.majorMinor version else "dev");
+  rocq-version = coq-version;
   coqAtLeast = v: coq-version == "dev" || lib.versionAtLeast coq-version v;
   buildIde = args.buildIde or (coqAtLeast "8.10" && !coqAtLeast "8.14");
   csdpPatch = lib.optionalString (csdp != null) ''
@@ -161,6 +162,7 @@ let
 
     passthru = {
       inherit coq-version;
+      inherit rocq-version;
       inherit ocamlPackages ocamlNativeBuildInputs;
       inherit ocamlPropagatedBuildInputs;
       # For compatibility
diff --git a/pkgs/development/rocq-modules/coq-elpi/default.nix b/pkgs/development/rocq-modules/coq-elpi/default.nix
index bd751ed9d7fd..dd9ef20d8bd7 100644
--- a/pkgs/development/rocq-modules/coq-elpi/default.nix
+++ b/pkgs/development/rocq-modules/coq-elpi/default.nix
@@ -139,29 +139,21 @@ let
       propagatedBuildInputs = o.propagatedBuildInputs ++ [ stdlib ];
     }
   );
-  patched-derivation4 = patched-derivation3.overrideAttrs (
-    o:
-    lib.optionalAttrs (o.version != null && (o.version == "dev" || lib.versions.isGe "2.5.0" o.version))
-      {
-        configurePhase = ''
-          make dune-files || true
-        '';
-        buildPhase = ''
-          dune build -p rocq-elpi @install ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
-        '';
-        installPhase = ''
-          dune install --root . rocq-elpi --prefix=$out --libdir $OCAMLFIND_DESTDIR
-          mkdir $out/lib/coq/
-          mv $OCAMLFIND_DESTDIR/coq $out/lib/coq/${coq.coq-version}
-        '';
-      }
-  );
 in
-# this is just a wrapper for rocqPackages.stdlib for Rocq >= 9.0
-if coq.rocqPackages ? rocq-elpi then
-  coq.rocqPackages.rocq-elpi.override {
-    inherit version elpi-version;
-    inherit (coq.rocqPackages) rocq-core;
-  }
-else
-  patched-derivation4
+patched-derivation3.overrideAttrs (
+  o:
+  lib.optionalAttrs (o.version != null && (o.version == "dev" || lib.versions.isGe "2.5.0" o.version))
+    {
+      configurePhase = ''
+        make dune-files || true
+      '';
+      buildPhase = ''
+        dune build -p rocq-elpi @install ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+      '';
+      installPhase = ''
+        dune install --root . rocq-elpi --prefix=$out --libdir $OCAMLFIND_DESTDIR
+        mkdir $out/lib/coq/
+        mv $OCAMLFIND_DESTDIR/coq $out/lib/coq/${coq.coq-version}
+      '';
+    }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31b099b7e026..c2e0ae404ef3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10247,6 +10247,20 @@ with pkgs;
     rocq-core
     ;
 
+  inherit (rocqPackages) coq;
+
+  # Deprecated aliases
+
+  coqPackages = rocqPackages;
+  coqPackages_9_0 = rocqPackages_9_0;
+  coq_9_0 = rocqPackages_9_0.coq;
+  coqPackages_9_1 = rocqPackages_9_1;
+  coq_9_1 = rocqPackages_9_1.coq;
+  coqPackages_9_2 = rocqPackages_9_2;
+  coq_9_2 = rocqPackages_9_2.coq;
+  coqPackages_9_3 = rocqPackages_9_3;
+  coq_9_3 = rocqPackages_9_3.coq;
+
   inherit
     (callPackage ./coq-packages.nix {
       inherit (ocaml-ng)
@@ -10256,13 +10270,6 @@ with pkgs;
         ocamlPackages_4_14
         ocamlPackages_5_5
         ;
-      inherit
-        rocqPackages_9_0
-        rocqPackages_9_1
-        rocqPackages_9_2
-        rocqPackages_9_3
-        rocqPackages
-        ;
     })
     mkCoqPackages
     coqPackages_8_7
@@ -10293,16 +10300,6 @@ with pkgs;
     coq_8_19
     coqPackages_8_20
     coq_8_20
-    coqPackages_9_0
-    coq_9_0
-    coqPackages_9_1
-    coq_9_1
-    coqPackages_9_2
-    coq_9_2
-    coqPackages_9_3
-    coq_9_3
-    coqPackages
-    coq
     ;
 
   ekrhyper = callPackage ../applications/science/logic/ekrhyper {
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 8273903e6696..1faa8097f120 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -65,6 +65,8 @@ let
         };
       });
 
+      rocq-core = coq;
+
       contribs = lib.recurseIntoAttrs (callPackage ../development/rocq-modules/contribs { });
 
       aac-tactics = callPackage ../development/rocq-modules/aac-tactics { };
@@ -346,10 +348,6 @@ rec {
   coqPackages_8_18 = mkCoqPackages (mkCoq "8.18" { });
   coqPackages_8_19 = mkCoqPackages (mkCoq "8.19" { });
   coqPackages_8_20 = mkCoqPackages (mkCoq "8.20" { });
-  coqPackages_9_0 = mkCoqPackages (mkCoq "9.0" rocqPackages_9_0);
-  coqPackages_9_1 = mkCoqPackages (mkCoq "9.1" rocqPackages_9_1);
-  coqPackages_9_2 = mkCoqPackages (mkCoq "9.2" rocqPackages_9_2);
-  coqPackages_9_3 = mkCoqPackages (mkCoq "9.3" rocqPackages_9_3);
 
   coq_8_7 = coqPackages_8_7.coq;
   coq_8_8 = coqPackages_8_8.coq;
@@ -365,11 +363,5 @@ rec {
   coq_8_18 = coqPackages_8_18.coq;
   coq_8_19 = coqPackages_8_19.coq;
   coq_8_20 = coqPackages_8_20.coq;
-  coq_9_0 = coqPackages_9_0.coq;
-  coq_9_1 = coqPackages_9_1.coq;
-  coq_9_2 = coqPackages_9_2.coq;
-  coq_9_3 = coqPackages_9_3.coq;
 
-  coqPackages = lib.recurseIntoAttrs coqPackages_9_1;
-  coq = coqPackages.coq;
 }
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 9017ae369901..ec75c9eafc7e 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -9,6 +9,7 @@
   ocamlPackages_5_5,
   fetchpatch,
   makeWrapper,
+  coq2html,
 }@args:
 let
   lib = import ../build-support/rocq/extra-lib.nix { inherit (args) lib; };
@@ -36,38 +37,239 @@ let
       };
       mkRocqDerivation = lib.makeOverridable (callPackage ../build-support/rocq { });
 
+      coq = callPackage ../applications/science/logic/coq {
+        ocamlPackages_4_09 = null;
+        ocamlPackages_4_10 = null;
+        ocamlPackages_4_12 = null;
+        inherit ocamlPackages_4_14 ocamlPackages_5_5;
+        inherit (rocq-core) version;
+      };
+
+      mkCoqDerivation =
+        args:
+        self.mkRocqDerivation (
+          {
+            useCoq = true;
+            namePrefix = [ "coq" ];
+          }
+          // args
+        );
+
+
+      contribs = lib.recurseIntoAttrs (callPackage ../development/rocq-modules/contribs { });
+
+      aac-tactics = callPackage ../development/rocq-modules/aac-tactics { };
+      addition-chains = callPackage ../development/rocq-modules/addition-chains { };
+      async-test = callPackage ../development/rocq-modules/async-test { };
+      atbr = callPackage ../development/rocq-modules/atbr { };
+      autosubst = callPackage ../development/rocq-modules/autosubst { };
+      autosubst-ocaml = callPackage ../development/rocq-modules/autosubst-ocaml { };
+      bbv = callPackage ../development/rocq-modules/bbv { };
       bignums = callPackage ../development/rocq-modules/bignums { };
+      CakeMLExtraction = callPackage ../development/rocq-modules/CakeMLExtraction { };
+      category-theory = callPackage ../development/rocq-modules/category-theory { };
+      ceres = callPackage ../development/rocq-modules/ceres { };
+      ceres-bs = callPackage ../development/rocq-modules/ceres-bs { };
+      CertiRocq = callPackage ../development/rocq-modules/CertiRocq { };
+      Cheerios = callPackage ../development/rocq-modules/Cheerios { };
+      coinduction = callPackage ../development/rocq-modules/coinduction { };
+      CoLoR = callPackage ../development/rocq-modules/CoLoR { };
+      compcert = callPackage ../development/rocq-modules/compcert {
+        inherit
+          fetchpatch
+          makeWrapper
+          coq2html
+          lib
+          stdenv
+          ;
+      };
+      ConCert = callPackage ../development/rocq-modules/ConCert { };
+      coq-bits = callPackage ../development/rocq-modules/coq-bits { };
+      coq-hammer = callPackage ../development/rocq-modules/coq-hammer { };
+      coq-hammer-tactics = callPackage ../development/rocq-modules/coq-hammer/tactics.nix { };
+      CoqMatrix = callPackage ../development/rocq-modules/coq-matrix { };
+      coq-haskell = callPackage ../development/rocq-modules/coq-haskell { };
+      coq-lsp = callPackage ../development/rocq-modules/coq-lsp { };
+      coq-record-update = callPackage ../development/rocq-modules/coq-record-update { };
+      coq-tactical = callPackage ../development/rocq-modules/coq-tactical { };
+      coqeal = callPackage ../development/rocq-modules/coqeal (
+        lib.optionalAttrs (lib.versions.range "8.13" "8.14" self.coq.coq-version) {
+          bignums = self.bignums.override { version = "${self.coq.coq-version}.0"; };
+        }
+      );
+      coqhammer = callPackage ../development/rocq-modules/coqhammer { };
+      coqide = callPackage ../development/rocq-modules/coqide { };
+      coqprime = callPackage ../development/rocq-modules/coqprime { };
+      coqtail-math = callPackage ../development/rocq-modules/coqtail-math { };
+      coquelicot = callPackage ../development/rocq-modules/coquelicot { };
+      coqutil = callPackage ../development/rocq-modules/coqutil { };
+      coqfmt = callPackage ../development/rocq-modules/coqfmt { };
+      corn = callPackage ../development/rocq-modules/corn { };
+      deriving = callPackage ../development/rocq-modules/deriving { };
+      dpdgraph = callPackage ../development/rocq-modules/dpdgraph { };
+      ElmExtraction = callPackage ../development/rocq-modules/ElmExtraction { };
+      equations = callPackage ../development/rocq-modules/equations { };
+      ExtLib = callPackage ../development/rocq-modules/ExtLib { };
+      extructures = callPackage ../development/rocq-modules/extructures { };
+      fcsl-pcm = callPackage ../development/rocq-modules/fcsl-pcm { };
+      flocq = callPackage ../development/rocq-modules/flocq { };
+      fourcolor = callPackage ../development/rocq-modules/fourcolor { };
+      gaia = callPackage ../development/rocq-modules/gaia { };
+      gaia-hydras = callPackage ../development/rocq-modules/gaia-hydras { };
+      gappalib = callPackage ../development/rocq-modules/gappalib { };
+      goedel = callPackage ../development/rocq-modules/goedel { };
+      graph-theory = callPackage ../development/rocq-modules/graph-theory { };
+      heq = callPackage ../development/rocq-modules/heq { };
       hierarchy-builder = callPackage ../development/rocq-modules/hierarchy-builder { };
+      high-school-geometry = callPackage ../development/rocq-modules/high-school-geometry { };
+      HoTT = callPackage ../development/rocq-modules/HoTT { };
+      http = callPackage ../development/rocq-modules/http { };
+      hydra-battles = callPackage ../development/rocq-modules/hydra-battles { };
+      interval = callPackage ../development/rocq-modules/interval { };
+      InfSeqExt = callPackage ../development/rocq-modules/InfSeqExt { };
       iris = callPackage ../development/rocq-modules/iris { };
+      iris-named-props = callPackage ../development/rocq-modules/iris-named-props { };
+      itauto = callPackage ../development/rocq-modules/itauto { };
+      ITree = callPackage ../development/rocq-modules/ITree { };
+      itree-io = callPackage ../development/rocq-modules/itree-io { };
+      jasmin = callPackage ../development/rocq-modules/jasmin { };
+      json = callPackage ../development/rocq-modules/json { };
+      lemma-overloading = callPackage ../development/rocq-modules/lemma-overloading { };
+      LibHyps = callPackage ../development/rocq-modules/LibHyps { };
+      libvalidsdp = self.validsdp.libvalidsdp;
+      ltac2 = callPackage ../development/rocq-modules/ltac2 { };
+      math-classes = callPackage ../development/rocq-modules/math-classes { };
       mathcomp = callPackage ../development/rocq-modules/mathcomp { };
+      ssreflect = self.mathcomp.ssreflect;
       mathcomp-boot = self.mathcomp.boot;
       mathcomp-order = self.mathcomp.order;
-      ssreflect = self.mathcomp.ssreflect;
       mathcomp-ssreflect = self.mathcomp.ssreflect;
       mathcomp-finite-group = self.mathcomp.finite-group;
-      mathcomp-fingroup = self.mathcomp-finite-group;
+      mathcomp-fingroup = self.mathcomp.finite-group;
       mathcomp-algebra = self.mathcomp.algebra;
       mathcomp-solvable = self.mathcomp.solvable;
       mathcomp-field = self.mathcomp.field;
       mathcomp-group-representation = self.mathcomp.group-representation;
-      mathcomp-character = self.mathcomp-group-representation;
+      mathcomp-character = self.mathcomp.group-representation;
+      mathcomp-abel = callPackage ../development/rocq-modules/mathcomp-abel { };
+      mathcomp-algebra-tactics = callPackage ../development/rocq-modules/mathcomp-algebra-tactics { };
       mathcomp-analysis = callPackage ../development/rocq-modules/mathcomp-analysis { };
       mathcomp-analysis-stdlib = self.mathcomp-analysis.analysis-stdlib;
+      mathcomp-apery = callPackage ../development/rocq-modules/mathcomp-apery { };
       mathcomp-bigenough = callPackage ../development/rocq-modules/mathcomp-bigenough { };
       mathcomp-classical = self.mathcomp-analysis.classical;
       mathcomp-experimental-reals = self.mathcomp-analysis.experimental-reals;
       mathcomp-finmap = callPackage ../development/rocq-modules/mathcomp-finmap { };
+      mathcomp-infotheo = callPackage ../development/rocq-modules/mathcomp-infotheo { };
       mathcomp-real-closed = callPackage ../development/rocq-modules/mathcomp-real-closed { };
       mathcomp-reals = self.mathcomp-analysis.reals;
       mathcomp-reals-stdlib = self.mathcomp-analysis.reals-stdlib;
+      mathcomp-tarjan = callPackage ../development/rocq-modules/mathcomp-tarjan { };
+      mathcomp-word = callPackage ../development/rocq-modules/mathcomp-word { };
+      mathcomp-zify = callPackage ../development/rocq-modules/mathcomp-zify { };
+      MenhirLib = callPackage ../development/rocq-modules/MenhirLib { };
+      metacoq = callPackage ../development/rocq-modules/metacoq { };
+      metacoq-utils = self.metacoq.utils;
+      metacoq-common = self.metacoq.common;
+      metacoq-template-coq = self.metacoq.template-coq;
+      metacoq-pcuic = self.metacoq.pcuic;
+      metacoq-safechecker = self.metacoq.safechecker;
+      metacoq-template-pcuic = self.metacoq.template-pcuic;
+      metacoq-erasure = self.metacoq.erasure;
+      metacoq-quotation = self.metacoq.quotation;
+      metacoq-safechecker-plugin = self.metacoq.safechecker-plugin;
+      metacoq-erasure-plugin = self.metacoq.erasure-plugin;
+      metacoq-translations = self.metacoq.translations;
+      metalib = callPackage ../development/rocq-modules/metalib { };
+      metarocq = callPackage ../development/rocq-modules/metarocq { };
+      metarocq-utils = self.metarocq.utils;
+      metarocq-common = self.metarocq.common;
+      metarocq-template-rocq = self.metarocq.template-rocq;
+      metarocq-pcuic = self.metarocq.pcuic;
+      metarocq-safechecker = self.metarocq.safechecker;
+      metarocq-template-pcuic = self.metarocq.template-pcuic;
+      metarocq-erasure = self.metarocq.erasure;
+      metarocq-quotation = self.metarocq.quotation;
+      metarocq-safechecker-plugin = self.metarocq.safechecker-plugin;
+      metarocq-erasure-plugin = self.metarocq.erasure-plugin;
+      metarocq-translations = self.metarocq.translations;
       micromega-plugin = callPackage ../development/rocq-modules/micromega-plugin { };
+      mtac2 = callPackage ../development/rocq-modules/mtac2 { };
+      multinomials = callPackage ../development/rocq-modules/multinomials { };
+      odd-order = callPackage ../development/rocq-modules/odd-order { };
+      Ordinal = callPackage ../development/rocq-modules/Ordinal { };
+      paco = callPackage ../development/rocq-modules/paco { };
+      paramcoq = callPackage ../development/rocq-modules/paramcoq { };
+      parsec = callPackage ../development/rocq-modules/parsec { };
       parseque = callPackage ../development/rocq-modules/parseque { };
+      pocklington = callPackage ../development/rocq-modules/pocklington { };
+      QuickChick = callPackage ../development/rocq-modules/QuickChick { };
+      reglang = callPackage ../development/rocq-modules/reglang { };
       relation-algebra = callPackage ../development/rocq-modules/relation-algebra { };
+      rewriter = callPackage ../development/rocq-modules/rewriter { };
       rocq-elpi = callPackage ../development/rocq-modules/rocq-elpi { };
+      coq-elpi = self.rocq-elpi;
       rocqnavi = callPackage ../development/rocq-modules/rocqnavi { };
+      RustExtraction = callPackage ../development/rocq-modules/RustExtraction { };
+      semantics = callPackage ../development/rocq-modules/semantics { };
+      serapi = callPackage ../development/rocq-modules/serapi { };
+      simple-io = callPackage ../development/rocq-modules/simple-io { };
+      smpl = callPackage ../development/rocq-modules/smpl { };
+      smtcoq = callPackage ../development/rocq-modules/smtcoq { };
+      ssprove = callPackage ../development/rocq-modules/ssprove { };
+      stalmarck-tactic = callPackage ../development/rocq-modules/stalmarck { };
+      stalmarck = self.stalmarck-tactic.stalmarck;
       stdlib = callPackage ../development/rocq-modules/stdlib { };
       stdpp = callPackage ../development/rocq-modules/stdpp { };
+      StructTact = callPackage ../development/rocq-modules/StructTact { };
+      tlc = callPackage ../development/rocq-modules/tlc { };
+      topology = callPackage ../development/rocq-modules/topology { };
+      trakt = callPackage ../development/rocq-modules/trakt { };
+      TypedExtraction = callPackage ../development/rocq-modules/TypedExtraction { };
+      TypedExtraction-common = self.TypedExtraction.common;
+      TypedExtraction-elm = self.TypedExtraction.elm;
+      TypedExtraction-rust = self.TypedExtraction.rust;
+      TypedExtraction-plugin = self.TypedExtraction.plugin;
+      unicoq = callPackage ../development/rocq-modules/unicoq { };
+      validsdp = callPackage ../development/rocq-modules/validsdp { };
+      vcfloat = callPackage ../development/rocq-modules/vcfloat (
+        lib.optionalAttrs (lib.versions.range "8.16" "8.18" self.coq.version) {
+          interval = self.interval.override { version = "4.9.0"; };
+        }
+      );
+      Velisarios = callPackage ../development/rocq-modules/Velisarios { };
+      Verdi = callPackage ../development/rocq-modules/Verdi { };
+      verified-extraction = callPackage ../development/rocq-modules/verified-extraction { };
+      Vpl = callPackage ../development/rocq-modules/Vpl { };
+      VplTactic = callPackage ../development/rocq-modules/VplTactic { };
       vsrocq-language-server = callPackage ../development/rocq-modules/vsrocq-language-server { };
+      VST = callPackage ../development/rocq-modules/VST (
+        (lib.optionalAttrs (lib.versionAtLeast self.coq.version "8.14") {
+          compcert = self.compcert.override {
+            version =
+              with lib.versions;
+              lib.switch self.coq.version [
+                {
+                  case = range "8.15" "8.18";
+                  out = "3.13.1";
+                }
+                {
+                  case = isEq "8.14";
+                  out = "3.11";
+                }
+              ] null;
+          };
+        })
+        // (lib.optionalAttrs (lib.versions.isEq self.coq.coq-version "8.13") {
+          ITree = self.ITree.override {
+            version = "4.0.0";
+            paco = self.paco.override { version = "4.1.2"; };
+          };
+        })
+      );
+      wasmcert = callPackage ../development/rocq-modules/wasmcert { };
+      waterproof = callPackage ../development/rocq-modules/waterproof { };
+      zorns-lemma = callPackage ../development/rocq-modules/zorns-lemma { };
 
       filterPackages = doesFilter: if doesFilter then filterRocqPackages self else self;
     };
