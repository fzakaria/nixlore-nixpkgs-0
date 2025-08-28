From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysam: 0.22.1-unstable-2024-10-30 -> 0.23.3
Date: Thu, 28 Aug 2025 19:48:22 +0000
Message-ID: <438006.patch.08c314e4cb88@nixpkgs.nixlore.dev>
In-Reply-To: <438006@nixpkgs.nixlore.dev>
References: <438006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438006/commits/08c314e4cb8837bd1045b587b1dc2e7c976ad865
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unstable version failed to install (failed pytest)
---
 pkgs/development/python-modules/pysam/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
index cdabdace5294..c0b3867a2ed0 100644
--- a/pkgs/development/python-modules/pysam/default.nix
+++ b/pkgs/development/python-modules/pysam/default.nix
@@ -13,11 +13,12 @@
   setuptools,
   samtools,
   zlib,
+  nix-update-script,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "pysam";
-  version = "0.22.1-unstable-2024-10-30";
+  version = "0.23.3";
   pyproject = true;
 
   # Fetching from GitHub instead of PyPi cause the 0.13 src release on PyPi is
@@ -26,8 +27,8 @@ buildPythonPackage {
   src = fetchFromGitHub {
     owner = "pysam-developers";
     repo = "pysam";
-    rev = "0eae5be21ac3ab3ac7aa770a3931e2977e37b909";
-    hash = "sha256-i8glYSpuCRNhNtK4i6eUrerz8daiMfY/YgDwgSuELbc=";
+    tag = "v${version}";
+    hash = "sha256-yOLnfuGQW+j0nHy4MRlwurZMpeRHTGmQ9eLmihcAGoQ=";
   };
 
   nativeBuildInputs = [
@@ -75,6 +76,8 @@ buildPythonPackage {
     "pysam.libcvcf"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Python module for reading, manipulating and writing genome data sets";
     downloadPage = "https://github.com/pysam-developers/pysam";
