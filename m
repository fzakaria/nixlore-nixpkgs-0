From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/59] octavePackages.doctest: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:36 +0000
Message-ID: <508480.patch.c68626a4ddc0@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/c68626a4ddc0891160044366afb6206c59623c2e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/do/doctest/package.nix            | 29 +++++++++++++++++++
 .../octave-modules/doctest/default.nix        | 29 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 29 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/do/doctest/package.nix
 delete mode 100644 pkgs/development/octave-modules/doctest/default.nix

diff --git a/pkgs/development/octave-modules/by-name/do/doctest/package.nix b/pkgs/development/octave-modules/by-name/do/doctest/package.nix
new file mode 100644
index 000000000000..aa7a53ac26d3
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/do/doctest/package.nix
@@ -0,0 +1,29 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "doctest";
+  version = "0.8.1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-dmZpgnz2vNd1AmDKhpNTZW1UEvBNUUv+rRn3VsnSeuk=";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/doctest/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Find and run example code within documentation";
+    longDescription = ''
+      Find and run example code within documentation. Formatted blocks
+      of example code are extracted from documentation files and executed
+      to confirm their output is correct. This can be part of a testing
+      framework or simply to ensure that documentation stays up-to-date
+      during software development.
+    '';
+  };
+}
diff --git a/pkgs/development/octave-modules/doctest/default.nix b/pkgs/development/octave-modules/doctest/default.nix
deleted file mode 100644
index aa7a53ac26d3..000000000000
--- a/pkgs/development/octave-modules/doctest/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "doctest";
-  version = "0.8.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-dmZpgnz2vNd1AmDKhpNTZW1UEvBNUUv+rRn3VsnSeuk=";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/doctest/";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Find and run example code within documentation";
-    longDescription = ''
-      Find and run example code within documentation. Formatted blocks
-      of example code are extracted from documentation files and executed
-      to confirm their output is correct. This can be part of a testing
-      framework or simply to ensure that documentation stays up-to-date
-      during software development.
-    '';
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 6ac14d79fb08..3c2479aa69a1 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      doctest = callPackage ../development/octave-modules/doctest { };
-
       econometrics = callPackage ../development/octave-modules/econometrics { };
 
       fits = callPackage ../development/octave-modules/fits { };
