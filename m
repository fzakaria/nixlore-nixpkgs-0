From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python3Packages.dvc-hdfs: modernize
Date: Sun, 01 Mar 2026 10:05:26 +0000
Message-ID: <495478.patch.7761c9ba4303@nixpkgs.nixlore.dev>
In-Reply-To: <495478@nixpkgs.nixlore.dev>
References: <495478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495478/commits/7761c9ba4303a2ffc61a87c46f71ff626159d8b2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dvc-hdfs/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-hdfs/default.nix b/pkgs/development/python-modules/dvc-hdfs/default.nix
index 963033a1ecb7..0aedb3a6691f 100644
--- a/pkgs/development/python-modules/dvc-hdfs/default.nix
+++ b/pkgs/development/python-modules/dvc-hdfs/default.nix
@@ -8,7 +8,7 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dvc-hdfs";
   version = "3.0.0";
   pyproject = true;
@@ -16,16 +16,16 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "iterative";
     repo = "dvc-hdfs";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-Bo8+El5GC7iyT8SxaJquWFG29BOeilmEMDtTG+RkDGI=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     dvc
     fsspec
   ]
@@ -39,8 +39,8 @@ buildPythonPackage rec {
   meta = {
     description = "HDFS/WebHDFS plugin for dvc";
     homepage = "https://github.com/iterative/dvc-hdfs";
-    changelog = "https://github.com/iterative/dvc-hdfs/releases/tag/${version}";
+    changelog = "https://github.com/iterative/dvc-hdfs/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
