From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.astropy-helpers: add pkg-resources-backport
Date: Fri, 02 Oct 2026 22:30:24 +0000
Message-ID: <569606.patch.cf9fd2c4b035@nixpkgs.nixlore.dev>
In-Reply-To: <569606@nixpkgs.nixlore.dev>
References: <569606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569606/commits/cf9fd2c4b03582d77164b1f59688d5b132254a44
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/astropy-helpers/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/astropy-helpers/default.nix b/pkgs/development/python-modules/astropy-helpers/default.nix
index f0938e83a7ab..2b0539e5cf73 100644
--- a/pkgs/development/python-modules/astropy-helpers/default.nix
+++ b/pkgs/development/python-modules/astropy-helpers/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  pkg-resources-backport,
 }:
 
 buildPythonPackage rec {
@@ -22,7 +23,10 @@ buildPythonPackage rec {
     ./python-imp.patch
   ];
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    pkg-resources-backport
+  ];
 
   pythonImportsCheck = [ "astropy_helpers" ];
 
