From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.delorean: migrate to pyproject
Date: Mon, 07 Sep 2026 11:27:49 +0000
Message-ID: <560845.patch.b05ce6c4fffd@nixpkgs.nixlore.dev>
In-Reply-To: <560845@nixpkgs.nixlore.dev>
References: <560845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560845/commits/b05ce6c4fffd21e5836ba91e8becea7a7184e0e8
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/delorean/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/delorean/default.nix b/pkgs/development/python-modules/delorean/default.nix
index 81bfbf076640..0a675321de99 100644
--- a/pkgs/development/python-modules/delorean/default.nix
+++ b/pkgs/development/python-modules/delorean/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   babel,
   humanize,
   python-dateutil,
@@ -12,7 +13,7 @@
 buildPythonPackage rec {
   pname = "delorean";
   version = "1.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "Delorean";
@@ -20,7 +21,9 @@ buildPythonPackage rec {
     hash = "sha256-/md4bhIzhSOEi+xViKZYxNQl4S1T61HP74cL7I9XYTQ=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     babel
     humanize
     python-dateutil
