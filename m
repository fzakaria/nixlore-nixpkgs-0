From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.manifold3d: use src from manifold
Date: Tue, 15 Jul 2025 21:58:34 +0000
Message-ID: <425590.patch.acd5e460a55e@nixpkgs.nixlore.dev>
In-Reply-To: <425590@nixpkgs.nixlore.dev>
References: <425590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425590/commits/acd5e460a55e4227f981bff774db704dd1729786
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manifold/package.nix          | 15 ++++++++++----
 .../python-modules/manifold3d/default.nix     | 20 ++++++++-----------
 2 files changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ma/manifold/package.nix b/pkgs/by-name/ma/manifold/package.nix
index e78e86fd42ed..55e596fee69c 100644
--- a/pkgs/by-name/ma/manifold/package.nix
+++ b/pkgs/by-name/ma/manifold/package.nix
@@ -7,6 +7,7 @@
   gtest,
   glm,
   tbb_2021,
+  python3Packages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,6 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tbb = tbb_2021;
+    tests = {
+      python = python3Packages.manifold3d;
+    };
   };
 
   meta = {
@@ -50,10 +54,13 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/elalish/manifold";
     changelog = "https://github.com/elalish/manifold/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      hzeller
-      pca006132
-    ];
+    maintainers =
+      with lib.maintainers;
+      [
+        hzeller
+        pca006132
+      ]
+      ++ python3Packages.manifold3d.meta.maintainers;
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/development/python-modules/manifold3d/default.nix b/pkgs/development/python-modules/manifold3d/default.nix
index 967048702974..e4f95df9e637 100644
--- a/pkgs/development/python-modules/manifold3d/default.nix
+++ b/pkgs/development/python-modules/manifold3d/default.nix
@@ -4,6 +4,7 @@
   python,
   fetchFromGitHub,
   scikit-build-core,
+  manifold,
   cmake,
   ninja,
   nanobind,
@@ -17,16 +18,9 @@
 
 buildPythonPackage rec {
   pname = "manifold3d";
-  version = "3.2.0";
+  inherit (manifold) version src;
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "elalish";
-    repo = "manifold";
-    tag = "v${version}";
-    hash = "sha256-tcEjgOU90tYnlZDedHJvnqWFDDtXGx64G80wnWz4lBI=";
-  };
-
   dontUseCmakeConfigure = true;
 
   build-system = [
@@ -60,10 +54,12 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    description = "Geometry library for topological robustness";
-    homepage = "https://github.com/elalish/manifold";
-    changelog = "https://github.com/elalish/manifold/releases/tag/${src.tag}";
-    license = lib.licenses.asl20;
+    inherit (manifold.meta)
+      homepage
+      changelog
+      description
+      license
+      ;
     maintainers = with lib.maintainers; [
       pbsds
       pca006132
