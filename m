From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] rocqPackages.mathcomp: merge with coqPackages.mathcomp
Date: Tue, 14 Jul 2026 13:28:32 +0000
Message-ID: <541797.patch.853cde0e7798@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797/commits/853cde0e779827b3f7fd1d8017ce74f348aa8ad2
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make dependency on micromega-plugin optional for compatibility with
versions < 9.
---
 doc/languages-frameworks/rocq.section.md      |   2 +-
 .../coq-modules/fourcolor/default.nix         |   2 +-
 pkgs/development/coq-modules/gaia/default.nix |   2 +-
 .../coq-modules/graph-theory/default.nix      |   2 +-
 .../mathcomp-real-closed/default.nix          |   2 +-
 .../coq-modules/mathcomp-word/default.nix     |   2 +-
 .../coq-modules/mathcomp/default.nix          | 285 ------------------
 .../coq-modules/multinomials/default.nix      |   2 +-
 .../coq-modules/odd-order/default.nix         |   6 +-
 .../rocq-modules/mathcomp/default.nix         |  95 +++++-
 pkgs/top-level/coq-packages.nix               |  10 +-
 pkgs/top-level/rocq-packages.nix              |   2 +
 12 files changed, 105 insertions(+), 307 deletions(-)
 delete mode 100644 pkgs/development/coq-modules/mathcomp/default.nix

diff --git a/doc/languages-frameworks/rocq.section.md b/doc/languages-frameworks/rocq.section.md
index 6aec9e804c26..8346d208b123 100644
--- a/doc/languages-frameworks/rocq.section.md
+++ b/doc/languages-frameworks/rocq.section.md
@@ -130,7 +130,7 @@ mkRocqDerivation {
     mathcomp.boot
     mathcomp.algebra
     mathcomp-finmap
-    mathcomp.fingroup
+    mathcomp.finite-group
     mathcomp-bigenough
   ];
 
