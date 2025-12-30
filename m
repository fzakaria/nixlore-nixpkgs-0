From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytensor: fix test_tri_nonconcrete failure with JAX 0.8.2
Date: Tue, 30 Dec 2025 03:20:09 +0000
Message-ID: <475211.patch.c04cd150ac9c@nixpkgs.nixlore.dev>
In-Reply-To: <475211@nixpkgs.nixlore.dev>
References: <475211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475211/commits/c04cd150ac9c28af9be38a3776e47fbb66b07132
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test `test_tri_nonconcrete` was failing because JAX 0.8.2 raises `TypeError` (ConcretizationTypeError) immediately instead of an `AttributeError` as expected by the test for older JAX versions.

This patch allows both exceptions, making the test robust to JAX versions.

Upstream PR: https://github.com/pymc-devs/pytensor/pull/1805
---
 pkgs/development/python-modules/pytensor/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 8c10e0ec811f..899a634c49e4 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -52,6 +53,15 @@ buildPythonPackage rec {
     versioneer
   ];
 
+  patches = [
+    # https://github.com/pymc-devs/pytensor/pull/1805
+    (fetchpatch {
+      name = "fix-test-tri-nonconcrete-jax-compatibility.patch";
+      url = "https://github.com/pymc-devs/pytensor/commit/86310f074267e24d1b3b99ecf3d9cc0b593b170d.patch";
+      hash = "sha256-KRywJLixmdDJ1GGYsd5Twjiwgce0ZFxUidhTgM6Obmg=";
+    })
+  ];
+
   dependencies = [
     cons
     etuples
@@ -80,6 +90,7 @@ buildPythonPackage rec {
 
   # Ensure that the installed package is used instead of the source files from the current workdir
   preCheck = ''
+    mkdir -p $HOME/.pytensor
     rm -rf pytensor
   '';
 
@@ -160,7 +171,6 @@ buildPythonPackage rec {
     # Don't run the most compute-intense tests
     "tests/scan/"
     "tests/tensor/"
-    "tests/sparse/sandbox/"
   ];
 
   passthru.updateScript = nix-update-script {
