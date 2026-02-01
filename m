From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.ydata-profiling: cleanup
Date: Sun, 01 Feb 2026 21:33:51 +0000
Message-ID: <486042.patch.490c7d2129f9@nixpkgs.nixlore.dev>
In-Reply-To: <486042@nixpkgs.nixlore.dev>
References: <486042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486042/commits/490c7d2129f9373df0d22fc4efc073ebec1b1b95
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ydata-profiling/default.nix               | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/ydata-profiling/default.nix b/pkgs/development/python-modules/ydata-profiling/default.nix
index 7f3a564c81c0..05c1e8d76d40 100644
--- a/pkgs/development/python-modules/ydata-profiling/default.nix
+++ b/pkgs/development/python-modules/ydata-profiling/default.nix
@@ -2,7 +2,12 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
   dacite,
   filetype,
   imagehash,
@@ -14,22 +19,23 @@
   numpy,
   pandas,
   phik,
-  pyarrow,
   pydantic,
   pyyaml,
   requests,
   scipy,
-  setuptools,
-  setuptools-scm,
   seaborn,
   statsmodels,
   tqdm,
   typeguard,
   visions,
   wordcloud,
+
+  # tests
+  pyarrow,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ydata-profiling";
   version = "4.18.1";
   pyproject = true;
@@ -37,7 +43,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ydataai";
     repo = "ydata-profiling";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-CNeHsOpFkKvcCWGEholabcsqXJzINUUxFZ7I5bPBoYM=";
   };
 
@@ -48,7 +54,7 @@ buildPythonPackage rec {
   '';
 
   preBuild = ''
-    echo ${version} > VERSION
+    echo ${finalAttrs.version} > VERSION
   '';
 
   build-system = [
@@ -119,9 +125,9 @@ buildPythonPackage rec {
   meta = {
     description = "Create HTML profiling reports from Pandas DataFrames";
     homepage = "https://ydata-profiling.ydata.ai";
-    changelog = "https://github.com/ydataai/ydata-profiling/releases/tag/v${version}";
+    changelog = "https://github.com/ydataai/ydata-profiling/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
     mainProgram = "ydata_profiling";
   };
-}
+})
