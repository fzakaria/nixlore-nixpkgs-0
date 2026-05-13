From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] python3Packages.firedrake-fiat: 2025.10.1 -> 2026.4.0
Date: Wed, 13 May 2026 18:17:11 +0000
Message-ID: <519873.patch.19432ddf3e47@nixpkgs.nixlore.dev>
In-Reply-To: <519873@nixpkgs.nixlore.dev>
References: <519873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519873/commits/19432ddf3e4716c6dfd328b874b63162b9d63156
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/firedrakeproject/fiat/compare/2025.10.1...2026.4.0

Changelog: https://github.com/firedrakeproject/fiat/releases/tag/2026.4.0
---
 .../python-modules/firedrake-fiat/default.nix   | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/firedrake-fiat/default.nix b/pkgs/development/python-modules/firedrake-fiat/default.nix
index 533819f139a1..f49f8551eb61 100644
--- a/pkgs/development/python-modules/firedrake-fiat/default.nix
+++ b/pkgs/development/python-modules/firedrake-fiat/default.nix
@@ -2,37 +2,36 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchFromBitbucket,
   setuptools,
   numpy,
   scipy,
   sympy,
   recursivenodes,
   symengine,
-  fenics-ufl,
+  firedrake-ufl,
   pytestCheckHook,
   nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "firedrake-fiat";
-  version = "2025.10.1";
+  version = "2026.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firedrakeproject";
     repo = "fiat";
     tag = finalAttrs.version;
-    hash = "sha256-x1/gf/QVez6GxPUafxdhxqyT0MkL6w2Qz6VAxRNufdc=";
+    hash = "sha256-aO4iFDwt9l5+s+96kjxja92OWnJb64OBpYXu6oxk51c=";
   };
 
   postPatch =
     let
-      fiat-reference-data = fetchFromBitbucket {
-        owner = "fenics-project";
+      fiat-reference-data = fetchFromGitHub {
+        owner = "firedrakeproject";
         repo = "fiat-reference-data";
-        rev = "0c8c97f7e4919402129e5ff3b54e3f0b9e902b7c";
-        hash = "sha256-vdCkmCkKvLSYACF6MnZ/WuKuCNAoC3uu1A/9m9KwBK8=";
+        rev = "508bd755e024010f6fc691a36e51a8f4d7de7efe";
+        hash = "sha256-Ylq5u3d54SnCiB3nLRkkQu7IkRVuMcUWPgIjn7SIQ0M=";
       };
     in
     ''
@@ -46,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     scipy
     sympy
     recursivenodes
-    fenics-ufl
+    firedrake-ufl
     symengine
   ];
 
