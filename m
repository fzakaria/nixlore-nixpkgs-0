From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] novelwriter: add missing GSettings schemata
Date: Mon, 07 Dec 2026 17:07:43 +0000
Message-ID: <598829.patch.177393b1bca3@nixpkgs.nixlore.dev>
In-Reply-To: <598829@nixpkgs.nixlore.dev>
References: <598829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598829/commits/177393b1bca3c1c1272e9cdf08795e8781475be8
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #526119
---
 pkgs/by-name/no/novelwriter/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/no/novelwriter/package.nix b/pkgs/by-name/no/novelwriter/package.nix
index 22077cb802c8..25a5c922e256 100644
--- a/pkgs/by-name/no/novelwriter/package.nix
+++ b/pkgs/by-name/no/novelwriter/package.nix
@@ -4,6 +4,7 @@
   python3,
   fetchFromGitHub,
   qt6,
+  wrapGAppsHook3,
   nix-update-script,
 }:
 let
@@ -21,8 +22,13 @@ python3.pkgs.buildPythonApplication {
     hash = "sha256-cAhqOTlwdhZpBHDxguKzdgvDjLKVIxIGGb1BOymWW5g=";
   };
 
-  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
-  buildInputs = [ qt6.qtbase ];
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    wrapGAppsHook3 # Required for file chooser schema
+  ];
+  buildInputs = [
+    qt6.qtbase
+  ];
 
   build-system = with python3.pkgs; [ setuptools ];
   dependencies = with python3.pkgs; [
@@ -41,9 +47,11 @@ python3.pkgs.buildPythonApplication {
   '';
 
   dontWrapQtApps = true;
+  dontWrapGApps = true;
 
-  postFixup = ''
-    wrapQtApp $out/bin/novelwriter
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
   passthru.updateScript = nix-update-script {
