From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cleanlab: 2.7.1 -> 2.8.0
Date: Thu, 08 Jan 2026 14:49:12 +0000
Message-ID: <478091.patch.4656f1409552@nixpkgs.nixlore.dev>
In-Reply-To: <478091@nixpkgs.nixlore.dev>
References: <478091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478091/commits/4656f1409552c7a8406e72a3f58159637b7c5ce2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cleanlab/cleanlab/compare/v2.7.1...v2.8.0

Changelog: https://github.com/cleanlab/cleanlab/releases/tag/v2.8.0
---
 .../python-modules/cleanlab/default.nix       | 27 +++++++------------
 1 file changed, 10 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/cleanlab/default.nix b/pkgs/development/python-modules/cleanlab/default.nix
index fc66e6ffbbfa..b1c392e3e037 100644
--- a/pkgs/development/python-modules/cleanlab/default.nix
+++ b/pkgs/development/python-modules/cleanlab/default.nix
@@ -5,6 +5,7 @@
 
   # build-system
   setuptools,
+  setuptools-scm,
 
   # dependencies
   numpy,
@@ -30,22 +31,21 @@
   pythonAtLeast,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cleanlab";
-  version = "2.7.1";
+  version = "2.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cleanlab";
     repo = "cleanlab";
-    tag = "v${version}";
-    hash = "sha256-KzVqBOLTxxkgvoGPYMeYb7zMuG8VwQwX6SYR/FUhfBw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sgDQJy0iNxs3bIVuqV7LVEFC0jjlWvnqFzKr7ZDGmPo=";
   };
 
-  build-system = [ setuptools ];
-
-  pythonRelaxDeps = [
-    "numpy"
+  build-system = [
+    setuptools
+    setuptools-scm
   ];
 
   dependencies = [
@@ -56,13 +56,6 @@ buildPythonPackage rec {
     pandas
   ];
 
-  # This is ONLY turned off when we have testing enabled.
-  # The reason we do this is because of duplicate packages in the enclosure
-  # when using the packages in nativeCheckInputs.
-  # Affected packages: grpcio protobuf tensorboard tensorboard-plugin-profile
-  catchConflicts = (!doCheck);
-  doCheck = true;
-
   nativeCheckInputs = [
     cleanvision
     datasets
@@ -111,7 +104,7 @@ buildPythonPackage rec {
   meta = {
     description = "Standard data-centric AI package for data quality and machine learning with messy, real-world data and labels";
     homepage = "https://github.com/cleanlab/cleanlab";
-    changelog = "https://github.com/cleanlab/cleanlab/releases/tag/v${version}";
+    changelog = "https://github.com/cleanlab/cleanlab/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ happysalada ];
     # cleanlab is incompatible with datasets>=4.0.0
@@ -119,4 +112,4 @@ buildPythonPackage rec {
     # https://github.com/cleanlab/cleanlab/issues/1244
     broken = lib.versionAtLeast datasets.version "4.0.0";
   };
-}
+})
