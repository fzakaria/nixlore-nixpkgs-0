From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/59] octavePackages.bsltl: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:26 +0000
Message-ID: <508480.patch.f1ec09799345@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/f1ec097993454b6acdefaf29b4d89ecc8a1b94ab
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/bsltl/default.nix          | 22 -------------------
 .../by-name/bs/bsltl/package.nix              | 22 +++++++++++++++++++
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 22 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/development/octave-modules/bsltl/default.nix
 create mode 100644 pkgs/development/octave-modules/by-name/bs/bsltl/package.nix

diff --git a/pkgs/development/octave-modules/bsltl/default.nix b/pkgs/development/octave-modules/bsltl/default.nix
deleted file mode 100644
index 35439f687e96..000000000000
--- a/pkgs/development/octave-modules/bsltl/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "bsltl";
-  version = "1.3.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "0i8ry347y5f5db3702nhpsmfys9v18ks2fsmpdqpy3fcvrwaxdsb";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/bsltl/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Free collection of OCTAVE/MATLAB routines for working with the biospeckle laser technique";
-  };
-}
diff --git a/pkgs/development/octave-modules/by-name/bs/bsltl/package.nix b/pkgs/development/octave-modules/by-name/bs/bsltl/package.nix
new file mode 100644
index 000000000000..35439f687e96
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/bs/bsltl/package.nix
@@ -0,0 +1,22 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "bsltl";
+  version = "1.3.1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "0i8ry347y5f5db3702nhpsmfys9v18ks2fsmpdqpy3fcvrwaxdsb";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/bsltl/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Free collection of OCTAVE/MATLAB routines for working with the biospeckle laser technique";
+  };
+}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 59cef6bc9088..c39de81d5e11 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      bsltl = callPackage ../development/octave-modules/bsltl { };
-
       cgi = callPackage ../development/octave-modules/cgi { };
 
       communications = callPackage ../development/octave-modules/communications { };
