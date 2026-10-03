From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.amazon-ion: 0.14.6 -> 0.15.0
Date: Sat, 03 Oct 2026 09:17:33 +0000
Message-ID: <569724.patch.456e18aca0ea@nixpkgs.nixlore.dev>
In-Reply-To: <569724@nixpkgs.nixlore.dev>
References: <569724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569724/commits/456e18aca0ea242ca7bdb495c6e555e5c625ff8b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/amazon-ion/ion-python/compare/v0.14.6...v0.15.0

Changelog: https://github.com/amazon-ion/ion-python/releases/tag/v0.15.0
---
 .../python-modules/amazon-ion/default.nix     | 41 ++++++++++++-------
 1 file changed, 26 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
index 280eb859455f..4912e0fdc097 100644
--- a/pkgs/development/python-modules/amazon-ion/default.nix
+++ b/pkgs/development/python-modules/amazon-ion/default.nix
@@ -1,19 +1,26 @@
 {
   lib,
   buildPythonPackage,
-  cbor2,
-  docopt,
   fetchFromGitHub,
-  jsonconversion,
+
+  # build-system
   py-build-cmake,
+
+  # dependencies
+  jsonconversion,
+
+  # tests
+  cbor2,
+  docopt,
   pytestCheckHook,
   tabulate,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "amazon-ion";
-  version = "0.14.6";
+  version = "0.15.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "amazon-ion";
@@ -22,25 +29,29 @@ buildPythonPackage (finalAttrs: {
     # Test vectors require git submodule
     fetchSubmodules = true;
     leaveDotGit = true; # During ion-c submodule build git history/hash used to infer version
-    postFetch = ''
+    postFetch =
       # Generated file should match output of command in src/ion-c/cmake/VersionHeader.cmake
       # Run Git before creating any files to avoid triggering false dirty suffix.
-      (cd "$out/src/ion-c" && v="$(git describe --long --tags --dirty --match "v*")" && echo -n "$v" > .nixpkgs-patching-IONC_FULL_VERSION.txt)
-
+      ''
+        (cd "$out/src/ion-c" && v="$(git describe --long --tags --dirty --match "v*")" && echo -n "$v" > .nixpkgs-patching-IONC_FULL_VERSION.txt)
+      ''
       # Based on https://github.com/NixOS/nixpkgs/blob/183125f9/pkgs/build-support/fetchgit/nix-prefetch-git#L358
-      find "$out" -name .git -exec rm -rf '{}' '+'
-    '';
-    hash = "sha256-W4QhRhQEHUlRAS8kYe/GxHawyj5tj6v3BHb9mEdMYL8=";
+      + ''
+        find "$out" -name .git -exec rm -rf '{}' '+'
+      '';
+    hash = "sha256-oAGFD3yKpym+qTehKDlXZAniCoxwIjPvl4QJby7vA6w=";
   };
 
-  postPatch = ''
+  postPatch =
     # Ion-C infers version based on Git. But there are issues with making .git folders deterministic.
     # See https://github.com/NixOS/nixpkgs/issues/8567
     # Hence, we'll inject version ourselves
-    substituteInPlace src/ion-c/CMakeLists.txt \
-      --replace-fail 'set(IONC_FULL_VERSION "v''${CMAKE_PROJECT_VERSION}-0-g000000")' \
-                     "set(IONC_FULL_VERSION \"$(cat src/ion-c/.nixpkgs-patching-IONC_FULL_VERSION.txt)\")"
-  '';
+    ''
+      substituteInPlace src/ion-c/CMakeLists.txt \
+        --replace-fail \
+          'set(IONC_FULL_VERSION "v''${CMAKE_PROJECT_VERSION}-0-g000000")' \
+          "set(IONC_FULL_VERSION \"$(cat src/ion-c/.nixpkgs-patching-IONC_FULL_VERSION.txt)\")"
+    '';
 
   build-system = [
     py-build-cmake
