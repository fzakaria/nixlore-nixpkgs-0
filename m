From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.HoTT: init at 9.1
Date: Thu, 25 Jun 2026 08:00:53 +0000
Message-ID: <535181.patch.292898f8e3bf@nixpkgs.nixlore.dev>
In-Reply-To: <535181@nixpkgs.nixlore.dev>
References: <535181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535181/commits/292898f8e3bfd8f2ce43e3abc8879e273b78ac87
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/HoTT/default.nix | 17 ++++--
 .../development/rocq-modules/HoTT/default.nix | 55 +++++++++++++++++++
 pkgs/top-level/rocq-packages.nix              |  1 +
 3 files changed, 69 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/rocq-modules/HoTT/default.nix

diff --git a/pkgs/development/coq-modules/HoTT/default.nix b/pkgs/development/coq-modules/HoTT/default.nix
index ab866d467fcf..0da642d1adb6 100644
--- a/pkgs/development/coq-modules/HoTT/default.nix
+++ b/pkgs/development/coq-modules/HoTT/default.nix
@@ -5,7 +5,8 @@
   version ? null,
 }:
 
-mkCoqDerivation {
+let
+derivation = mkCoqDerivation {
   pname = "HoTT";
   repo = "Coq-HoTT";
   owner = "HoTT";
@@ -14,7 +15,7 @@ mkCoqDerivation {
     with lib.versions;
     lib.switch coq.coq-version [
       {
-        case = range "8.14" "9.0";
+        case = range "8.14" "8.20";
         out = coq.coq-version;
       }
     ] null;
@@ -26,7 +27,6 @@ mkCoqDerivation {
   release."8.18".sha256 = "sha256-URoUoQOsG0432wg9i6pTRomWQZ+ewutq2+V29TBrVzc=";
   release."8.19".sha256 = "sha256-igG3mhR6uPXV+SCtPH9PBw/eAtTFFry6HPT5ypWj3tQ=";
   release."8.20".sha256 = "sha256-XHAvomi0of11j4x5gpTgD5Mw53eF1FpnCyBvdbV3g6I=";
-  release."9.0".sha256 = "sha256-etdLH1qDyDc+ZM7K/65iib0MRlLhsnVmzWBCULUDD50=";
 
   # versions of HoTT for Coq 8.17 and onwards will use dune
   # opam-name = if lib.versions.isLe "8.17" coq.coq-version then "coq-hott" else null;
@@ -60,4 +60,13 @@ mkCoqDerivation {
       siddharthist
     ];
   };
-}
+};
+in
+# this is just a wrapper for rocqPackages.HoTT for Rocq >= 9.0
+if coq.rocqPackages ? HoTT then
+  coq.rocqPackages.HoTT.override {
+    inherit version;
+    inherit (coq.rocqPackages) rocq-core;
+  }
+else
+  derivation
diff --git a/pkgs/development/rocq-modules/HoTT/default.nix b/pkgs/development/rocq-modules/HoTT/default.nix
new file mode 100644
index 000000000000..2bed4e6539b7
--- /dev/null
+++ b/pkgs/development/rocq-modules/HoTT/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  mkRocqDerivation,
+  rocq-core,
+  version ? null,
+}:
+
+mkRocqDerivation {
+  pname = "HoTT";
+  repo = "Coq-HoTT";
+  owner = "HoTT";
+  inherit version;
+  defaultVersion =
+    with lib.versions;
+    lib.switch rocq-core.rocq-version [
+      {
+        case = range "9.0" "9.1";
+        out = rocq-core.rocq-version;
+      }
+    ] null;
+  releaseRev = v: "V${v}";
+  release."9.0".sha256 = "sha256-etdLH1qDyDc+ZM7K/65iib0MRlLhsnVmzWBCULUDD50=";
+  release."9.1".sha256 = "sha256-JntL5kQh3UZTbC/Crk+Fu3GBGkfrGx3cr9b7EBmCTts=";
+
+  opam-name = "coq-hott";
+  useDune = true;
+
+  patchPhase = ''
+    patchShebangs etc
+  '';
+
+  meta = {
+    homepage = "https://homotopytypetheory.org/";
+    description = "Homotopy Type Theory library";
+    longDescription = ''
+      Homotopy Type Theory is an interpretation of Martin-Löf’s intensional
+      type theory into abstract homotopy theory. Propositional equality is
+      interpreted as homotopy and type isomorphism as homotopy equivalence.
+      Logical constructions in type theory then correspond to
+      homotopy-invariant constructions on spaces, while theorems and even
+      proofs in the logical system inherit a homotopical meaning. As the
+      natural logic of homotopy, type theory is also related to higher
+      category theory as it is used e.g. in the notion of a higher topos.
+
+      The HoTT library is a development of homotopy-theoretic ideas in the Coq
+      proof assistant. It draws many ideas from Vladimir Voevodsky's
+      Foundations library (which has since been incorporated into the Unimath
+      library) and also cross-pollinates with the HoTT-Agda library.
+    '';
+    maintainers = with lib.maintainers; [
+      alizter
+      siddharthist
+    ];
+  };
+}
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index ce62650f358a..61e4f8aa5660 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -38,6 +38,7 @@ let
 
       bignums = callPackage ../development/rocq-modules/bignums { };
       hierarchy-builder = callPackage ../development/rocq-modules/hierarchy-builder { };
+      HoTT = callPackage ../development/rocq-modules/HoTT { };
       iris = callPackage ../development/rocq-modules/iris { };
       mathcomp = callPackage ../development/rocq-modules/mathcomp { };
       mathcomp-boot = self.mathcomp.boot;
