From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/59] octavePackages.stk: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:12 +0000
Message-ID: <508480.patch.c0a671eeabfb@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/c0a671eeabfbad2476b35ead90b15b8e5b5539b2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/by-name/st/stk/package.nix | 33 +++++++++++++++++++
 .../octave-modules/stk/default.nix            | 33 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/st/stk/package.nix
 delete mode 100644 pkgs/development/octave-modules/stk/default.nix

diff --git a/pkgs/development/octave-modules/by-name/st/stk/package.nix b/pkgs/development/octave-modules/by-name/st/stk/package.nix
new file mode 100644
index 000000000000..25f1653db318
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/st/stk/package.nix
@@ -0,0 +1,33 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "stk";
+  version = "2.8.1";
+
+  src = fetchurl {
+    url = "https://github.com/stk-kriging/stk/releases/download/${version}/${pname}-${version}-octpkg.tar.gz";
+    sha256 = "sha256-wTjM9LUcC8BEj3TNxAz877LqJvuoxWUse9PIZoWGnIU=";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/stk/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "STK is a (not so) Small Toolbox for Kriging";
+    longDescription = ''
+      The STK is a (not so) Small Toolbox for Kriging. Its primary focus is on
+      the interpolation/regression technique known as kriging, which is very
+      closely related to Splines and Radial Basis Functions, and can be
+      interpreted as a non-parametric Bayesian method using a Gaussian Process
+      (GP) prior. The STK also provides tools for the sequential and non-sequential
+      design of experiments. Even though it is, currently, mostly geared towards
+      the Design and Analysis of Computer Experiments (DACE), the STK can be
+      useful for other applications areas (such as Geostatistics, Machine
+      Learning, Non-parametric Regression, etc.).
+    '';
+  };
+}
diff --git a/pkgs/development/octave-modules/stk/default.nix b/pkgs/development/octave-modules/stk/default.nix
deleted file mode 100644
index 25f1653db318..000000000000
--- a/pkgs/development/octave-modules/stk/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "stk";
-  version = "2.8.1";
-
-  src = fetchurl {
-    url = "https://github.com/stk-kriging/stk/releases/download/${version}/${pname}-${version}-octpkg.tar.gz";
-    sha256 = "sha256-wTjM9LUcC8BEj3TNxAz877LqJvuoxWUse9PIZoWGnIU=";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/stk/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "STK is a (not so) Small Toolbox for Kriging";
-    longDescription = ''
-      The STK is a (not so) Small Toolbox for Kriging. Its primary focus is on
-      the interpolation/regression technique known as kriging, which is very
-      closely related to Splines and Radial Basis Functions, and can be
-      interpreted as a non-parametric Bayesian method using a Gaussian Process
-      (GP) prior. The STK also provides tools for the sequential and non-sequential
-      design of experiments. Even though it is, currently, mostly geared towards
-      the Design and Analysis of Computer Experiments (DACE), the STK can be
-      useful for other applications areas (such as Geostatistics, Machine
-      Learning, Non-parametric Regression, etc.).
-    '';
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 8ab0d069ecb7..4a4b222552c7 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      stk = callPackage ../development/octave-modules/stk { };
-
       splines = callPackage ../development/octave-modules/splines { };
 
       statistics = callPackage ../development/octave-modules/statistics { };
