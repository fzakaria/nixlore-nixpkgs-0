From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.j2cli: modernize and migrate to pyproject
Date: Fri, 22 May 2026 12:37:45 +0000
Message-ID: <523012.patch.f52c659ee2d8@nixpkgs.nixlore.dev>
In-Reply-To: <523012@nixpkgs.nixlore.dev>
References: <523012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523012/commits/f52c659ee2d8f972212178b8a1dfc86845474421
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/j2cli/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/j2cli/default.nix b/pkgs/development/python-modules/j2cli/default.nix
index 1971cf8a1b77..5212ff29ca4e 100644
--- a/pkgs/development/python-modules/j2cli/default.nix
+++ b/pkgs/development/python-modules/j2cli/default.nix
@@ -8,22 +8,21 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "j2cli";
   version = "0.3.10";
-  format = "setuptools";
   disabled = pythonAtLeast "3.12";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     sha256 = "6f6f643b3fa5c0f72fbe9f07e246f8e138052b9f689e14c7c64d582c59709ae4";
   };
 
-  doCheck = false; # tests aren't installed thus aren't found, so skip
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+  dependencies = [
     jinja2
     pyyaml
-    setuptools
   ];
 
   meta = {
@@ -40,4 +39,4 @@ buildPythonPackage rec {
       SuperSandro2000
     ];
   };
-}
+})
