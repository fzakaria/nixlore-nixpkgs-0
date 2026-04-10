From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/59] octavePackages.nurbs: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:01 +0000
Message-ID: <508480.patch.711340cbed62@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/711340cbed62ed10b48738caeaa6553893c51c8c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/nu/nurbs/package.nix              | 22 +++++++++++++++++++
 .../octave-modules/nurbs/default.nix          | 22 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 22 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/nu/nurbs/package.nix
 delete mode 100644 pkgs/development/octave-modules/nurbs/default.nix

diff --git a/pkgs/development/octave-modules/by-name/nu/nurbs/package.nix b/pkgs/development/octave-modules/by-name/nu/nurbs/package.nix
new file mode 100644
index 000000000000..fe4eab4058ad
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/nu/nurbs/package.nix
@@ -0,0 +1,22 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "nurbs";
+  version = "1.4.4";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-QfF1tu9z/FQWNDirRs5OP3IRJOGkkR2lnHELn3ItknY=";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/nurbs/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Collection of routines for the creation, and manipulation of Non-Uniform Rational B-Splines (NURBS), based on the NURBS toolbox by Mark Spink";
+  };
+}
diff --git a/pkgs/development/octave-modules/nurbs/default.nix b/pkgs/development/octave-modules/nurbs/default.nix
deleted file mode 100644
index fe4eab4058ad..000000000000
--- a/pkgs/development/octave-modules/nurbs/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "nurbs";
-  version = "1.4.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-QfF1tu9z/FQWNDirRs5OP3IRJOGkkR2lnHELn3ItknY=";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/nurbs/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Collection of routines for the creation, and manipulation of Non-Uniform Rational B-Splines (NURBS), based on the NURBS toolbox by Mark Spink";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 6570f43b5306..b4366ebc2fdb 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      nurbs = callPackage ../development/octave-modules/nurbs { };
-
       ocl = callPackage ../development/octave-modules/ocl { };
 
       octclip = callPackage ../development/octave-modules/octclip { };
