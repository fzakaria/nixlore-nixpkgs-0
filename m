From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mujoco: 3.13.0 -> 3.14.0
Date: Wed, 23 Sep 2026 08:49:16 +0000
Message-ID: <566120.patch.4d6a036fea1d@nixpkgs.nixlore.dev>
In-Reply-To: <566120@nixpkgs.nixlore.dev>
References: <566120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566120/commits/4d6a036fea1d0c5e1a66598afd82744eb57a7dc9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/mujoco/compare/3.13.0...3.14.0

Changelog: https://mujoco.readthedocs.io/en/3.14.0/changelog.html
---
 pkgs/by-name/mu/mujoco/package.nix                      | 4 ++--
 pkgs/development/python-modules/mujoco-warp/default.nix | 6 +++---
 pkgs/development/python-modules/mujoco/default.nix      | 4 +++-
 3 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mu/mujoco/package.nix b/pkgs/by-name/mu/mujoco/package.nix
index 0803c53ae996..34759ebf0f24 100644
--- a/pkgs/by-name/mu/mujoco/package.nix
+++ b/pkgs/by-name/mu/mujoco/package.nix
@@ -90,7 +90,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mujoco";
-  version = "3.13.0";
+  version = "3.14.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google-deepmind";
     repo = "mujoco";
     tag = finalAttrs.version;
-    hash = "sha256-uf1AGy9OBdZUNOKHzBnQOibIR7yPRDOKwnivIqakkOI=";
+    hash = "sha256-9h2glQJHeXjLgAwFx2g78O9p3euovKLRtlkD++6Qn+A=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/mujoco-warp/default.nix b/pkgs/development/python-modules/mujoco-warp/default.nix
index aab4d0b83f65..a3364670c7ca 100644
--- a/pkgs/development/python-modules/mujoco-warp/default.nix
+++ b/pkgs/development/python-modules/mujoco-warp/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  mujoco,
   fetchFromGitHub,
 
   # build-system
@@ -9,7 +10,6 @@
   # dependencies
   absl-py,
   etils,
-  mujoco,
   numpy,
   warp-lang,
 
@@ -23,7 +23,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mujoco-warp";
-  version = "3.13.0";
+  inherit (mujoco) version;
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "google-deepmind";
     repo = "mujoco_warp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R+YizRSaPOt4eSy6W0dRsFn+ovn+Ks05wVyd5e9lgYc=";
+    hash = "sha256-2e/Wa3MtJajzp24XyEIOQx5l1/1SMPnecINn9geLrDo=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
index c3f535cbbdc8..e70c09ce9b43 100644
--- a/pkgs/development/python-modules/mujoco/default.nix
+++ b/pkgs/development/python-modules/mujoco/default.nix
@@ -21,6 +21,7 @@
   numpy,
   pyopengl,
   typing-extensions,
+  websockets,
 
   perl,
   python,
@@ -39,7 +40,7 @@ buildPythonPackage (finalAttrs: {
   # in the project's CI.
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-U5F11dsl0Z7BRRcPomR4SmJsXssif3jRh341oKeVX2k=";
+    hash = "sha256-91oHMfb9gpOHobqcmniR7+xCkABRemw/mvmPQXNdO28=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -60,6 +61,7 @@ buildPythonPackage (finalAttrs: {
     numpy
     pyopengl
     typing-extensions
+    websockets
   ];
 
   pythonImportsCheck = [ "mujoco" ];
