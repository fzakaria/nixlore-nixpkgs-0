From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sv-ttk: migrate to pyproject
Date: Sun, 30 Aug 2026 12:33:22 +0000
Message-ID: <558005.patch.bdb185ff490b@nixpkgs.nixlore.dev>
In-Reply-To: <558005@nixpkgs.nixlore.dev>
References: <558005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558005/commits/bdb185ff490b9b7c81625fac25658c914d7be293
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/sv-ttk/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sv-ttk/default.nix b/pkgs/development/python-modules/sv-ttk/default.nix
index c787c092b907..9df03ef98bd4 100644
--- a/pkgs/development/python-modules/sv-ttk/default.nix
+++ b/pkgs/development/python-modules/sv-ttk/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   tkinter,
 }:
 
 buildPythonPackage rec {
   pname = "sv-ttk";
   version = "2.6.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit version;
@@ -16,10 +17,12 @@ buildPythonPackage rec {
     hash = "sha256-R1idXiA5jPQE6DYvJPPtSPODDNCs4FbYM1T6Jdjk/kg=";
   };
 
+  build-system = [ setuptools ];
+
   # No tests available
   doCheck = false;
 
-  propagatedBuildInputs = [ tkinter ];
+  dependencies = [ tkinter ];
 
   pythonImportsCheck = [ "sv_ttk" ];
 
