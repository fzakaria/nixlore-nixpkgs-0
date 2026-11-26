From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dacite: 1.9.2 -> 1.9.3
Date: Thu, 26 Nov 2026 00:36:32 +0000
Message-ID: <593365.patch.4db02531c652@nixpkgs.nixlore.dev>
In-Reply-To: <593365@nixpkgs.nixlore.dev>
References: <593365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593365/commits/4db02531c65295256e6df6c0cc6be357ad3990ee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/konradhalas/dacite/compare/v1.9.2...v1.9.3

Changelog: https://github.com/konradhalas/dacite/blob/v1.9.3/CHANGELOG.md
---
 .../python-modules/dacite/default.nix         | 21 ++++++-------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/dacite/default.nix b/pkgs/development/python-modules/dacite/default.nix
index 1a323d7b709e..e36a18c5775a 100644
--- a/pkgs/development/python-modules/dacite/default.nix
+++ b/pkgs/development/python-modules/dacite/default.nix
@@ -1,33 +1,24 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   buildPythonPackage,
   pytestCheckHook,
   pythonAtLeast,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dacite";
-  version = "1.9.2";
+  version = "1.9.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "konradhalas";
     repo = "dacite";
-    tag = "v${version}";
-    hash = "sha256-mAPqWvBpkTbtzHpwtCSDXMNkoc8/hbRH3OIEeK2yStU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0hemRPKQvCmRts68zsfKZSL/yKK2g+F/6B97iDryles=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-version-in-setup.py.patch";
-      url = "https://github.com/konradhalas/dacite/commit/daad7e4a15569321d3cf118f8083a71a65d7e044.patch";
-      hash = "sha256-5udIgEf2P9SCZVGnPg/rMtFtkPJyLw9RWvVO47BddK8=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace "--benchmark-autosave --benchmark-json=benchmark.json" ""
@@ -48,8 +39,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python helper to create data classes from dictionaries";
     homepage = "https://github.com/konradhalas/dacite";
-    changelog = "https://github.com/konradhalas/dacite/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/konradhalas/dacite/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
