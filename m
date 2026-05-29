From: "Joanes Grandjean" <jo@swissisland.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-fontconfig: fix build issue with dejavu
Date: Fri, 29 May 2026 07:43:59 +0000
Message-ID: <525462.patch.df4c0f6f2dec@nixpkgs.nixlore.dev>
In-Reply-To: <525462@nixpkgs.nixlore.dev>
References: <525462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525462/commits/df4c0f6f2dec3606ea35a04b664cc55410a70c5d
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one of the test expects dejavu normal font but was getting the bold
version, thus failing
---
 .../python-modules/python-fontconfig/default.nix       | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-fontconfig/default.nix b/pkgs/development/python-modules/python-fontconfig/default.nix
index bbe579e63648..54791dba8556 100644
--- a/pkgs/development/python-modules/python-fontconfig/default.nix
+++ b/pkgs/development/python-modules/python-fontconfig/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  runCommand,
 
   # build-system
   cython,
@@ -9,7 +10,6 @@
 
   # dependencies
   fontconfig,
-  freefont_ttf,
   makeFontsConf,
 
   # testing
@@ -18,7 +18,11 @@
 }:
 
 let
-  fontsConf = makeFontsConf { fontDirectories = [ freefont_ttf ]; };
+  dejavuSerifRegular = runCommand "dejavu-serif-regular" { } ''
+    mkdir -p $out/share/fonts/truetype
+    cp ${dejavu_fonts}/share/fonts/truetype/DejaVuSerif.ttf $out/share/fonts/truetype/
+  '';
+  fontsConf = makeFontsConf { fontDirectories = [ dejavuSerifRegular ]; };
 in
 buildPythonPackage rec {
   pname = "python-fontconfig";
@@ -43,8 +47,6 @@ buildPythonPackage rec {
     ${python.pythonOnBuildForHost.interpreter} setup.py build_ext -i
   '';
 
-  nativeCheckInputs = [ dejavu_fonts ];
-
   preCheck = ''
     export FONTCONFIG_FILE=${fontsConf};
   '';
