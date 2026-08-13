From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pettingzoo: 1.26.1 -> 1.27.0
Date: Thu, 13 Aug 2026 20:01:49 +0000
Message-ID: <552402.patch.3ad4dbd3277b@nixpkgs.nixlore.dev>
In-Reply-To: <552402@nixpkgs.nixlore.dev>
References: <552402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552402/commits/3ad4dbd3277ba5af51a8dc122e9133957305fdb0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/PettingZoo/compare/1.26.1...1.27.0

Changelog: https://github.com/Farama-Foundation/PettingZoo/releases/tag/1.27.0
---
 .../python-modules/pettingzoo/default.nix     | 51 +++++++++++--------
 1 file changed, 31 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/pettingzoo/default.nix b/pkgs/development/python-modules/pettingzoo/default.nix
index 9ce13d12861b..1c17638edf90 100644
--- a/pkgs/development/python-modules/pettingzoo/default.nix
+++ b/pkgs/development/python-modules/pettingzoo/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   setuptools,
@@ -10,30 +11,34 @@
   # dependencies
   gymnasium,
   numpy,
+  typing-extensions,
 
   # optional-dependencies
+  # atari:
   pygame-ce,
+  # butterfly:
   pymunk,
+  # classic:
   chess,
   rlcard,
   shimmy,
+  # other:
+  moviepy,
   pillow,
-  pybox2d,
+  # sisl
   scipy,
-  pre-commit,
-  pynput,
-  pytest,
-  pytest-cov-stub,
-  pytest-markdown-docs,
-  pytest-xdist,
+  pybox2d,
+  swig,
 
   # tests
+  pytest-markdown-docs,
+  pytest-xdist,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pettingzoo";
-  version = "1.26.1";
+  version = "1.27.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -41,7 +46,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Farama-Foundation";
     repo = "PettingZoo";
     tag = finalAttrs.version;
-    hash = "sha256-WrfjkDnmir6bZvtMD7MVQKVoGvK+lutlOoNe9SNQ8jU=";
+    hash = "sha256-fiaHuMmoaL6VweDcXZVLaQcvXHG3B0zcOrePlOajQzo=";
   };
 
   build-system = [
@@ -51,6 +56,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     gymnasium
     numpy
+    typing-extensions
   ];
 
   optional-dependencies = {
@@ -67,23 +73,21 @@ buildPythonPackage (finalAttrs: {
       pygame-ce
       rlcard
       shimmy
+      # open-spiel (unpackaged)
     ];
     mpe = [ pygame-ce ];
-    other = [ pillow ];
+    other = [
+      moviepy
+      pillow
+    ];
     sisl = [
-      pybox2d
       pygame-ce
       pymunk
       scipy
-    ];
-    testing = [
-      # autorom
-      pre-commit
-      pynput
-      pytest
-      pytest-cov-stub
-      pytest-markdown-docs
-      pytest-xdist
+      pybox2d
+    ]
+    ++ lib.optionals (pythonAtLeast "3.14") [
+      swig
     ];
   };
 
@@ -91,12 +95,15 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     chess
+    moviepy
+    pybox2d
     pygame-ce
     pymunk
     pytest-markdown-docs
     pytest-xdist
     pytestCheckHook
     rlcard
+    scipy
   ];
 
   disabledTestPaths = [
@@ -109,6 +116,10 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # ImportError: cannot import name 'pytest_plugins' from 'pettingzoo.classic'
     "test_chess"
+
+    # pygame.error: No available video device
+    "test_kaz_obs_updates"
+    "test_rgb_array_render_does_not_init_audio"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Crashes on darwin: `Fatal Python error: Aborted`
