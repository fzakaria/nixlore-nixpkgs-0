From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python313Packages.python-codon-tables: modernize
Date: Thu, 28 Aug 2025 10:31:15 +0000
Message-ID: <437875.patch.c20e372ed2cf@nixpkgs.nixlore.dev>
In-Reply-To: <437875@nixpkgs.nixlore.dev>
References: <437875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437875/commits/c20e372ed2cffcd2bdf8892f06943435c64fe11d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-codon-tables/default.nix           | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-codon-tables/default.nix b/pkgs/development/python-modules/python-codon-tables/default.nix
index af72906af4eb..50a2c3b8aec6 100644
--- a/pkgs/development/python-modules/python-codon-tables/default.nix
+++ b/pkgs/development/python-modules/python-codon-tables/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "python-codon-tables";
   version = "0.1.18";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "python_codon_tables";
@@ -15,6 +16,8 @@ buildPythonPackage rec {
     hash = "sha256-c/VSmArSkq+46LzW3r+CQEG1mwp87ACbZ7EWkMOGOQc=";
   };
 
+  build-system = [ setuptools ];
+
   # no tests in tarball
   doCheck = false;
 