diff --git a/pkgs/development/coq-modules/fourcolor/default.nix b/pkgs/development/coq-modules/fourcolor/default.nix
index 8359575a4e32..198c7d4bac42 100644
--- a/pkgs/development/coq-modules/fourcolor/default.nix
+++ b/pkgs/development/coq-modules/fourcolor/default.nix
@@ -49,7 +49,7 @@ mkCoqDerivation {
 
   propagatedBuildInputs = [
     mathcomp.boot
-    mathcomp.fingroup
+    mathcomp.finite-group
     mathcomp.algebra
   ];
 
diff --git a/pkgs/development/coq-modules/gaia/default.nix b/pkgs/development/coq-modules/gaia/default.nix
index b048fe833367..c66bf8498920 100644
--- a/pkgs/development/coq-modules/gaia/default.nix
+++ b/pkgs/development/coq-modules/gaia/default.nix
@@ -46,7 +46,7 @@ mkCoqDerivation {
 
   propagatedBuildInputs = [
     mathcomp.boot
-    mathcomp.fingroup
+    mathcomp.finite-group
     mathcomp.algebra
     stdlib
   ];
diff --git a/pkgs/development/coq-modules/graph-theory/default.nix b/pkgs/development/coq-modules/graph-theory/default.nix
index 6bf11119580d..0473fd29ff5e 100644
--- a/pkgs/development/coq-modules/graph-theory/default.nix
+++ b/pkgs/development/coq-modules/graph-theory/default.nix
@@ -51,7 +51,7 @@ mkCoqDerivation {
   propagatedBuildInputs = [
     mathcomp.algebra
     mathcomp-finmap
-    mathcomp.fingroup
+    mathcomp.finite-group
     fourcolor
     stdlib
   ]
diff --git a/pkgs/development/coq-modules/mathcomp-real-closed/default.nix b/pkgs/development/coq-modules/mathcomp-real-closed/default.nix
index 1d079f651347..66ed71c61b42 100644
--- a/pkgs/development/coq-modules/mathcomp-real-closed/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-real-closed/default.nix
@@ -64,7 +64,7 @@ let
       mathcomp.ssreflect
       mathcomp.algebra
       mathcomp.field
-      mathcomp.fingroup
+      mathcomp.finite-group
       mathcomp.solvable
       mathcomp-bigenough
     ];
diff --git a/pkgs/development/coq-modules/mathcomp-word/default.nix b/pkgs/development/coq-modules/mathcomp-word/default.nix
index 0aa95dd0fead..42c411a43d87 100644
--- a/pkgs/development/coq-modules/mathcomp-word/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-word/default.nix
@@ -81,7 +81,7 @@ mkCoqDerivation {
   propagatedBuildInputs = [
     mathcomp.algebra
     mathcomp.ssreflect
-    mathcomp.fingroup
+    mathcomp.finite-group
     stdlib
   ];
 
diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
deleted file mode 100644
index c7c7334dc152..000000000000
--- a/pkgs/development/coq-modules/mathcomp/default.nix
+++ /dev/null
@@ -1,285 +0,0 @@
-############################################################################
-# This file mainly provides the `mathcomp` derivation, which is            #
-# essentially a meta-package containing all core mathcomp libraries        #
-# (ssreflect fingroup algebra solvable field character). They can be       #
-# accessed individually through the passthrough attributes of mathcomp     #
-# bearing the same names (mathcomp.ssreflect, etc).                        #
-############################################################################
-# Compiling a custom version of mathcomp using `mathcomp.override`.        #
-# This is the replacement for the former `mathcomp_ config` function.      #
-# See the documentation at doc/languages-frameworks/coq.section.md.        #
-############################################################################
-
-{
-  lib,
-  ncurses,
-  graphviz,
-  lua,
-  fetchzip,
-  mkCoqDerivation,
-  withDoc ? false,
-  single ? false,
-  coq,
-  hierarchy-builder,
-  stdlib,
-  version ? null,
-}@args:
-
-let
-  repo = "math-comp";
-  owner = "math-comp";
-  withDoc = single && (args.withDoc or false);
-  defaultVersion =
-    let
-      case = case: out: { inherit case out; };
-      inherit (lib.versions) range;
-    in
-    lib.switch coq.coq-version [
-      (case (range "8.20" "9.1") "2.5.0")
-      (case (range "8.20" "9.1") "2.4.0")
-      (case (range "8.19" "9.0") "2.3.0")
-      (case (range "8.17" "8.20") "2.2.0")
-      (case (range "8.17" "8.18") "2.1.0")
-      (case (range "8.17" "8.18") "2.0.0")
-      (case (range "8.19" "8.20") "1.19.0")
-      (case (range "8.17" "8.18") "1.18.0")
-      (case (range "8.15" "8.18") "1.17.0")
-      (case (range "8.13" "8.18") "1.16.0")
-      (case (range "8.14" "8.16") "1.15.0")
-      (case (range "8.11" "8.15") "1.14.0")
-      (case (range "8.11" "8.15") "1.13.0")
-      (case (range "8.10" "8.13") "1.12.0")
-      (case (range "8.7" "8.12") "1.11.0")
-      (case (range "8.7" "8.11") "1.10.0")
-      (case (range "8.7" "8.11") "1.9.0")
-      (case (range "8.7" "8.9") "1.8.0")
-      (case (range "8.6" "8.9") "1.7.0")
-      (case (range "8.5" "8.7") "1.6.4")
-    ] null;
-  release = {
-    "2.5.0".hash = "sha256-M/6IP4WhTQ4j2Bc8nXBXjSjWO08QzNIYI+a2owfOh+8=";
-    "2.4.0".hash = "sha256-A1XgLLwZRvKS8QyceCkSQa7ue6TYyf5fMft5gSx9NOs=";
-    "2.3.0".hash = "sha256-wa6OBig8rhAT4iwupSylyCAMhO69rADa0MQIX5zzL+Q=";
-    "2.2.0".hash = "sha256-SPyWSI5kIP5w7VpgnQ4vnK56yEuWnJylNQOT7M77yoQ=";
-    "2.1.0".hash = "sha256-XDLx0BIkVRkSJ4sGCIE51j3rtkSGemNTs/cdVmTvxqo=";
-    "2.0.0".hash = "sha256-dpOmrHYUXBBS9kmmz7puzufxlbNpIZofpcTvJFLG5DI=";
-    "1.19.0".hash = "sha256-3kxS3qA+7WwQkXoFC/+kq3OEkv4kMEzQ/G3aXPsp1Q4=";
-    "1.18.0".hash = "sha256-mJJ/zvM2WtmBZU3U4oid/zCMvDXei/93v5hwyyqwiiY=";
-    "1.17.0".hash = "sha256-bUfoSTMiW/GzC1jKFay6DRqGzKPuLOSUsO6/wPSFwNg=";
-    "1.16.0".hash = "sha256-gXTKhRgSGeRBUnwdDezMsMKbOvxdffT+kViZ9e1gEz0=";
-    "1.15.0".hash = "sha256:1bp0jxl35ms54s0mdqky15w9af03f3i0n06qk12k4gw1xzvwqv21";
-    "1.14.0".hash = "sha256:07yamlp1c0g5nahkd2gpfhammcca74ga2s6qr7a3wm6y6j5pivk9";
-    "1.13.0".hash = "sha256:0j4cz2y1r1aw79snkcf1pmicgzf8swbaf9ippz0vg99a572zqzri";
-    "1.12.0".hash = "sha256:1ccfny1vwgmdl91kz5xlmhq4wz078xm4z5wpd0jy5rn890dx03wp";
-    "1.11.0".hash = "sha256:06a71d196wd5k4wg7khwqb7j7ifr7garhwkd54s86i0j7d6nhl3c";
-    "1.10.0".hash = "sha256:1b9m6pwxxyivw7rgx82gn5kmgv2mfv3h3y0mmjcjfypi8ydkrlbv";
-    "1.9.0".hash = "sha256:0lid9zaazdi3d38l8042lczb02pw5m9wq0yysiilx891hgq2p81r";
-    "1.8.0".hash = "sha256:07l40is389ih8bi525gpqs3qp4yb2kl11r9c8ynk1ifpjzpnabwp";
-    "1.7.0".hash = "sha256:0wnhj9nqpx2bw6n1l4i8jgrw3pjajvckvj3lr4vzjb3my2lbxdd1";
-    "1.6.4".hash = "sha256:09ww48qbjsvpjmy1g9yhm0rrkq800ffq21p6fjkbwd34qvd82raz";
-    "1.6.1".hash = "sha256:1ilw6vm4dlsdv9cd7kmf0vfrh2kkzr45wrqr8m37miy0byzr4p9i";
-  };
-  releaseRev = v: "mathcomp-${v}";
-
-  # list of core mathcomp packages sorted by dependency order
-  packages = {
-    "boot" = [ ];
-    "order" = [ "boot" ];
-    "fingroup" = [ "boot" ];
-    "ssreflect" = [
-      "boot"
-      "order"
-    ];
-    "algebra" = [
-      "order"
-      "fingroup"
-    ];
-    "solvable" = [ "algebra" ];
-    "field" = [ "solvable" ];
-    "character" = [ "field" ];
-    "all" = [ "character" ];
-  };
-  meta = {
-    homepage = "https://math-comp.github.io/";
-    license = lib.licenses.cecill-b;
-    maintainers = with lib.maintainers; [
-      vbgl
-      jwiegley
-      cohencyril
-    ];
-  };
-
-  mathcomp_ =
-    package:
-    let
-      mathcomp-deps = lib.optionals (package != "single") (map mathcomp_ packages.${package});
-      pkgpath = if package == "single" then "." else package;
-      pname = if package == "single" then "mathcomp" else "mathcomp-${package}";
-      pkgallMake = ''
-        echo "all.v"  > Make
-        echo "-I ." >>   Make
-        echo "-R . mathcomp.all" >> Make
-      '';
-      derivation = mkCoqDerivation (
-        {
-          inherit
-            version
-            pname
-            defaultVersion
-            release
-            releaseRev
-            repo
-            owner
-            meta
-            ;
-
-          mlPlugin = lib.versions.isLe "8.6" coq.coq-version;
-          nativeBuildInputs = lib.optionals withDoc [
-            graphviz
-            lua
-          ];
-          buildInputs = [ ncurses ];
-          propagatedBuildInputs = mathcomp-deps;
-
-          buildFlags = lib.optional withDoc "doc";
-
-          preBuild = ''
-            if [[ -f etc/utils/ssrcoqdep ]]
-            then patchShebangs etc/utils/ssrcoqdep
-            fi
-            if [[ -f etc/buildlibgraph ]]
-            then patchShebangs etc/buildlibgraph
-            fi
-          ''
-          + ''
-            # handle mathcomp < 2.4.0 which had an extra base mathcomp directory
-            test -d mathcomp && cd mathcomp
-            cd ${pkgpath} || cd ssreflect  # before 2.5, boot didn't exist, make it behave as ssreflect
-          ''
-          + lib.optionalString (package == "all") pkgallMake;
-        }
-        // lib.optionalAttrs (package != "single") { passthru = lib.mapAttrs (p: _: mathcomp_ p) packages; }
-        // lib.optionalAttrs withDoc {
-          htmldoc_template = fetchzip {
-            url = "https://github.com/math-comp/math-comp.github.io/archive/doc-1.12.0.zip";
-            hash = "sha256:0y1352ha2yy6k2dl375sb1r68r1qi9dyyy7dyzj5lp9hxhhq69x8";
-          };
-          postBuild = ''
-            cp -rf _build_doc/* .
-            rm -r _build_doc
-          '';
-          postInstall =
-            let
-              tgt = "$out/share/coq/${coq.coq-version}/";
-            in
-            lib.optionalString withDoc ''
-              mkdir -p ${tgt}
-              cp -r htmldoc ${tgt}
-              cp -r $htmldoc_template/htmldoc_template/* ${tgt}/htmldoc/
-            '';
-          buildTargets = "doc";
-          extraInstallFlags = [ "-f Makefile.coq" ];
-        }
-      );
-      patched-derivation1 = derivation.overrideAttrs (
-        o:
-        lib.optionalAttrs
-          (
-            o.pname != null
-            && o.pname == "mathcomp-all"
-            && o.version != null
-            && o.version != "dev"
-            && lib.versions.isLt "1.7" o.version
-          )
-          {
-            preBuild = "";
-            buildPhase = "";
-            installPhase = "echo doing nothing";
-          }
-      );
-      patched-derivation2 = patched-derivation1.overrideAttrs (
-        o:
-        lib.optionalAttrs
-          (
-            lib.versions.isLe "8.7" coq.coq-version || (o.version != "dev" && lib.versions.isLe "1.7" o.version)
-          )
-          {
-            installFlags = o.installFlags ++ [ "-f Makefile.coq" ];
-          }
-      );
-      patched-derivation3 = patched-derivation2.overrideAttrs (
-        o:
-        lib.optionalAttrs (o.version != null && (o.version == "dev" || lib.versions.isGe "2.0.0" o.version))
-          {
-            propagatedBuildInputs = o.propagatedBuildInputs ++ [ hierarchy-builder ];
-          }
-      );
-      patched-derivation4 = patched-derivation3.overrideAttrs (
-        o:
-        lib.optionalAttrs (o.version != null && o.version == "2.3.0") {
-          propagatedBuildInputs = o.propagatedBuildInputs ++ [ stdlib ];
-        }
-      );
-      # boot and order packages didn't exist before 2.5,
-      # so make boot behave as ssreflect then (c.f., above)
-      # and building nothing in order and ssreflect
-      patched-derivation5 = patched-derivation4.overrideAttrs (
-        o:
-        lib.optionalAttrs
-          (
-            lib.elem package [
-              "order"
-              "ssreflect"
-            ]
-            && o.version != null
-            && o.version != "dev"
-            && lib.versions.isLt "2.5" o.version
-          )
-          {
-            preBuild = "";
-            buildPhase = "echo doing nothing";
-            installPhase = "echo doing nothing";
-          }
-      );
-    in
-    patched-derivation5;
-in
-# this is just a wrapper for rocqPackages.mathcomp for Rocq >= 9.0
-if coq.rocqPackages ? mathcomp && version != "2.3.0" && version != "2.4.0" then
-  let
-    mc = coq.rocqPackages.mathcomp.override {
-      inherit version withDoc single;
-      inherit
-        ncurses
-        graphviz
-        lua
-        fetchzip
-        hierarchy-builder
-        ;
-      inherit (coq.rocqPackages) rocq-core micromega-plugin;
-    };
-  in
-  mc
-  // {
-    ssreflect = mkCoqDerivation {
-      inherit
-        version
-        defaultVersion
-        release
-        releaseRev
-        repo
-        owner
-        meta
-        ;
-      pname = "mathcomp-ssreflect";
-      propagatedBuildInputs = [
-        mc.boot
-        mc.order
-      ];
-      preBuild = "cd ssreflect";
-    };
-    fingroup = mc.finite-group;
-    character = mc.group-representation;
-  }
-else
-  mathcomp_ (if single then "single" else "all")
diff --git a/pkgs/development/coq-modules/multinomials/default.nix b/pkgs/development/coq-modules/multinomials/default.nix
index f5add5287c63..5cf9ba36bcb4 100644
--- a/pkgs/development/coq-modules/multinomials/default.nix
+++ b/pkgs/development/coq-modules/multinomials/default.nix
@@ -82,7 +82,7 @@ mkCoqDerivation {
     mathcomp.boot
     mathcomp.algebra
     mathcomp-finmap
-    mathcomp.fingroup
+    mathcomp.finite-group
     mathcomp-bigenough
   ];
 
diff --git a/pkgs/development/coq-modules/odd-order/default.nix b/pkgs/development/coq-modules/odd-order/default.nix
index 675b01928c93..7c9f3044069f 100644
--- a/pkgs/development/coq-modules/odd-order/default.nix
+++ b/pkgs/development/coq-modules/odd-order/default.nix
@@ -2,7 +2,7 @@
   lib,
   coq,
   mkCoqDerivation,
-  mathcomp-character,
+  mathcomp-group-representation,
   version ? null,
 }:
 
@@ -32,7 +32,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch
-      [ coq.coq-version mathcomp-character.version ]
+      [ coq.coq-version mathcomp-group-representation.version ]
       [
         (case (range "9.1" "9.3") (range "2.5" "2.6") "2.4.0")
         (case (range "9.0" "9.1") (range "2.5" "2.5") "2.3.0")
@@ -45,7 +45,7 @@ mkCoqDerivation {
       null;
 
   propagatedBuildInputs = [
-    mathcomp-character
+    mathcomp-group-representation
   ];
 
   meta = {
diff --git a/pkgs/development/rocq-modules/mathcomp/default.nix b/pkgs/development/rocq-modules/mathcomp/default.nix
index 2b35e9ac3426..322e28553ce2 100644
--- a/pkgs/development/rocq-modules/mathcomp/default.nix
+++ b/pkgs/development/rocq-modules/mathcomp/default.nix
@@ -21,7 +21,8 @@
   single ? false,
   rocq-core,
   hierarchy-builder,
-  micromega-plugin,
+  micromega-plugin ? null,
+  stdlib,
   version ? null,
 }@args:
 
@@ -36,11 +37,45 @@ let
     in
     lib.switch rocq-core.rocq-version [
       (case (range "9.2" "9.3") "2.6.0") # also compiles on Rocq 9.0 and 9.1
-      (case (range "9.0" "9.1") "2.5.0")
+      (case (range "8.20" "9.1") "2.5.0")
+      (case (range "8.20" "9.1") "2.4.0")
+      (case (range "8.19" "9.0") "2.3.0")
+      (case (range "8.17" "8.20") "2.2.0")
+      (case (range "8.17" "8.18") "2.1.0")
+      (case (range "8.17" "8.18") "2.0.0")
+      (case (range "8.19" "8.20") "1.19.0")
+      (case (range "8.17" "8.18") "1.18.0")
+      (case (range "8.15" "8.18") "1.17.0")
+      (case (range "8.13" "8.18") "1.16.0")
+      (case (range "8.14" "8.16") "1.15.0")
+      (case (range "8.11" "8.15") "1.14.0")
+      (case (range "8.11" "8.15") "1.13.0")
+      (case (range "8.10" "8.13") "1.12.0")
+      (case (range "8.7" "8.12") "1.11.0")
+      (case (range "8.7" "8.11") "1.10.0")
+      (case (range "8.7" "8.11") "1.9.0")
+      (case (range "8.7" "8.9") "1.8.0")
     ] null;
   release = {
     "2.6.0".sha256 = "sha256-SovoQ++213r8ISljts81j9E9G1vxVrFy+hhpsCw1fDY=";
     "2.5.0".sha256 = "sha256-M/6IP4WhTQ4j2Bc8nXBXjSjWO08QzNIYI+a2owfOh+8=";
+    "2.4.0".hash = "sha256-A1XgLLwZRvKS8QyceCkSQa7ue6TYyf5fMft5gSx9NOs=";
+    "2.3.0".hash = "sha256-wa6OBig8rhAT4iwupSylyCAMhO69rADa0MQIX5zzL+Q=";
+    "2.2.0".hash = "sha256-SPyWSI5kIP5w7VpgnQ4vnK56yEuWnJylNQOT7M77yoQ=";
+    "2.1.0".hash = "sha256-XDLx0BIkVRkSJ4sGCIE51j3rtkSGemNTs/cdVmTvxqo=";
+    "2.0.0".hash = "sha256-dpOmrHYUXBBS9kmmz7puzufxlbNpIZofpcTvJFLG5DI=";
+    "1.19.0".hash = "sha256-3kxS3qA+7WwQkXoFC/+kq3OEkv4kMEzQ/G3aXPsp1Q4=";
+    "1.18.0".hash = "sha256-mJJ/zvM2WtmBZU3U4oid/zCMvDXei/93v5hwyyqwiiY=";
+    "1.17.0".hash = "sha256-bUfoSTMiW/GzC1jKFay6DRqGzKPuLOSUsO6/wPSFwNg=";
+    "1.16.0".hash = "sha256-gXTKhRgSGeRBUnwdDezMsMKbOvxdffT+kViZ9e1gEz0=";
+    "1.15.0".hash = "sha256:1bp0jxl35ms54s0mdqky15w9af03f3i0n06qk12k4gw1xzvwqv21";
+    "1.14.0".hash = "sha256:07yamlp1c0g5nahkd2gpfhammcca74ga2s6qr7a3wm6y6j5pivk9";
+    "1.13.0".hash = "sha256:0j4cz2y1r1aw79snkcf1pmicgzf8swbaf9ippz0vg99a572zqzri";
+    "1.12.0".hash = "sha256:1ccfny1vwgmdl91kz5xlmhq4wz078xm4z5wpd0jy5rn890dx03wp";
+    "1.11.0".hash = "sha256:06a71d196wd5k4wg7khwqb7j7ifr7garhwkd54s86i0j7d6nhl3c";
+    "1.10.0".hash = "sha256:1b9m6pwxxyivw7rgx82gn5kmgv2mfv3h3y0mmjcjfypi8ydkrlbv";
+    "1.9.0".hash = "sha256:0lid9zaazdi3d38l8042lczb02pw5m9wq0yysiilx891hgq2p81r";
+    "1.8.0".hash = "sha256:07l40is389ih8bi525gpqs3qp4yb2kl11r9c8ynk1ifpjzpnabwp";
   };
   releaseRev = v: "mathcomp-${v}";
 
@@ -48,6 +83,10 @@ let
   packages = {
     "boot" = [ ];
     "order" = [ "boot" ];
+    "ssreflect" = [
+      "boot"
+      "order"
+    ];
     "finite-group" = [ "boot" ];
     "algebra" = [
       "order"
@@ -66,6 +105,8 @@ let
       cdpkg =
         if package == "single" then
           "cd ."
+        else if package == "boot" then
+          "cd boot || cd ssreflect" # before 2.5, boot didn't exist, make it behave as ssreflect
         else if package == "group-representation" then
           "cd group_representation || cd character"
         else if package == "finite-group" then
@@ -95,20 +136,25 @@ let
             lua
           ];
           buildInputs = [ ncurses ];
-          propagatedBuildInputs = mathcomp-deps ++ [ hierarchy-builder ];
+          propagatedBuildInputs = mathcomp-deps;
 
           buildFlags = lib.optional withDoc "doc";
 
           preBuild = ''
+            if [[ -f etc/utils/ssrcoqdep ]]
+            then patchShebangs etc/utils/ssrcoqdep
+            fi
             if [[ -f etc/buildlibgraph ]]
             then patchShebangs etc/buildlibgraph
             fi
-          ''
-          + ''
+            # handle mathcomp < 2.4.0 which had an extra base mathcomp directory
+            test -d mathcomp && cd mathcomp
             ${cdpkg}
           ''
           + lib.optionalString (package == "all") pkgallMake;
 
+          useCoqifVersion = lib.versions.isLt "2.4.0";
+
           meta = {
             homepage = "https://math-comp.github.io/";
             license = lib.licenses.cecill-b;
@@ -143,6 +189,40 @@ let
         }
       );
       patched-derivation1 = derivation.overrideAttrs (
+        o:
+        lib.optionalAttrs (o.version != null && (o.version == "dev" || lib.versions.isGe "2.0.0" o.version))
+          {
+            propagatedBuildInputs = o.propagatedBuildInputs ++ [ hierarchy-builder ];
+          }
+      );
+      patched-derivation2 = patched-derivation1.overrideAttrs (
+        o:
+        lib.optionalAttrs (o.version != null && o.version == "2.3.0") {
+          propagatedBuildInputs = o.propagatedBuildInputs ++ [ stdlib ];
+        }
+      );
+      # boot and order packages didn't exist before 2.5,
+      # so make boot behave as ssreflect then (c.f., above)
+      # and building nothing in order and ssreflect
+      patched-derivation3 = patched-derivation2.overrideAttrs (
+        o:
+        lib.optionalAttrs
+          (
+            lib.elem package [
+              "order"
+              "ssreflect"
+            ]
+            && o.version != null
+            && o.version != "dev"
+            && lib.versions.isLt "2.5" o.version
+          )
+          {
+            preBuild = "";
+            buildPhase = "echo doing nothing";
+            installPhase = "echo doing nothing";
+          }
+      );
+      patched-derivation4 = patched-derivation3.overrideAttrs (
         o:
         lib.optionalAttrs
           (
@@ -154,10 +234,11 @@ let
             && (o.version == "dev" || lib.versions.isGe "2.6.0" o.version)
           )
           {
-            propagatedBuildInputs = o.propagatedBuildInputs ++ [ micromega-plugin ];
+            propagatedBuildInputs =
+              o.propagatedBuildInputs ++ lib.optional (micromega-plugin != null) micromega-plugin;
           }
       );
     in
-    patched-derivation1;
+    patched-derivation4;
 in
 mathcomp_ (if single then "single" else "all")
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 85745dc936ca..5d9772f6cf0c 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -153,18 +153,18 @@ let
       libvalidsdp = self.validsdp.libvalidsdp;
       ltac2 = callPackage ../development/coq-modules/ltac2 { };
       math-classes = callPackage ../development/coq-modules/math-classes { };
-      mathcomp = callPackage ../development/coq-modules/mathcomp { };
+      mathcomp = callPackage ../development/rocq-modules/mathcomp { };
       ssreflect = self.mathcomp.ssreflect;
       mathcomp-boot = self.mathcomp.boot;
       mathcomp-order = self.mathcomp.order;
       mathcomp-ssreflect = self.mathcomp.ssreflect;
-      mathcomp-finite-group = self.mathcomp.fingroup;
-      mathcomp-fingroup = self.mathcomp.fingroup;
+      mathcomp-finite-group = self.mathcomp.finite-group;
+      mathcomp-fingroup = self.mathcomp.finite-group;
       mathcomp-algebra = self.mathcomp.algebra;
       mathcomp-solvable = self.mathcomp.solvable;
       mathcomp-field = self.mathcomp.field;
-      mathcomp-group-representation = self.mathcomp.character;
-      mathcomp-character = self.mathcomp.character;
+      mathcomp-group-representation = self.mathcomp.group-representation;
+      mathcomp-character = self.mathcomp.group-representation;
       mathcomp-abel = callPackage ../development/coq-modules/mathcomp-abel { };
       mathcomp-algebra-tactics = callPackage ../development/coq-modules/mathcomp-algebra-tactics { };
       mathcomp-analysis = callPackage ../development/coq-modules/mathcomp-analysis { };
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index d3adb57ae40e..9017ae369901 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -42,6 +42,8 @@ let
       mathcomp = callPackage ../development/rocq-modules/mathcomp { };
       mathcomp-boot = self.mathcomp.boot;
       mathcomp-order = self.mathcomp.order;
+      ssreflect = self.mathcomp.ssreflect;
+      mathcomp-ssreflect = self.mathcomp.ssreflect;
       mathcomp-finite-group = self.mathcomp.finite-group;
       mathcomp-fingroup = self.mathcomp-finite-group;
       mathcomp-algebra = self.mathcomp.algebra;
