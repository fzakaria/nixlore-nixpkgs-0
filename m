From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rocqPackages.metarocq: now compiles with dune
Date: Wed, 18 Nov 2026 14:56:03 +0000
Message-ID: <589945.patch.3ea5eed0ed04@nixpkgs.nixlore.dev>
In-Reply-To: <589945@nixpkgs.nixlore.dev>
References: <589945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589945/commits/3ea5eed0ed04d39e15556a1dda99a06cd1bc81d4
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocq-modules/metarocq/default.nix         | 140 ++++++++++++------
 pkgs/top-level/coq-packages.nix               |   2 +-
 pkgs/top-level/rocq-packages.nix              |   2 +-
 3 files changed, 100 insertions(+), 44 deletions(-)

diff --git a/pkgs/development/rocq-modules/metarocq/default.nix b/pkgs/development/rocq-modules/metarocq/default.nix
index b2abd451eadb..008bd02f8958 100644
--- a/pkgs/development/rocq-modules/metarocq/default.nix
+++ b/pkgs/development/rocq-modules/metarocq/default.nix
@@ -35,11 +35,11 @@ let
   packages = {
     "utils" = [ ];
     "common" = [ "utils" ];
-    "template-rocq" = [ "common" ];
+    "template" = [ "common" ];
     "pcuic" = [ "common" ];
     "safechecker" = [ "pcuic" ];
     "template-pcuic" = [
-      "template-rocq"
+      "template"
       "pcuic"
     ];
     "erasure" = [
@@ -47,7 +47,7 @@ let
       "template-pcuic"
     ];
     "quotation" = [
-      "template-rocq"
+      "template"
       "pcuic"
       "template-pcuic"
     ];
@@ -59,7 +59,7 @@ let
       "template-pcuic"
       "erasure"
     ];
-    "translations" = [ "template-rocq" ];
+    "translations" = [ "template" ];
     "all" = [
       "safechecker-plugin"
       "erasure-plugin"
@@ -68,13 +68,20 @@ let
     ];
   };
 
-  template-rocq = metarocq_ "template-rocq";
+  template-pcuic = metarocq_ "template-pcuic";
+  template-rocq = metarocq_ "template";
 
   metarocq_ =
     package:
     let
       metarocq-deps = lib.optionals (package != "single") (map metarocq_ packages.${package});
-      pkgpath = if package == "single" then "./" else "./${package}";
+      pkgpath =
+        if package == "single" then
+          "./"
+        else if package == "template" then
+          "./template-rocq"
+        else
+          "./${package}";
       pname = if package == "all" then "metarocq" else "metarocq-${package}";
       pkgallMake = ''
         mkdir all
@@ -92,6 +99,7 @@ let
             repo
             owner
             ;
+          opam-name = "rocq-metarocq-" + package;
 
           mlPlugin = true;
           propagatedBuildInputs = [
@@ -103,41 +111,7 @@ let
           ]
           ++ metarocq-deps;
 
-          patchPhase = ''
-            patchShebangs ./configure.sh
-            patchShebangs ./template-rocq/update_plugin.sh
-            patchShebangs ./template-rocq/gen-src/to-lower.sh
-            patchShebangs ./safechecker-plugin/clean_extraction.sh
-            patchShebangs ./erasure-plugin/clean_extraction.sh
-            echo "CAMLFLAGS+=-w -60 # Unused module" >> ./safechecker/Makefile.plugin.local
-            sed -i -e 's/mv $i $newi;/mv $i tmp; mv tmp $newi;/' ./template-rocq/gen-src/to-lower.sh ./safechecker-plugin/clean_extraction.sh ./erasure-plugin/clean_extraction.sh
-          '';
-
-          configurePhase =
-            lib.optionalString (package == "all") pkgallMake
-            + ''
-              touch ${pkgpath}/metarocq-config
-            ''
-            +
-              lib.optionalString
-                (lib.elem package [
-                  "erasure"
-                  "template-pcuic"
-                  "quotation"
-                  "safechecker-plugin"
-                  "erasure-plugin"
-                  "translations"
-                ])
-                ''
-                  echo  "-I ${template-rocq}/lib/coq/${coq.coq-version}/user-contrib/MetaRocq/Template/" > ${pkgpath}/metarocq-config
-                ''
-            + lib.optionalString (package == "single") ''
-              ./configure.sh local
-            '';
-
-          preBuild = ''
-            cd ${pkgpath}
-          '';
+          useDuneifVersion = v: v != null && (v == "dev" || lib.versions.isGt "1.5.1-9.2" v);
 
           meta = {
             homepage = "https://metarocq.github.io/";
@@ -149,7 +123,89 @@ let
           passthru = lib.mapAttrs (package: deps: metarocq_ package) packages;
         }
       );
