From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] slither-analyzer: 0.11.3 -> 0.11.5
Date: Tue, 27 Jan 2026 23:06:41 +0000
Message-ID: <484567.patch.eae5abd99a4e@nixpkgs.nixlore.dev>
In-Reply-To: <484567@nixpkgs.nixlore.dev>
References: <484567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484567/commits/eae5abd99a4eddd22e33981ee58194d0bb373015
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/crytic/slither/releases/tag/0.11.5
---
 .../python-modules/slither-analyzer/default.nix   | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/slither-analyzer/default.nix b/pkgs/development/python-modules/slither-analyzer/default.nix
index f7f133bef25d..d77c8c006510 100644
--- a/pkgs/development/python-modules/slither-analyzer/default.nix
+++ b/pkgs/development/python-modules/slither-analyzer/default.nix
@@ -4,10 +4,10 @@
   buildPythonPackage,
   crytic-compile,
   fetchFromGitHub,
+  hatchling,
   makeWrapper,
   packaging,
   prettytable,
-  setuptools-scm,
   solc,
   web3,
   withSolc ? false,
@@ -17,22 +17,21 @@
 
 buildPythonPackage rec {
   pname = "slither-analyzer";
-  version = "0.11.3";
+  version = "0.11.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "crytic";
     repo = "slither";
     tag = version;
-    hash = "sha256-HgPQPyxDvKrmqGiHjiVGxEguYUcaNYwK1gZoMMkQWhM=";
+    hash = "sha256-sy1vE9XniwyvvZRFnnKhPfmYh2auHHcMel9sZx2YK3c=";
   };
 
-  nativeBuildInputs = [
-    makeWrapper
-    setuptools-scm
-  ];
+  build-system = [ hatchling ];
+
+  nativeBuildInputs = [ makeWrapper ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     crytic-compile
     packaging
     prettytable
