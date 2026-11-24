From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.datasalad: 0.6.0 -> 0.9.0
Date: Tue, 24 Nov 2026 14:42:34 +0000
Message-ID: <592601.patch.98a89f88dfad@nixpkgs.nixlore.dev>
In-Reply-To: <592601@nixpkgs.nixlore.dev>
References: <592601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592601/commits/98a89f88dfadc7b1f89c621fbfd6ee20059a661a
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../python-modules/datasalad/default.nix      | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/datasalad/default.nix b/pkgs/development/python-modules/datasalad/default.nix
index dedae58d34a2..d965ae830a9b 100644
--- a/pkgs/development/python-modules/datasalad/default.nix
+++ b/pkgs/development/python-modules/datasalad/default.nix
@@ -1,6 +1,6 @@
 {
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchgit,
   hatchling,
   hatch-vcs,
   lib,
@@ -11,16 +11,15 @@
   unzip,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "datasalad";
-  version = "0.6.0";
+  version = "0.9.0";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "datalad";
-    repo = "datasalad";
-    tag = "v${version}";
-    hash = "sha256-w00QY6oz0FgfgdY3f+mVRRnsOT0WJZV64ymgsXAINac=";
+  src = fetchgit {
+    url = "https://hub.datalad.org/datalad/datasalad.git";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yImgMl5HGWovnACCvgsDyetPoE2ubrZq0eZAddkF4Tk=";
   };
 
   build-system = [
@@ -40,9 +39,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "Pure-Python library with a collection of utilities for working with Git and git-annex";
-    changelog = "https://github.com/datalad/datasalad/blob/main/CHANGELOG.md";
-    homepage = "https://github.com/datalad/datasalad";
+    changelog = "https://hub.datalad.org/datalad/datasalad/src/branch/main/CHANGELOG.md";
+    homepage = "https://hub.datalad.org/datalad/datasalad";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ gador ];
   };
-}
+})
