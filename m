From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.stdiomask: migrate to pyproject
Date: Sun, 30 Aug 2026 11:44:46 +0000
Message-ID: <557985.patch.0aa72857cad3@nixpkgs.nixlore.dev>
In-Reply-To: <557985@nixpkgs.nixlore.dev>
References: <557985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557985/commits/0aa72857cad386230bd719a13d42baab354cd707
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/stdiomask/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/stdiomask/default.nix b/pkgs/development/python-modules/stdiomask/default.nix
index 84152907af9f..b1b4a9e1c342 100644
--- a/pkgs/development/python-modules/stdiomask/default.nix
+++ b/pkgs/development/python-modules/stdiomask/default.nix
@@ -2,18 +2,21 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "stdiomask";
   version = "0.0.6";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "19m3p6i7fj7nmkbsjhiha3f2l7d05j9gf9ha2pd0pqfrx9lp1r61";
   };
 
+  build-system = [ setuptools ];
+
   # tests are not published: https://github.com/asweigart/stdiomask/issues/5
   doCheck = false;
   pythonImportsCheck = [ "stdiomask" ];
