From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kikit: pin solidpython to setuptools_80, patch for numpy2 changes
Date: Mon, 13 Jul 2026 04:40:36 +0000
Message-ID: <541311.patch.784efc9aef77@nixpkgs.nixlore.dev>
In-Reply-To: <541311@nixpkgs.nixlore.dev>
References: <541311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541311/commits/784efc9aef7731ef0bea2ee4f6694e249b2de12b
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kikit/default.nix             | 9 +++++++++
 pkgs/by-name/ki/kikit/solidpython/default.nix | 5 +++--
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
index 9e9e61ca60d3..62d0935c8336 100644
--- a/pkgs/by-name/ki/kikit/default.nix
+++ b/pkgs/by-name/ki/kikit/default.nix
@@ -4,6 +4,7 @@
   lib,
   bats,
   fetchFromGitHub,
+  fetchpatch,
   python,
   buildPythonApplication,
   callPackage,
@@ -47,6 +48,14 @@ buildPythonApplication (finalAttrs: {
     '';
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-stencil-arc-numpy2.patch";
+      url = "https://github.com/yaqwsx/KiKit/commit/036ca08fc380dd2c5b8b3ba2adc4215f4114e975.patch?full_index=1";
+      hash = "sha256-AmvH822nAubqVhl1PEKvE0Ij/K0NrBsSvnMUJXgxmfI=";
+    })
+  ];
+
   build-system = [
     setuptools
   ];
diff --git a/pkgs/by-name/ki/kikit/solidpython/default.nix b/pkgs/by-name/ki/kikit/solidpython/default.nix
index 7003d6a590ce..7f02e5c00228 100644
--- a/pkgs/by-name/ki/kikit/solidpython/default.nix
+++ b/pkgs/by-name/ki/kikit/solidpython/default.nix
@@ -7,7 +7,7 @@
   poetry-core,
   prettytable,
   ply,
-  setuptools,
+  setuptools_80,
   euclid3,
 }:
 buildPythonPackage (finalAttrs: {
@@ -28,7 +28,8 @@ buildPythonPackage (finalAttrs: {
 
   propagatedBuildInputs = [
     ply
-    setuptools
+    # Pinned to v80 due to pkg_resources removal, see https://github.com/SolidCode/SolidPython/issues/216
+    setuptools_80
     euclid3
 
     prettytable
