From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.trackpy: migrate to pyproject
Date: Sat, 06 Jun 2026 12:34:40 +0000
Message-ID: <528778.patch.53813bc60361@nixpkgs.nixlore.dev>
In-Reply-To: <528778@nixpkgs.nixlore.dev>
References: <528778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528778/commits/53813bc60361b1e3b4e26e52b9b2ca33e5ab605e
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trackpy/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trackpy/default.nix b/pkgs/development/python-modules/trackpy/default.nix
index 112189bf8251..13031abcd538 100644
--- a/pkgs/development/python-modules/trackpy/default.nix
+++ b/pkgs/development/python-modules/trackpy/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   looseversion,
   matplotlib,
   numba,
@@ -16,7 +17,7 @@
 buildPythonPackage (finalAttrs: {
   pname = "trackpy";
   version = "0.7";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "soft-matter";
@@ -25,7 +26,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-3e+gHdn/4n8T78eA3Gjz1TdSI4Hd935U2pqd8wG+U0M=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     looseversion
     matplotlib
     numba
