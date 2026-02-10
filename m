From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pixel2svg: fix build
Date: Tue, 10 Feb 2026 00:17:23 +0000
Message-ID: <488903.patch.932d2d1f7d22@nixpkgs.nixlore.dev>
In-Reply-To: <488903@nixpkgs.nixlore.dev>
References: <488903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488903/commits/932d2d1f7d22dc7d283fd023be324044180cc42c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adds versionCheckHook and modernises

(cherry picked from commit 8e7b7c660c7fb5ef2ad24b45398e6452d5a83b21)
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
index 6a1fded71e5a..2a8203da4f80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11236,7 +11236,7 @@ with pkgs;
 
   pinboard-notes-backup = haskell.lib.compose.justStaticExecutables haskellPackages.pinboard-notes-backup;
 
-  pixel2svg = python310Packages.callPackage ../tools/graphics/pixel2svg { };
+  pixel2svg = python311Packages.callPackage ../tools/graphics/pixel2svg { };
 
   inherit (callPackage ../applications/virtualization/singularity/packages.nix { })
     apptainer