+      patched-derivation1 = derivation.overrideAttrs (
+        o:
+        lib.optionalAttrs
+          (o.version != null && o.version != "dev" && lib.versions.isLe "1.5.1-9.2" o.version)
+          {
+            patchPhase = ''
+              patchShebangs ./configure.sh
+              patchShebangs ./template-rocq/update_plugin.sh
+              patchShebangs ./template-rocq/gen-src/to-lower.sh
+              patchShebangs ./safechecker-plugin/clean_extraction.sh
+              patchShebangs ./erasure-plugin/clean_extraction.sh
+              echo "CAMLFLAGS+=-w -60 # Unused module" >> ./safechecker/Makefile.plugin.local
+              sed -i -e 's/mv $i $newi;/mv $i tmp; mv tmp $newi;/' ./template-rocq/gen-src/to-lower.sh ./safechecker-plugin/clean_extraction.sh ./erasure-plugin/clean_extraction.sh
+            '';
+            configurePhase =
+              lib.optionalString (package == "all") pkgallMake
+              + ''
+                touch ${pkgpath}/metarocq-config
+              ''
+              +
+                lib.optionalString
+                  (lib.elem package [
+                    "erasure"
+                    "template-pcuic"
+                    "quotation"
+                    "safechecker-plugin"
+                    "erasure-plugin"
+                    "translations"
+                  ])
+                  ''
+                    echo  "-I ${template-rocq}/lib/coq/${coq.coq-version}/user-contrib/MetaRocq/Template/" > ${pkgpath}/metarocq-config
+                  ''
+              + lib.optionalString (package == "single") ''
+                ./configure.sh local
+              '';
+            preBuild = ''
+              cd ${pkgpath}
+            '';
+          }
+      );
+      # plugins are now built as part of safechecker and erasure by the dune config
+      patched-derivation2 = patched-derivation1.overrideAttrs (
+        o:
+        lib.optionalAttrs
+          (
+            lib.elem package [
+              "safechecker"
+              "erasure"
+            ]
+            && o.version != null
+            && (o.version == "dev" || lib.versions.isGt "1.5.1-9.2" o.version)
+          )
+          {
+            propagatedBuildInputs = o.propagatedBuildInputs ++ [ template-pcuic ];
+          }
+      );
+      patched-derivation3 = patched-derivation2.overrideAttrs (
+        o:
+        lib.optionalAttrs
+          (
+            lib.elem package [
+              "safechecker-plugin"
+              "erasure-plugin"
+              "all"
+            ]
+            && o.version != null
+            && (o.version == "dev" || lib.versions.isGt "1.5.1-9.2" o.version)
+          )
+          {
+            configurePhase = ''
+              echo no configuration
+            '';
+            buildPhase = ''
+              echo building nothing
+            '';
+            installPhase = ''
+              echo installing nothing
+              # Make an output directory rather than a file, so this is more friendly to buildEnv
+              mkdir $out
+            '';
+          }
+      );
     in
-    derivation;
+    patched-derivation3;
 in
 metarocq_ (if single then "single" else "all")
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 536b1ebdc107..b0adae7332a5 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -203,7 +203,7 @@ let
       metarocq = callPackage ../development/rocq-modules/metarocq { };
       metarocq-utils = self.metarocq.utils;
       metarocq-common = self.metarocq.common;
-      metarocq-template-rocq = self.metarocq.template-rocq;
+      metarocq-template = self.metarocq.template;
       metarocq-pcuic = self.metarocq.pcuic;
       metarocq-safechecker = self.metarocq.safechecker;
       metarocq-template-pcuic = self.metarocq.template-pcuic;
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 39f4aacf636b..bcffde065095 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -196,7 +196,7 @@ let
       metarocq = callPackage ../development/rocq-modules/metarocq { };
       metarocq-utils = self.metarocq.utils;
       metarocq-common = self.metarocq.common;
-      metarocq-template-rocq = self.metarocq.template-rocq;
+      metarocq-template = self.metarocq.template;
       metarocq-pcuic = self.metarocq.pcuic;
       metarocq-safechecker = self.metarocq.safechecker;
       metarocq-template-pcuic = self.metarocq.template-pcuic;
