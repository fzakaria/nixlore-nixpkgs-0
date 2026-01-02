From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] python3Packages.python-mapnik: remove superfluous stdenv parameter to buildPythonApplication
Date: Fri, 02 Jan 2026 22:44:57 +0000
Message-ID: <476401.patch.abb6ad9548ea@nixpkgs.nixlore.dev>
In-Reply-To: <476401@nixpkgs.nixlore.dev>
References: <476401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476401/commits/abb6ad9548ead9055f869f1c4b99014a6778b6c4
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication`
is deprecated with `oldestSupportedRelease = 2511`.
Passing `python.stdenv` to `buildPythonApplication` doensn't do anything
---
 pkgs/development/python-modules/python-mapnik/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
index 5a37c6cc8d32..8c5874ea7f19 100644
--- a/pkgs/development/python-modules/python-mapnik/default.nix
+++ b/pkgs/development/python-modules/python-mapnik/default.nix
@@ -5,6 +5,7 @@
   replaceVars,
   isPyPy,
   python,
+  stdenv,
   setuptools,
   pillow,
   pycairo,
@@ -27,7 +28,7 @@
   pybind11,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "python-mapnik";
   version = "4.1.3.unstable-2025-09-25";
   pyproject = true;
@@ -49,8 +50,6 @@ buildPythonPackage rec {
     })
   ];
 
-  stdenv = python.stdenv;
-
   build-system = [ setuptools ];
 
   nativeBuildInputs = [
