From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] termdown: 1.18.0 -> 2.0.0
Date: Tue, 12 May 2026 20:26:12 +0000
Message-ID: <519538.patch.26d4beff0be6@nixpkgs.nixlore.dev>
In-Reply-To: <519538@nixpkgs.nixlore.dev>
References: <519538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519538/commits/26d4beff0be641aa0f1e52f4b00d16d2064ef12c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trehn/termdown/compare/1.18.0...2.0.0

Changelog: https://github.com/trehn/termdown/blob/2.0.0/CHANGELOG.md
---
 pkgs/applications/misc/termdown/default.nix | 26 ++++++++++-----------
 pkgs/top-level/all-packages.nix             |  2 +-
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/misc/termdown/default.nix b/pkgs/applications/misc/termdown/default.nix
index 6e1a4172bd27..f1737d98970e 100644
--- a/pkgs/applications/misc/termdown/default.nix
+++ b/pkgs/applications/misc/termdown/default.nix
@@ -1,33 +1,33 @@
 {
   lib,
   fetchFromGitHub,
-  buildPythonApplication,
-  click,
-  pyfiglet,
-  python-dateutil,
-  setuptools,
+  python3Packages,
 }:
 
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "termdown";
-  version = "1.18.0";
-  format = "setuptools";
+  version = "2.0.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "trehn";
     repo = "termdown";
     tag = version;
-    hash = "sha256-Hnk/MOYdbOl14fI0EFbIq7Hmc7TyhcZWGEg2/jmNJ5Y=";
+    hash = "sha256-G2YOAC+b++oQUicZcY28qVDy2XqW2SuzhXcVqeSQkh8=";
   };
 
-  dependencies = [
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    art
+    pillow
     python-dateutil
-    click
-    pyfiglet
-    setuptools
   ];
 
   meta = {
+    changelog = "https://github.com/trehn/termdown/blob/${src.tag}/CHANGELOG.md";
     description = "Starts a countdown to or from TIMESPEC";
     mainProgram = "termdown";
     longDescription = "Countdown timer and stopwatch in your terminal";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5675f04cf75c..ab6fd24cad2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10308,7 +10308,7 @@ with pkgs;
         stdenv = if stdenv.hostPlatform.isDarwin then llvmPackages_19.stdenv else stdenv;
       };
 
-  termdown = python3Packages.callPackage ../applications/misc/termdown { };
+  termdown = callPackage ../applications/misc/termdown { };
 
   terminaltexteffects = with python3Packages; toPythonApplication terminaltexteffects;
 
