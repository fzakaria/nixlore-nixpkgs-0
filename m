From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikit-build: fix tests with recent cmake
Date: Mon, 07 Sep 2026 18:24:44 +0000
Message-ID: <560979.patch.d9077781acbb@nixpkgs.nixlore.dev>
In-Reply-To: <560979@nixpkgs.nixlore.dev>
References: <560979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560979/commits/d9077781acbbbf25bd51e1a8109cecb2f22854e2
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent CMake versions normalize some paths, leading to failures in tests
which assumed unnormalized paths. We fetch the patch which fixed this
upstream by normalizing the output before matching on it.
---
 .../python-modules/scikit-build/default.nix         | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scikit-build/default.nix b/pkgs/development/python-modules/scikit-build/default.nix
index 79285c935de3..7870ba1a7951 100644
--- a/pkgs/development/python-modules/scikit-build/default.nix
+++ b/pkgs/development/python-modules/scikit-build/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch2,
+  fetchpatch,
   hatch-fancy-pypi-readme,
   hatch-vcs,
   hatchling,
@@ -31,6 +31,17 @@ buildPythonPackage rec {
     hash = "sha256-uajQf8otXRDZMiC8V6aFFh1yrx/HYoXVXFZN2qhi5YQ=";
   };
 
+  patches = [
+    # Recent CMake versions normalize paths, changing some /./foo.txt to
+    # /foo.txt in some tests.
+    # https://github.com/scikit-build/scikit-build/pull/1205
+    (fetchpatch {
+      name = "test-cmake4-install-path-normalization.patch";
+      url = "https://github.com/scikit-build/scikit-build/commit/c73be45c664349554fcbc5ab3919b74b33c3bc1e.patch";
+      hash = "sha256-ekuOVj6dfPYkNRCFnvLJqW1WL7KnbCVBBmq0+zlH7YY=";
+    })
+  ];
+
   # This line in the filterwarnings section of the pytest configuration leads to this error:
   #  E   UserWarning: Distutils was imported before Setuptools, but importing Setuptools also replaces the `distutils` module in `sys.modules`. This may lead to undesirable behaviors or errors. To avoid these issues, avoid using distutils directly, ensure that setuptools is installed in the traditional way (e.g. not an editable install), and/or make sure that setuptools is always imported before distutils.
   postPatch = ''
