From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/59] octavePackages.interval: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:50 +0000
Message-ID: <508480.patch.89cf2ffce4ec@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/89cf2ffce4ec76d67710ac3c561da1138a2cb691
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/in/interval/package.nix           | 40 +++++++++++++++++++
 .../octave-modules/interval/default.nix       | 40 -------------------
 pkgs/top-level/octave-packages.nix            |  2 -
 3 files changed, 40 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/in/interval/package.nix
 delete mode 100644 pkgs/development/octave-modules/interval/default.nix

diff --git a/pkgs/development/octave-modules/by-name/in/interval/package.nix b/pkgs/development/octave-modules/by-name/in/interval/package.nix
new file mode 100644
index 000000000000..869faa64b980
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/in/interval/package.nix
@@ -0,0 +1,40 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  mpfr,
+}:
+
+buildOctavePackage rec {
+  pname = "interval";
+  version = "3.2.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-wBMbet0UveqpB8Fo68yYe2RA9ny1YGmEmyS8rSwK0XY=";
+  };
+
+  propagatedBuildInputs = [
+    mpfr
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/interval/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Interval arithmetic to evaluate functions over subsets of their domain";
+    longDescription = ''
+      The interval package for real-valued interval arithmetic allows one to
+      evaluate functions over subsets of their domain. All results are verified,
+      because interval computations automatically keep track of any errors.
+
+      These concepts can be used to handle uncertainties, estimate arithmetic
+      errors and produce reliable results. Also it can be applied to
+      computer-assisted proofs, constraint programming, and verified computing.
+
+      The implementation is based on interval boundaries represented by
+      binary64 numbers and is conforming to IEEE Std 1788-2015, IEEE standard
+      for interval arithmetic.
+    '';
+  };
+}
diff --git a/pkgs/development/octave-modules/interval/default.nix b/pkgs/development/octave-modules/interval/default.nix
deleted file mode 100644
index 869faa64b980..000000000000
--- a/pkgs/development/octave-modules/interval/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-  mpfr,
-}:
-
-buildOctavePackage rec {
-  pname = "interval";
-  version = "3.2.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-wBMbet0UveqpB8Fo68yYe2RA9ny1YGmEmyS8rSwK0XY=";
-  };
-
-  propagatedBuildInputs = [
-    mpfr
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/interval/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Interval arithmetic to evaluate functions over subsets of their domain";
-    longDescription = ''
-      The interval package for real-valued interval arithmetic allows one to
-      evaluate functions over subsets of their domain. All results are verified,
-      because interval computations automatically keep track of any errors.
-
-      These concepts can be used to handle uncertainties, estimate arithmetic
-      errors and produce reliable results. Also it can be applied to
-      computer-assisted proofs, constraint programming, and verified computing.
-
-      The implementation is based on interval boundaries represented by
-      binary64 numbers and is conforming to IEEE Std 1788-2015, IEEE standard
-      for interval arithmetic.
-    '';
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 15d09058c5fa..44188b8ada6f 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -69,8 +69,6 @@ makeScope newScope (
         inherit (pkgs) gsl;
       };
 
-      interval = callPackage ../development/octave-modules/interval { };
-
       linear-algebra = callPackage ../development/octave-modules/linear-algebra { };
 
       lssa = callPackage ../development/octave-modules/lssa { };
