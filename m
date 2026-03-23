From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.biopython: fix numpy >= 2.4 compatibility
Date: Mon, 23 Mar 2026 13:20:33 +0000
Message-ID: <502642.patch.b8ec97a76dee@nixpkgs.nixlore.dev>
In-Reply-To: <502642@nixpkgs.nixlore.dev>
References: <502642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502642/commits/b8ec97a76dee8c1c88105f78d5fbc0a84e6140d4
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/biopython/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/biopython/default.nix b/pkgs/development/python-modules/biopython/default.nix
index d2d56fded6ce..77c652a0f687 100644
--- a/pkgs/development/python-modules/biopython/default.nix
+++ b/pkgs/development/python-modules/biopython/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
   setuptools,
   numpy,
 }:
@@ -16,6 +17,14 @@ buildPythonPackage rec {
     hash = "sha256-k6ULWGpNLOxoqy+Z0D71g8V2HY+6VTXLjoHaeB0Nkv8=";
   };
 
+  patches = [
+    # Numpy 2.4 compatibility
+    (fetchpatch {
+      url = "https://github.com/biopython/biopython/pull/5161.patch";
+      hash = "sha256-oN0nNlhvshIgNrmm+tIeCAJx1U/OqhdL4tj51DV2CHU=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [ numpy ];
@@ -33,8 +42,6 @@ buildPythonPackage rec {
   '';
 
   meta = {
-    # https://github.com/biopython/biopython/issues/5135
-    broken = lib.versionAtLeast numpy.version "2.4";
     description = "Python library for bioinformatics";
     longDescription = ''
       Biopython is a set of freely available tools for biological computation
