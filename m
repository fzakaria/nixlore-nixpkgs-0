From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.deemix: migrate to pyproject
Date: Mon, 07 Sep 2026 11:29:47 +0000
Message-ID: <560848.patch.3c9d9e686c48@nixpkgs.nixlore.dev>
In-Reply-To: <560848@nixpkgs.nixlore.dev>
References: <560848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560848/commits/3c9d9e686c4854ed6728f97af84c4e7cee1f5461
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/deemix/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deemix/default.nix b/pkgs/development/python-modules/deemix/default.nix
index 25a00bde327c..e1ad5c474b2b 100644
--- a/pkgs/development/python-modules/deemix/default.nix
+++ b/pkgs/development/python-modules/deemix/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   spotipy,
   click,
   pycryptodomex,
@@ -13,14 +14,16 @@
 buildPythonPackage rec {
   pname = "deemix";
   version = "3.6.6";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-xEahzA1PIrGPfnnOcuXQLVQpSVOUFk6/0v9ViLgWCwk=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     spotipy
     click
     pycryptodomex
