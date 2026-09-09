From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.crcmod: migrate to pyproject
Date: Wed, 09 Sep 2026 11:39:30 +0000
Message-ID: <561573.patch.5c2f79b8030f@nixpkgs.nixlore.dev>
In-Reply-To: <561573@nixpkgs.nixlore.dev>
References: <561573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561573/commits/5c2f79b8030f31dc1040bcf8a8258ae73285c263
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/crcmod/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/crcmod/default.nix b/pkgs/development/python-modules/crcmod/default.nix
index abc09b656042..2d12cd8ebc89 100644
--- a/pkgs/development/python-modules/crcmod/default.nix
+++ b/pkgs/development/python-modules/crcmod/default.nix
@@ -2,18 +2,21 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "crcmod";
   version = "1.7";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "07k0hgr42vw2j92cln3klxka81f33knd7459cn3d8aszvfh52w6w";
   };
 
+  build-system = [ setuptools ];
+
   meta = {
     description = "Python module for generating objects that compute the Cyclic Redundancy Check (CRC)";
     homepage = "https://crcmod.sourceforge.net/";
