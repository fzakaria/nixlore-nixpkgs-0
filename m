From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.pysam: refactor
Date: Sun, 31 Aug 2025 10:09:33 +0000
Message-ID: <438849.patch.9eb0b6c71dc9@nixpkgs.nixlore.dev>
In-Reply-To: <438849@nixpkgs.nixlore.dev>
References: <438849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438849/commits/9eb0b6c71dc918f66518eb8b0d210d83ac21b494
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysam/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
index 2282c6e12a54..3553d9540381 100644
--- a/pkgs/development/python-modules/pysam/default.nix
+++ b/pkgs/development/python-modules/pysam/default.nix
@@ -30,12 +30,15 @@ buildPythonPackage rec {
     hash = "sha256-yOLnfuGQW+j0nHy4MRlwurZMpeRHTGmQ9eLmihcAGoQ=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     cython
-    samtools
     setuptools
   ];
 
+  nativeBuildInputs = [
+    samtools
+  ];
+
   buildInputs = [
     bzip2
     curl
@@ -73,11 +76,13 @@ buildPythonPackage rec {
     "pysam.libchtslib"
     "pysam.libcutils"
     "pysam.libcvcf"
+    "pysam.libcsamtools"
   ];
 
   meta = {
     description = "Python module for reading, manipulating and writing genome data sets";
     downloadPage = "https://github.com/pysam-developers/pysam";
+    changelog = "https://github.com/pysam-developers/pysam/releases/tag/${src.tag}";
     homepage = "https://pysam.readthedocs.io";
     maintainers = with lib.maintainers; [ unode ];
     license = lib.licenses.mit;
