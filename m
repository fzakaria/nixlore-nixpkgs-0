From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gymnasium: 1.3.0 -> 1.4.0
Date: Mon, 05 Oct 2026 11:21:46 +0000
Message-ID: <570474.patch.53299310cc1e@nixpkgs.nixlore.dev>
In-Reply-To: <570474@nixpkgs.nixlore.dev>
References: <570474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570474/commits/53299310cc1e20175ccb41c2545edeb516165620
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/gymnasium/compare/v1.3.0...v1.4.0

Changelog: https://github.com/Farama-Foundation/Gymnasium/releases/tag/v1.4.0
---
 .../python-modules/gymnasium/default.nix      | 78 ++++++++++++-------
 1 file changed, 50 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/python-modules/gymnasium/default.nix b/pkgs/development/python-modules/gymnasium/default.nix
index d163732a96f2..adee12c61634 100644
--- a/pkgs/development/python-modules/gymnasium/default.nix
+++ b/pkgs/development/python-modules/gymnasium/default.nix
@@ -14,37 +14,39 @@
   typing-extensions,
 
   # optional-dependencies
-  # atari
   ale-py,
-
-  # tests
   array-api-compat,
-  dill,
   flax,
+  imageio,
   jax,
   jaxlib,
   matplotlib,
-  mujoco,
   moviepy,
+  mujoco,
   opencv4,
+  packaging,
   pybox2d,
-  pygame,
+  pygame-ce,
+  seaborn,
+  torch,
+
+  # tests
+  dill,
   pytestCheckHook,
   scipy,
-  torch,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "gymnasium";
-  version = "1.3.0";
-
+  version = "1.4.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Farama-Foundation";
     repo = "gymnasium";
-    tag = "v${version}";
-    hash = "sha256-asQ/RqnmGRoVdwBkp4RIkqzGtQ7PnISt8/mRcXrNbBc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RrAGkHogVizEnkbKG2rVXRIBJEOPd9U2n/XG2qZ5HR4=";
   };
 
   build-system = [ setuptools ];
@@ -57,29 +59,49 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = {
-    atari = [
-      ale-py
+    atari = [ ale-py ];
+    box2d = [
+      pybox2d
+      pygame-ce
+    ];
+    classic-control = [ pygame-ce ];
+    mujoco = [
+      imageio
+      mujoco
+      packaging
+    ];
+    toy-text = [ pygame-ce ];
+    jax = [
+      array-api-compat
+      flax
+      jax
+      jaxlib
+    ];
+    torch = [
+      array-api-compat
+      torch
+    ];
+    array-api = [
+      array-api-compat
+      packaging
+    ];
+    other = [
+      matplotlib
+      moviepy
+      opencv4
+      seaborn
     ];
   };
 
   pythonImportsCheck = [ "gymnasium" ];
 
   nativeCheckInputs = [
-    array-api-compat
     dill
-    flax
-    jax
-    jaxlib
-    matplotlib
-    moviepy
-    mujoco
-    opencv4
-    pybox2d
-    pygame
     pytestCheckHook
     scipy
-    torch
-  ];
+  ]
+  # ale-py depends on gymnasium (infinite recursion)
+  ++ lib.concatAttrValues (removeAttrs finalAttrs.passthru.optional-dependencies [ "atari" ]);
 
   # if `doCheck = true` on Darwin, `jaxlib` is evaluated, which is both
   # marked as broken and throws an error during evaluation if the package is evaluated anyway.
@@ -114,8 +136,8 @@ buildPythonPackage rec {
   meta = {
     description = "Standard API for reinforcement learning and a diverse set of reference environments (formerly Gym)";
     homepage = "https://github.com/Farama-Foundation/Gymnasium";
-    changelog = "https://github.com/Farama-Foundation/Gymnasium/releases/tag/v${version}";
+    changelog = "https://github.com/Farama-Foundation/Gymnasium/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
