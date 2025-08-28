From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python313Packages.dnachisel: modernize
Date: Thu, 28 Aug 2025 10:31:19 +0000
Message-ID: <437875.patch.d4728a0a68ab@nixpkgs.nixlore.dev>
In-Reply-To: <437875@nixpkgs.nixlore.dev>
References: <437875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437875/commits/d4728a0a68aba2a233882cb9a347f86074dcb406
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dnachisel/default.nix      | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/dnachisel/default.nix b/pkgs/development/python-modules/dnachisel/default.nix
index ad0ec55aec7c..b066b937d3c2 100644
--- a/pkgs/development/python-modules/dnachisel/default.nix
+++ b/pkgs/development/python-modules/dnachisel/default.nix
@@ -1,26 +1,24 @@
 {
   lib,
-  buildPythonPackage,
-  fetchFromGitHub,
   biopython,
+  buildPythonPackage,
   docopt,
+  fetchFromGitHub,
   flametree,
+  genome-collector,
+  matplotlib,
   numpy,
+  primer3,
   proglog,
   pytestCheckHook,
-  pythonOlder,
   python-codon-tables,
-  primer3,
-  genome-collector,
-  matplotlib,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "dnachisel";
   version = "3.2.16";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Edinburgh-Genome-Foundry";
@@ -29,7 +27,9 @@ buildPythonPackage rec {
     hash = "sha256-F+G7dwehUCHYKSGsLQR4OZg2NQ4677XMlN6jOcmz8No=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     biopython
     docopt
     flametree
