From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amphetype: modernize
Date: Wed, 31 Dec 2025 13:22:37 +0000
Message-ID: <475600.patch.7ea688663284@nixpkgs.nixlore.dev>
In-Reply-To: <475600@nixpkgs.nixlore.dev>
References: <475600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475600/commits/7ea68866328481c3d19294970970aede169b8ed9
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amphetype/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/am/amphetype/package.nix b/pkgs/by-name/am/amphetype/package.nix
index db9b9d50f639..d276b13cd6ca 100644
--- a/pkgs/by-name/am/amphetype/package.nix
+++ b/pkgs/by-name/am/amphetype/package.nix
@@ -1,7 +1,7 @@
 {
+  lib,
   copyDesktopItems,
   fetchFromGitLab,
-  lib,
   makeDesktopItem,
   python3Packages,
   qt5,
@@ -29,7 +29,6 @@ python3Packages.buildPythonApplication {
   ];
 
   buildInputs = [
-    qt5.qtbase
     qt5.qtwayland
   ];
 
@@ -43,12 +42,11 @@ python3Packages.buildPythonApplication {
     translitcodec
   ];
 
-  dontWrapQtApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
+  makeWrapperArgs = [
+    "\${qtWrapperArgs[@]}"
+  ];
 
+  # no tests
   doCheck = false;
 
   desktopItems = [
