From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.umap-learn: 0.5.11 -> 0.5.12
Date: Fri, 10 Apr 2026 16:20:28 +0000
Message-ID: <508669.patch.161e0b9803a7@nixpkgs.nixlore.dev>
In-Reply-To: <508669@nixpkgs.nixlore.dev>
References: <508669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508669/commits/161e0b9803a7220a6e4e0918c4c8dbf9daafc60b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lmcinnes/umap/compare/release-0.5.11...release-0.5.12

Changelog: https://github.com/lmcinnes/umap/releases/tag/release-release-0.5.12
---
 .../python-modules/umap-learn/default.nix        | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/umap-learn/default.nix b/pkgs/development/python-modules/umap-learn/default.nix
index b6b16b5b5d42..239bcc3b898c 100644
--- a/pkgs/development/python-modules/umap-learn/default.nix
+++ b/pkgs/development/python-modules/umap-learn/default.nix
@@ -32,16 +32,16 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "umap-learn";
-  version = "0.5.11";
+  version = "0.5.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lmcinnes";
     repo = "umap";
-    tag = "release-${version}";
-    hash = "sha256-V63W9ax7iOq5+oZFRWaQbAws942JBeufnQ3IF4rcgko=";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-NORv3wJliKfft/+kMNKL133PKPN88Pt23yqbT1LjUKE=";
   };
 
   build-system = [ setuptools ];
@@ -55,7 +55,7 @@ buildPythonPackage rec {
     tqdm
   ];
 
-  optional-dependencies = rec {
+  optional-dependencies = {
     plot = [
       bokeh
       colorcet
@@ -77,8 +77,6 @@ buildPythonPackage rec {
       # Not packaged.
       #tbb
     ];
-
-    all = plot ++ parametric_umap ++ tbb;
   };
 
   nativeCheckInputs = [
@@ -104,8 +102,8 @@ buildPythonPackage rec {
   meta = {
     description = "Uniform Manifold Approximation and Projection";
     homepage = "https://github.com/lmcinnes/umap";
-    changelog = "https://github.com/lmcinnes/umap/releases/tag/release-${src.tag}";
+    changelog = "https://github.com/lmcinnes/umap/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
