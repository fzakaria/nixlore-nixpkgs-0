From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.urwidgets: refactor
Date: Sun, 31 Aug 2025 12:10:18 +0000
Message-ID: <438872.patch.75eb5bee1aa8@nixpkgs.nixlore.dev>
In-Reply-To: <438872@nixpkgs.nixlore.dev>
References: <438872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438872/commits/75eb5bee1aa8a75001e3fdab671f8bc32aa024bf
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urwidgets/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/urwidgets/default.nix b/pkgs/development/python-modules/urwidgets/default.nix
index d8a9f39c855c..7533e545978d 100644
--- a/pkgs/development/python-modules/urwidgets/default.nix
+++ b/pkgs/development/python-modules/urwidgets/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   setuptools,
   urwid,
 }:
@@ -12,8 +11,6 @@ buildPythonPackage rec {
   version = "0.2.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "AnonymouX47";
     repo = "urwidgets";
@@ -21,9 +18,9 @@ buildPythonPackage rec {
     hash = "sha256-RgY7m0smcdUspGkCdzepxruEMDq/mAsVFNjHMLoWAyc=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ urwid ];
+  dependencies = [ urwid ];
 
   pythonRelaxDeps = [ "urwid" ];
 
@@ -32,7 +29,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Collection of widgets for urwid";
     homepage = "https://github.com/AnonymouX47/urwidgets";
-    changelog = "https://github.com/AnonymouX47/urwidgets/releases/tag/v${version}";
+    changelog = "https://github.com/AnonymouX47/urwidgets/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ huyngo ];
   };
