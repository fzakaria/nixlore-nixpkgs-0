From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pixel2svg: fix build
Date: Sat, 07 Feb 2026 11:24:44 +0000
Message-ID: <487923.patch.8e7b7c660c7f@nixpkgs.nixlore.dev>
In-Reply-To: <487923@nixpkgs.nixlore.dev>
References: <487923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487923/commits/8e7b7c660c7fb5ef2ad24b45398e6452d5a83b21
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adds versionCheckHook and modernises
---
 pkgs/tools/graphics/pixel2svg/default.nix | 19 ++++++++++++-------
 pkgs/top-level/all-packages.nix           |  2 +-
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/graphics/pixel2svg/default.nix b/pkgs/tools/graphics/pixel2svg/default.nix
index 196b897f1cf8..0fa3ec233927 100644
--- a/pkgs/tools/graphics/pixel2svg/default.nix
+++ b/pkgs/tools/graphics/pixel2svg/default.nix
@@ -1,26 +1,31 @@
 {
   lib,
-  buildPythonPackage,
+  buildPythonApplication,
   fetchurl,
   pillow,
   svgwrite,
+  versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonApplication (finalAttrs: {
   pname = "pixel2svg";
   version = "0.3.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchurl {
-    url = "https://static.florian-berger.de/pixel2svg-${version}.zip";
-    sha256 = "sha256-aqcTTmZKcdRdVd8GGz5cuaQ4gjPapVJNtiiZu22TZgQ=";
+    url = "https://static.florian-berger.de/pixel2svg-${finalAttrs.version}.zip";
+    hash = "sha256-aqcTTmZKcdRdVd8GGz5cuaQ4gjPapVJNtiiZu22TZgQ=";
   };
 
-  propagatedBuildInputs = [
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
     pillow
     svgwrite
   ];
 
+  nativeCheckInputs = [ versionCheckHook ];
+
   meta = {
     homepage = "https://florian-berger.de/en/software/pixel2svg/";
     description = "Converts pixel art to SVG - pixel by pixel";
@@ -28,4 +33,4 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ annaaurora ];
     mainProgram = "pixel2svg.py";
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a94717248bc..6672535c34f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10165,7 +10165,7 @@ with pkgs;
 
   pinboard-notes-backup = haskell.lib.compose.justStaticExecutables haskellPackages.pinboard-notes-backup;
 
-  pixel2svg = python310Packages.callPackage ../tools/graphics/pixel2svg { };
+  pixel2svg = python311Packages.callPackage ../tools/graphics/pixel2svg { };
 
   inherit (callPackage ../applications/virtualization/singularity/packages.nix { })
     apptainer
