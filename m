From: "eveeifyeve" <kbkk7250@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonup-ng: migrate from format to pyproject and use finalAttrs
Date: Fri, 17 Jul 2026 06:00:00 +0000
Message-ID: <542820.patch.05d3bb3a5be2@nixpkgs.nixlore.dev>
In-Reply-To: <542820@nixpkgs.nixlore.dev>
References: <542820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542820/commits/05d3bb3a5be28e7be5404b5c3e556c9957be08d5
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/protonup-ng/default.nix           | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/protonup-ng/default.nix b/pkgs/development/python-modules/protonup-ng/default.nix
index 845a69540800..553959f380ff 100644
--- a/pkgs/development/python-modules/protonup-ng/default.nix
+++ b/pkgs/development/python-modules/protonup-ng/default.nix
@@ -4,15 +4,16 @@
   fetchPypi,
   requests,
   configparser,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "protonup-ng";
   version = "0.2.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-rys9Noa3+w4phttfcI1OGEDfHMy8s80bm8kM8TzssQA=";
   };
 
@@ -21,7 +22,8 @@ buildPythonPackage rec {
       --replace "argparse" ""
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+  dependencies = [
     requests
     configparser
   ];
@@ -38,4 +40,4 @@ buildPythonPackage rec {
     ];
     mainProgram = "protonup";
   };
-}
+})
