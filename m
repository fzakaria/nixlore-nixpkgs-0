From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cson: migrate to pyproject
Date: Mon, 07 Sep 2026 12:11:49 +0000
Message-ID: <560872.patch.8b78d47c1791@nixpkgs.nixlore.dev>
In-Reply-To: <560872@nixpkgs.nixlore.dev>
References: <560872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560872/commits/8b78d47c1791eafd177fe2884275a312f4ada6f1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/cson/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cson/default.nix b/pkgs/development/python-modules/cson/default.nix
index dec4d63c3035..b5d906256199 100644
--- a/pkgs/development/python-modules/cson/default.nix
+++ b/pkgs/development/python-modules/cson/default.nix
@@ -2,20 +2,23 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   speg,
 }:
 
 buildPythonPackage rec {
   pname = "cson";
   version = "0.8";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-7owBZvzR9ReJiHGX4+g1Sse++jlvwpcGvOta8l7cngE=";
   };
 
-  propagatedBuildInputs = [ speg ];
+  build-system = [ setuptools ];
+
+  dependencies = [ speg ];
 
   pythonImportsCheck = [ "cson" ];
 
