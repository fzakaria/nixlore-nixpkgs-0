From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pickleshare: migrate to pyproject
Date: Sun, 07 Jun 2026 21:50:34 +0000
Message-ID: <529269.patch.064f2cc2a7ff@nixpkgs.nixlore.dev>
In-Reply-To: <529269@nixpkgs.nixlore.dev>
References: <529269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529269/commits/064f2cc2a7fff3a66a5e0b77e6d6258d586f4b23
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pickleshare/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pickleshare/default.nix b/pkgs/development/python-modules/pickleshare/default.nix
index a22dfd8955fd..7d63e71a7a7a 100644
--- a/pkgs/development/python-modules/pickleshare/default.nix
+++ b/pkgs/development/python-modules/pickleshare/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   path,
 }:
 
 buildPythonPackage (finalAttrs: {
-  version = "0.7.5";
-  format = "setuptools";
   pname = "pickleshare";
+  version = "0.7.5";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -17,7 +18,9 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-h2g9R5ZcHaZc2srzHIRB0SuARM3smspQDNePwsaDr8o=";
   };
 
-  propagatedBuildInputs = [ path ];
+  build-system = [ setuptools ];
+
+  dependencies = [ path ];
 
   # No proper test suite
   doCheck = false;
