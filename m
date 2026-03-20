From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.srsly: 2.5.2 -> 2.5.3
Date: Fri, 20 Mar 2026 19:57:38 +0000
Message-ID: <501733.patch.48043e7489a0@nixpkgs.nixlore.dev>
In-Reply-To: <501733@nixpkgs.nixlore.dev>
References: <501733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501733/commits/48043e7489a0cad9a62695ef124796bbbbc6bae5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/explosion/srsly/releases/tag/v2.5.3
---
 .../python-modules/srsly/default.nix          | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/srsly/default.nix b/pkgs/development/python-modules/srsly/default.nix
index 429ce5dff2f6..72aeeff6e996 100644
--- a/pkgs/development/python-modules/srsly/default.nix
+++ b/pkgs/development/python-modules/srsly/default.nix
@@ -1,26 +1,34 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+
+  # build-system
   cython,
+  setuptools,
+
+  # dependencies
   catalogue,
+
+  # tests
   mock,
   numpy,
   psutil,
   pytest,
   ruamel-yaml,
-  setuptools,
   tornado,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "srsly";
-  version = "2.5.2";
+  version = "2.5.3";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-QJK8hDxxt1lcbJCgMCoZeFjFuf5DBn9irmpFvDuqHBk=";
+  src = fetchFromGitHub {
+    owner = "explosion";
+    repo = "srsly";
+    tag = "release-v${finalAttrs.version}";
+    hash = "sha256-dZuw0+tNIMseznGBQwIS6uICZEozkBWzF7FMQIo0Tbo=";
   };
 
   build-system = [
@@ -42,9 +50,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "srsly" ];
 
   meta = {
-    changelog = "https://github.com/explosion/srsly/releases/tag/v${version}";
     description = "Modern high-performance serialization utilities for Python";
     homepage = "https://github.com/explosion/srsly";
+    changelog = "https://github.com/explosion/srsly/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
   };
-}
+})
