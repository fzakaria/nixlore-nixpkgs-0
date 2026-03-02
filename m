From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.scikit-bio: 0.7.1.post1 -> 0.7.2
Date: Mon, 02 Mar 2026 00:04:11 +0000
Message-ID: <495656.patch.f07ec8dadc61@nixpkgs.nixlore.dev>
In-Reply-To: <495656@nixpkgs.nixlore.dev>
References: <495656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495656/commits/f07ec8dadc6171b7df8b6c4b3e3b76e97a6601d2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-bio/scikit-bio/compare/0.7.1.post1...0.7.2

Changelog: https://github.com/scikit-bio/scikit-bio/blob/refs/tags/0.7.2/CHANGELOG.md
---
 .../python-modules/scikit-bio/default.nix         | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-bio/default.nix b/pkgs/development/python-modules/scikit-bio/default.nix
index d687f32d0a89..1190d875005a 100644
--- a/pkgs/development/python-modules/scikit-bio/default.nix
+++ b/pkgs/development/python-modules/scikit-bio/default.nix
@@ -5,9 +5,9 @@
   fetchFromGitHub,
 
   # build-system
-  setuptools,
   cython,
-  oldest-supported-numpy,
+  numpy,
+  setuptools,
 
   # dependencies
   array-api-compat,
@@ -15,7 +15,6 @@
   decorator,
   h5py,
   natsort,
-  numpy,
   pandas,
   patsy,
   requests,
@@ -29,20 +28,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scikit-bio";
-  version = "0.7.1.post1";
+  version = "0.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-bio";
     repo = "scikit-bio";
     tag = finalAttrs.version;
-    hash = "sha256-fnZpLhn2F/KoP3q7WmdaDXeC9i7hduGRkUWlCwwME3Q=";
+    hash = "sha256-zBOUZukqLhTxKG9BluWB+2zTCx5ALhM1s+YP2itqg9A=";
   };
 
   build-system = [
-    setuptools
     cython
-    oldest-supported-numpy
+    numpy
+    setuptools
   ];
 
   dependencies = [
@@ -76,7 +75,7 @@ buildPythonPackage (finalAttrs: {
     description = "Data structures, algorithms and educational resources for bioinformatics";
     homepage = "http://scikit-bio.org/";
     downloadPage = "https://github.com/scikit-bio/scikit-bio";
-    changelog = "https://github.com/scikit-bio/scikit-bio/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/scikit-bio/scikit-bio/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ tomasajt ];
   };
