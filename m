From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocqPackages.mathcomp-analysis: init at 1.16.0
Date: Tue, 17 Mar 2026 07:48:26 +0000
Message-ID: <500659.patch.364777b471bb@nixpkgs.nixlore.dev>
In-Reply-To: <500659@nixpkgs.nixlore.dev>
References: <500659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500659/commits/364777b471bbe42a0949bfc816229e5df3009a02
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/mathcomp-analysis/default.nix |  24 +++-
 .../mathcomp-analysis/default.nix             | 125 ++++++++++++++++++
 pkgs/top-level/rocq-packages.nix              |   6 +
 3 files changed, 153 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/rocq-modules/mathcomp-analysis/default.nix

diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
index a60b2459fd3e..0df390b8a9ee 100644
--- a/pkgs/development/coq-modules/mathcomp-analysis/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
@@ -7,7 +7,6 @@
   hierarchy-builder,
   stdlib,
   single ? false,
-  coqPackages,
   coq,
   version ? null,
 }@args:
@@ -232,4 +231,25 @@ let
     in
     patched-derivation;
 in
-mathcomp_ (if single then "single" else "analysis")
+# this is just a wrapper for rocqPackages.mathcomp-analysis for Rocq >= 9.0
+if
+  coq.rocqPackages ? mathcomp-analysis
+  && !(lib.elem version [
+    "1.12.0"
+    "1.13.0"
+    "1.14.0"
+    "1.15.0"
+  ])
+then
+  coq.rocqPackages.mathcomp-analysis.override {
+    inherit version single;
+    inherit
+      mathcomp
+      mathcomp-finmap
+      mathcomp-bigenough
+      stdlib
+      ;
+    inherit (coq.rocqPackages) rocq-core;
+  }
+else
+  mathcomp_ (if single then "single" else "analysis")
diff --git a/pkgs/development/rocq-modules/mathcomp-analysis/default.nix b/pkgs/development/rocq-modules/mathcomp-analysis/default.nix
new file mode 100644
index 000000000000..192af0870312
--- /dev/null
+++ b/pkgs/development/rocq-modules/mathcomp-analysis/default.nix
@@ -0,0 +1,125 @@
+{
+  lib,
+  mkRocqDerivation,
+  mathcomp,
+  mathcomp-finmap,
+  mathcomp-bigenough,
+  stdlib,
+  single ? false,
+  rocq-core,
+  version ? null,
+}@args:
+
+let
+  repo = "analysis";
+  owner = "math-comp";
+
+  release."1.16.0".sha256 = "sha256-L0dCbxEqxI8rFv6OOEoIT/U3GKX37ageU9yw2H6hrWY=";
+
+  defaultVersion =
+    let
+      case = rocq: mc: out: {
+        cases = [
+          rocq
+          mc
+        ];
+        inherit out;
+      };
+    in
+    with lib.versions;
+    lib.switch
+      [ rocq-core.rocq-version mathcomp.version ]
+      [
+        (case (range "9.0" "9.1") (range "2.4.0" "2.5.0") "1.16.0")
+      ]
+      null;
+
+  # list of analysis packages sorted by dependency order
+  packages = {
+    "classical" = [ ];
+    "reals" = [ "classical" ];
+    "experimental-reals" = [ "reals" ];
+    "analysis" = [ "reals" ];
+    "reals-stdlib" = [ "reals" ];
+    "analysis-stdlib" = [
+      "analysis"
+      "reals-stdlib"
+    ];
+  };
+
+  mathcomp_ =
+    package:
+    let
+      classical-deps = [
+        mathcomp.algebra
+        mathcomp-finmap
+      ];
+      experimental-reals-deps = [ mathcomp-bigenough ];
+      analysis-deps = [
+        mathcomp.field
+        mathcomp-bigenough
+      ];
+      intra-deps = lib.optionals (package != "single") (map mathcomp_ packages.${package});
+      pkgpath =
+        let
+          case = case: out: { inherit case out; };
+        in
+        lib.switch package [
+          (case "single" ".")
+          (case "analysis" "theories")
+          (case "experimental-reals" "experimental_reals")
+          (case "reals-stdlib" "reals_stdlib")
+          (case "analysis-stdlib" "analysis_stdlib")
+        ] package;
+      pname = if package == "single" then "mathcomp-analysis-single" else "mathcomp-${package}";
+      derivation = mkRocqDerivation {
+        inherit
+          version
+          pname
+          defaultVersion
+          release
+          repo
+          owner
+          ;
+
+        namePrefix = [
+          "rocq-core"
+          "mathcomp"
+        ];
+
+        propagatedBuildInputs =
+          intra-deps
+          ++ lib.optionals (lib.elem package [
+            "classical"
+            "single"
+          ]) classical-deps
+          ++ lib.optionals (lib.elem package [
+            "experimental-reals"
+            "single"
+          ]) experimental-reals-deps
+          ++ lib.optionals (lib.elem package [
+            "analysis"
+            "single"
+          ]) analysis-deps
+          ++ lib.optional (lib.elem package [
+            "reals-stdlib"
+            "analysis-stdlib"
+            "single"
+          ]) stdlib;
+
+        preBuild = ''
+          cd ${pkgpath}
+        '';
+
+        meta = {
+          description = "Analysis library compatible with Mathematical Components";
+          maintainers = [ lib.maintainers.cohencyril ];
+          license = lib.licenses.cecill-c;
+        };
+
+        passthru = lib.mapAttrs (package: deps: mathcomp_ package) packages;
+      };
+    in
+    derivation;
+in
+mathcomp_ (if single then "single" else "analysis")
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 537b40cb1bc8..2e5b7b0c4add 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -47,8 +47,14 @@ let
       mathcomp-solvable = self.mathcomp.solvable;
       mathcomp-field = self.mathcomp.field;
       mathcomp-character = self.mathcomp.character;
+      mathcomp-analysis = callPackage ../development/rocq-modules/mathcomp-analysis { };
+      mathcomp-analysis-stdlib = self.mathcomp-analysis.analysis-stdlib;
       mathcomp-bigenough = callPackage ../development/rocq-modules/mathcomp-bigenough { };
+      mathcomp-classical = self.mathcomp-analysis.classical;
+      mathcomp-experimental-reals = self.mathcomp-analysis.experimental-reals;
       mathcomp-finmap = callPackage ../development/rocq-modules/mathcomp-finmap { };
+      mathcomp-reals = self.mathcomp-analysis.reals;
+      mathcomp-reals-stdlib = self.mathcomp-analysis.reals-stdlib;
       parseque = callPackage ../development/rocq-modules/parseque { };
       relation-algebra = callPackage ../development/rocq-modules/relation-algebra { };
       rocq-elpi = callPackage ../development/rocq-modules/rocq-elpi { };
