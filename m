From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jkqtplotter: 5.0.0-unstable-2025-10-13 -> 5.0.0-unstable-2025-12-26
Date: Wed, 18 Feb 2026 11:06:38 +0000
Message-ID: <491734.patch.0d909b9c489c@nixpkgs.nixlore.dev>
In-Reply-To: <491734@nixpkgs.nixlore.dev>
References: <491734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491734/commits/0d909b9c489c7fcf3c2ee32e9e11cc130460a305
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/jkqtplotter/default.nix | 13 ++++++-------
 pkgs/top-level/all-packages.nix                    |  2 +-
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/jkqtplotter/default.nix b/pkgs/development/libraries/jkqtplotter/default.nix
index 8699da76be4b..5a9d3440c2a4 100644
--- a/pkgs/development/libraries/jkqtplotter/default.nix
+++ b/pkgs/development/libraries/jkqtplotter/default.nix
@@ -4,28 +4,27 @@
   fetchFromGitHub,
   fetchpatch,
   cmake,
-  qttools,
-  wrapQtAppsHook,
+  qt6,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jkqtplotter";
-  version = "5.0.0-unstable-2025-10-13";
+  version = "5.0.0-unstable-2025-12-26";
 
   src = fetchFromGitHub {
     owner = "jkriege2";
     repo = "JKQtPlotter";
-    rev = "d243218119b1632987df26baea0d4bc6ccdee533";
-    hash = "sha256-fLkZGl4LYr9zdGjxxhcU6IZkpXV/Sex4TC9DFPyw43M=";
+    rev = "ff89c53057ab15ac6dd7b9ebfd6713cef0ce9676";
+    hash = "sha256-rx1TWDAXHFo+LgylfkPqWIiHAJ9FKsQ4s9QSFHiBHC8=";
   };
 
   nativeBuildInputs = [
     cmake
-    wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    qttools
+    qt6.qttools
   ];
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70ef90e6905b..3c13c373c0a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2693,7 +2693,7 @@ with pkgs;
 
   jl = haskellPackages.jl;
 
-  jkqtplotter = libsForQt5.callPackage ../development/libraries/jkqtplotter { };
+  jkqtplotter = callPackage ../development/libraries/jkqtplotter { };
 
   jpylyzer = with python3Packages; toPythonApplication jpylyzer;
 
