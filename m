From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.dissononce: migrate to pyproject
Date: Sun, 30 Aug 2026 12:42:27 +0000
Message-ID: <558009.patch.c37d8f265ff6@nixpkgs.nixlore.dev>
In-Reply-To: <558009@nixpkgs.nixlore.dev>
References: <558009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558009/commits/c37d8f265ff68e642633ff8a6042445eff659f6a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/dissononce/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dissononce/default.nix b/pkgs/development/python-modules/dissononce/default.nix
index 115b1866e1ae..65426aa0eedf 100644
--- a/pkgs/development/python-modules/dissononce/default.nix
+++ b/pkgs/development/python-modules/dissononce/default.nix
@@ -2,6 +2,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
+  setuptools,
   pytest,
   cryptography,
   transitions,
@@ -10,7 +11,7 @@
 buildPythonPackage rec {
   pname = "dissononce";
   version = "0.34.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tgalal";
@@ -19,12 +20,14 @@ buildPythonPackage rec {
     sha256 = "0hn64qfr0d5npmza6rjyxwwp12k2z2y1ma40zpl104ghac6g3mbs";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytest ];
   checkPhase = ''
     HOME=$(mktemp -d) py.test tests/
   '';
 
-  propagatedBuildInputs = [
+  dependencies = [
     cryptography
     transitions
   ];
