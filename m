From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gluonts: fetch patch to fix failing test
Date: Fri, 28 Nov 2025 19:58:48 +0000
Message-ID: <466039.patch.e2268b7f8cc6@nixpkgs.nixlore.dev>
In-Reply-To: <466039@nixpkgs.nixlore.dev>
References: <466039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466039/commits/e2268b7f8cc67a478793502b0dc62feb1aa897f3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/awslabs/gluonts/pull/3269
---
 .../python-modules/gluonts/default.nix          | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gluonts/default.nix b/pkgs/development/python-modules/gluonts/default.nix
index 8ec0ec353c85..0335550d148b 100644
--- a/pkgs/development/python-modules/gluonts/default.nix
+++ b/pkgs/development/python-modules/gluonts/default.nix
@@ -3,6 +3,9 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
+
+  # build-system
   setuptools,
 
   # dependencies
@@ -23,6 +26,7 @@
   matplotlib,
   pyarrow,
   statsmodels,
+  writableTmpDirAsHomeHook,
   which,
 }:
 
@@ -38,6 +42,16 @@ buildPythonPackage rec {
     hash = "sha256-h0+RYgGMz0gPchiKGIu0/NGcWBky5AWNTJKzoupn/iQ=";
   };
 
+  patches = [
+    # Fixes _pickle.UnpicklingError: Weights only load failed.
+    # https://github.com/awslabs/gluonts/pull/3269
+    (fetchpatch {
+      name = "fix-torch-load_from_checkpoint";
+      url = "https://github.com/awslabs/gluonts/pull/3269/commits/6420e75cfbeabcd94e2ff09dfed3b2eeb4881710.patch";
+      hash = "sha256-UeLjgKra+Y3uPoTBle+YCxD0a1ahu6d5anrMHn4HH2I=";
+    })
+  ];
+
   build-system = [
     setuptools
   ];
@@ -83,12 +97,11 @@ buildPythonPackage rec {
     matplotlib
     pyarrow
     statsmodels
+    writableTmpDirAsHomeHook
     which
   ]
   ++ optional-dependencies.torch;
 
-  preCheck = ''export HOME=$(mktemp -d)'';
-
   disabledTestPaths = [
     # requires `cpflows`, not in Nixpkgs
     "test/torch/model"
