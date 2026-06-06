From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.calysto: migrate to pyproject
Date: Sat, 06 Jun 2026 15:15:46 +0000
Message-ID: <528846.patch.db9fab6d4cec@nixpkgs.nixlore.dev>
In-Reply-To: <528846@nixpkgs.nixlore.dev>
References: <528846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528846/commits/db9fab6d4ceca03a0708131bf5e01cb11364f9d5
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/calysto/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/calysto/default.nix b/pkgs/development/python-modules/calysto/default.nix
index a9e62370f4c3..31ef18629c28 100644
--- a/pkgs/development/python-modules/calysto/default.nix
+++ b/pkgs/development/python-modules/calysto/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   metakernel,
   svgwrite,
   ipywidgets,
@@ -12,7 +13,7 @@
 buildPythonPackage rec {
   pname = "calysto";
   version = "1.0.6";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Calysto";
@@ -21,7 +22,9 @@ buildPythonPackage rec {
     hash = "sha256-lr/cHFshpFs/PGMCsa3FKMRPTP+eE9ziH5XCpV+KzO8=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     metakernel
     svgwrite
     ipywidgets
