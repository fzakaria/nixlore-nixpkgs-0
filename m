From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.arelle: 2.30.25 -> 2.37.59
Date: Sat, 20 Sep 2025 11:46:08 +0000
Message-ID: <444607.patch.67cb82205b43@nixpkgs.nixlore.dev>
In-Reply-To: <444607@nixpkgs.nixlore.dev>
References: <444607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444607/commits/67cb82205b4309e5992a5cfce9fed26ea3dedbc3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Arelle/Arelle/compare/2.30.25...2.37.59

Changelog: https://github.com/Arelle/Arelle/releases/tag/2.37.59
---
 pkgs/development/python-modules/arelle/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
index 36429cc7fd47..4e3b9d6c7550 100644
--- a/pkgs/development/python-modules/arelle/default.nix
+++ b/pkgs/development/python-modules/arelle/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonAtLeast,
   fetchFromGitHub,
 
   setuptools,
@@ -45,16 +44,14 @@
 
 buildPythonPackage rec {
   pname = "arelle${lib.optionalString (!gui) "-headless"}";
-  version = "2.30.25";
+  version = "2.37.59";
   pyproject = true;
 
-  disabled = pythonAtLeast "3.13"; # Note: when updating, check if this is still needed
-
   src = fetchFromGitHub {
     owner = "Arelle";
     repo = "Arelle";
     tag = version;
-    hash = "sha256-xzTrFie97HDIqPZ4nzCh+0p/w0bTK12cS0FSsuIi7tY=";
+    hash = "sha256-ao4OKe3e1V3Df7396gVn4nqmpKNAbs5ny2y/GsxQwcE=";
   };
 
   outputs = [
@@ -141,6 +138,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    changelog = "https://github.com/Arelle/Arelle/releases/tag/${src.tag}";
     description = "Open source XBRL platform";
     longDescription = ''
       An open source facility for XBRL, the eXtensible Business Reporting
