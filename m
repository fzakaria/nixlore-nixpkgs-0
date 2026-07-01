From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deepwave: 0.0.26 -> 0.0.27
Date: Wed, 01 Jul 2026 21:17:25 +0000
Message-ID: <537573.patch.ced5ebca03fa@nixpkgs.nixlore.dev>
In-Reply-To: <537573@nixpkgs.nixlore.dev>
References: <537573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537573/commits/ced5ebca03facb1294f61e9445d74f0a65b0efea
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ar4/deepwave/compare/v0.0.26...v0.0.27
---
 .../python-modules/deepwave/default.nix       | 35 +++++++++++--------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/deepwave/default.nix b/pkgs/development/python-modules/deepwave/default.nix
index 4d0cbb6b4866..f8a212f99688 100644
--- a/pkgs/development/python-modules/deepwave/default.nix
+++ b/pkgs/development/python-modules/deepwave/default.nix
@@ -2,37 +2,44 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  cmake,
+
+  # build-system
+  ninja,
   scikit-build-core,
+
+  # nativeBuildInputs
+  cmake,
+
+  # dependencies
   torch,
+
+  # tests
   pytestCheckHook,
   scipy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "deepwave";
-  version = "0.0.26";
+  version = "0.0.27";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ar4";
     repo = "deepwave";
-    tag = "v${version}";
-    hash = "sha256-gjFbBn7fJiLZUm+97xf6xd7C+OkEoeFe3061tFkJhFk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zOyoycCJjx4HJEnkAD5r7d+qxO5A+d0dCgx2oRjxPuU=";
   };
 
-  # Return to project root to locate `pyproject.toml` for build
-  preBuild = ''
-    cd ..
-  '';
+  build-system = [
+    ninja
+    scikit-build-core
+  ];
 
   nativeBuildInputs = [
     cmake
   ];
-
-  build-system = [
-    scikit-build-core
-  ];
+  dontUseCmakeConfigure = true;
 
   dependencies = [
     torch
@@ -52,4 +59,4 @@ buildPythonPackage rec {
     platforms = lib.intersectLists lib.platforms.x86_64 lib.platforms.linux;
     maintainers = [ ];
   };
-}
+})
