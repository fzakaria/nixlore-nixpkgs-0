From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.snuggs: migrate to pyproject
Date: Sun, 05 Jul 2026 22:04:49 +0000
Message-ID: <538797.patch.d3566faecc31@nixpkgs.nixlore.dev>
In-Reply-To: <538797@nixpkgs.nixlore.dev>
References: <538797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538797/commits/d3566faecc315d6b60028b44427b65d6b1db2fe6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/snuggs/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snuggs/default.nix b/pkgs/development/python-modules/snuggs/default.nix
index a2833b340713..86f350694bdb 100644
--- a/pkgs/development/python-modules/snuggs/default.nix
+++ b/pkgs/development/python-modules/snuggs/default.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   click,
   numpy,
+  setuptools,
   pyparsing,
   pytestCheckHook,
   hypothesis,
@@ -13,7 +14,7 @@
 buildPythonPackage rec {
   pname = "snuggs";
   version = "1.4.7";
-  format = "setuptools";
+  pyproject = true;
 
   # Pypi doesn't ship the tests, so we fetch directly from GitHub
   src = fetchFromGitHub {
@@ -23,6 +24,8 @@ buildPythonPackage rec {
     sha256 = "1p3lh9s2ylsnrzbs931y2vn7mp2y2xskgqmh767c9l1a33shfgwf";
   };
 
+  build-system = [ setuptools ];
+
   patches = [
     # Use non-strict xfail for failing tests
     # https://github.com/mapbox/snuggs/pull/28
@@ -32,7 +35,7 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     click
     numpy
     pyparsing
