From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pychess: pin to python312Packages
Date: Thu, 11 Sep 2025 18:22:14 +0000
Message-ID: <442126.patch.e4b5356390e9@nixpkgs.nixlore.dev>
In-Reply-To: <442126@nixpkgs.nixlore.dev>
References: <442126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442126/commits/e4b5356390e9ab31d23b01f977c0a143525c7209
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for #442080, result of telnetlib removal from stdlib in Python 3.13.
---
 pkgs/by-name/py/pychess/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/py/pychess/package.nix b/pkgs/by-name/py/pychess/package.nix
index ea52b105a179..17f089a1d22a 100644
--- a/pkgs/by-name/py/pychess/package.nix
+++ b/pkgs/by-name/py/pychess/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3Packages,
+  python312Packages,
   fetchFromGitHub,
   pkg-config,
   gobject-introspection,
@@ -11,7 +11,7 @@
   writableTmpDirAsHomeHook,
 }:
 
-python3Packages.buildPythonApplication rec {
+python312Packages.buildPythonApplication rec {
   pname = "pychess";
   version = "1.0.5";
   pyproject = true;
@@ -36,9 +36,9 @@ python3Packages.buildPythonApplication rec {
     gtksourceview
   ];
 
-  build-system = with python3Packages; [ setuptools ];
+  build-system = with python312Packages; [ setuptools ];
 
-  dependencies = with python3Packages; [
+  dependencies = with python312Packages; [
     pygobject3
     pycairo
     sqlalchemy
