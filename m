From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rocqPackages.mathcomp-algebra: master depends on micromega-plugin
Date: Tue, 05 May 2026 15:10:43 +0000
Message-ID: <516906.patch.30b1c85e6672@nixpkgs.nixlore.dev>
In-Reply-To: <516906@nixpkgs.nixlore.dev>
References: <516906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516906/commits/30b1c85e6672d8de16abd8779bd4c1b41271cf6d
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/graph-theory/default.nix      |  6 ++++--
 .../coq-modules/jasmin/default.nix            |  6 ++++--
 .../mathcomp-algebra-tactics/default.nix      | 14 +++++++-------
 .../coq-modules/mathcomp-infotheo/default.nix |  7 ++++++-
 .../coq-modules/mathcomp/default.nix          |  2 +-
 .../rocq-modules/mathcomp/default.nix         | 19 +++++++++++++++++--
 6 files changed, 39 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/coq-modules/graph-theory/default.nix b/pkgs/development/coq-modules/graph-theory/default.nix
index cafa0793461d..31bfcba6394d 100644
--- a/pkgs/development/coq-modules/graph-theory/default.nix
+++ b/pkgs/development/coq-modules/graph-theory/default.nix
@@ -52,10 +52,12 @@ mkCoqDerivation {
     mathcomp.algebra
     mathcomp-finmap
     mathcomp.fingroup
-    mathcomp-algebra-tactics
     fourcolor
     stdlib
-  ];
+  ]
+  ++ lib.optional (
+    mathcomp.version != "dev" && lib.versions.isLe "2.5" mathcomp.version
+  ) mathcomp-algebra-tactics;
 
   meta = {
     description = "Library of formalized graph theory results in Coq";
diff --git a/pkgs/development/coq-modules/jasmin/default.nix b/pkgs/development/coq-modules/jasmin/default.nix
index ac01c30397b6..b8f0bf4d8d08 100644
--- a/pkgs/development/coq-modules/jasmin/default.nix
+++ b/pkgs/development/coq-modules/jasmin/default.nix
@@ -38,9 +38,11 @@
   release."2024.07.2".sha256 = "sha256-aF8SYY5jRxQ6iEr7t6mRN3BEmIDhJ53PGhuZiJGB+i8=";
 
   propagatedBuildInputs = [
-    mathcomp-algebra-tactics
     mathcomp-word
-  ];
+  ]
+  ++ lib.optional (
+    mathcomp.version != "dev" && lib.versions.isLe "2.5" mathcomp.version
+  ) mathcomp-algebra-tactics;
 
   makeFlags = [
     "-C"
diff --git a/pkgs/development/coq-modules/mathcomp-algebra-tactics/default.nix b/pkgs/development/coq-modules/mathcomp-algebra-tactics/default.nix
index cc2f839e0cca..e0f15fcb301e 100644
--- a/pkgs/development/coq-modules/mathcomp-algebra-tactics/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-algebra-tactics/default.nix
@@ -32,13 +32,13 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp-algebra.version ]
       [
-        (case (range "8.20" "9.1") (isGe "2.4") "1.2.7")
-        (case (range "8.20" "9.1") (isGe "2.4") "1.2.6")
-        (case (range "8.20" "9.1") (isGe "2.4") "1.2.5")
-        (case (range "8.16" "9.0") (isGe "2.0") "1.2.4")
-        (case (range "8.16" "8.18") (isGe "2.0") "1.2.2")
-        (case (range "8.16" "8.19") (isGe "1.15") "1.1.1")
-        (case (range "8.13" "8.16") (isGe "1.12") "1.0.0")
+        (case (range "8.20" "9.1") (range "2.4" "2.5") "1.2.7")
+        (case (range "8.20" "9.1") (range "2.4" "2.4") "1.2.6")
+        (case (range "8.20" "9.1") (range "2.4" "2.4") "1.2.5")
+        (case (range "8.16" "9.0") (range "2.0" "2.3") "1.2.4")
+        (case (range "8.16" "8.18") (range "2.0" "2.2") "1.2.2")
+        (case (range "8.16" "8.19") (range "1.15" "1.19") "1.1.1")
+        (case (range "8.13" "8.16") (range "1.12" "1.17") "1.0.0")
       ]
       null;
 
diff --git a/pkgs/development/coq-modules/mathcomp-infotheo/default.nix b/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
index 3a9684e54349..cd038af428a2 100644
--- a/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
@@ -1,6 +1,7 @@
 {
   coq,
   mkCoqDerivation,
+  mathcomp,
   mathcomp-analysis,
   mathcomp-analysis-stdlib,
   mathcomp-algebra-tactics,
@@ -71,6 +72,10 @@
   (o: {
     propagatedBuildInputs =
       o.propagatedBuildInputs
-      ++ lib.optional (lib.versions.isGe "0.6.1" o.version || o.version == "dev") mathcomp-algebra-tactics
+      ++ lib.optional (
+        mathcomp.version != "dev"
+        && lib.versions.isLe "2.5" mathcomp.version
+        && (lib.versions.isGe "0.6.1" o.version || o.version == "dev")
+      ) mathcomp-algebra-tactics
       ++ lib.optional (lib.versions.isGe "0.7.2" o.version || o.version == "dev") interval;
   })
diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
index 943d4b67a418..6cc86368fcfb 100644
--- a/pkgs/development/coq-modules/mathcomp/default.nix
+++ b/pkgs/development/coq-modules/mathcomp/default.nix
@@ -256,7 +256,7 @@ if coq.rocqPackages ? mathcomp && version != "2.3.0" && version != "2.4.0" then
         fetchzip
         hierarchy-builder
         ;
-      inherit (coq.rocqPackages) rocq-core;
+      inherit (coq.rocqPackages) rocq-core micromega-plugin;
     };
   in
   mc
diff --git a/pkgs/development/rocq-modules/mathcomp/default.nix b/pkgs/development/rocq-modules/mathcomp/default.nix
index 32669add7037..05de2bbd843c 100644
--- a/pkgs/development/rocq-modules/mathcomp/default.nix
+++ b/pkgs/development/rocq-modules/mathcomp/default.nix
@@ -21,6 +21,7 @@
   single ? false,
   rocq-core,
   hierarchy-builder,
+  micromega-plugin,
   version ? null,
 }@args:
 
@@ -139,8 +140,22 @@ let
           extraInstallFlags = [ "-f Makefile.coq" ];
         }
       );
-      # patched-derivation1 = derivation.overrideAttrs ...
+      patched-derivation1 = derivation.overrideAttrs (
+        o:
+        lib.optionalAttrs
+          (
+            lib.elem package [
+              "algebra"
+              "single"
+            ]
+            && o.version != null
+            && (o.version == "dev" || lib.versions.isGe "2.6.0" o.version)
+          )
+          {
+            propagatedBuildInputs = o.propagatedBuildInputs ++ [ micromega-plugin ];
+          }
+      );
     in
-    derivation;
+    patched-derivation1;
 in
 mathcomp_ (if single then "single" else "all")
