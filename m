From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] octavePackages.symbolic: Add packages required for test environment
Date: Mon, 17 Aug 2026 00:25:07 +0000
Message-ID: <553477.patch.8683ddd5d2c0@nixpkgs.nixlore.dev>
In-Reply-To: <553477@nixpkgs.nixlore.dev>
References: <553477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553477/commits/8683ddd5d2c061dee56eb984ae08a21a7f6abb7b
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnuplot is used in plot-generating unit tests.

Some of the tests call makeinfo. If makeinfo is missing, warnings are
printed. Add texinfo so those warnings are gone.
---
 .../octave-modules/symbolic/default.nix            | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/octave-modules/symbolic/default.nix b/pkgs/development/octave-modules/symbolic/default.nix
index 541f7ed7d71e..b2dcc583c88e 100644
--- a/pkgs/development/octave-modules/symbolic/default.nix
+++ b/pkgs/development/octave-modules/symbolic/default.nix
@@ -4,6 +4,10 @@
   fetchFromGitHub,
   # Octave's Python (Python 3)
   python,
+  gnuplot,
+  writableTmpDirAsHomeHook,
+  makeFontsConf,
+  texinfo,
 }:
 
 let
@@ -26,6 +30,16 @@ buildOctavePackage rec {
 
   propagatedBuildInputs = [ pythonEnv ];
 
+  nativeOctavePkgTestInputs = [
+    gnuplot
+    writableTmpDirAsHomeHook
+    texinfo
+  ];
+
+  octavePkgTestEnv.FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://gnu-octave.github.io/packages/symbolic/";
     license = lib.licenses.gpl3Plus;
