From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] python3Packages.petsctools: 2025.3 -> 2026.0
Date: Wed, 13 May 2026 18:17:09 +0000
Message-ID: <519873.patch.5afd89f35c1b@nixpkgs.nixlore.dev>
In-Reply-To: <519873@nixpkgs.nixlore.dev>
References: <519873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519873/commits/5afd89f35c1bcfb1a940836539e993a243ff559d
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/firedrakeproject/petsctools/compare/2025.3...2026.0

Changelog: https://github.com/firedrakeproject/petsctools/releases/tag/2026.0
---
 pkgs/development/python-modules/petsctools/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/petsctools/default.nix b/pkgs/development/python-modules/petsctools/default.nix
index 425ea8e135f3..aa6fd9d2c689 100644
--- a/pkgs/development/python-modules/petsctools/default.nix
+++ b/pkgs/development/python-modules/petsctools/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "petsctools";
-  version = "2025.3";
+  version = "2026.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firedrakeproject";
     repo = "petsctools";
     tag = finalAttrs.version;
-    hash = "sha256-5SV34KhympX58lWfFaQo5lVOeafcc/Y8HvYtZtY+4Eo=";
+    hash = "sha256-IMDPjhyehOkyifSJ7nOJQbZu21w6Xyyz9fv/WLDpEgQ=";
   };
 
   build-system = [
@@ -43,6 +43,11 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ finalAttrs.passthru.optional-dependencies.petsc4py;
 
+  disabledTests = [
+    # Expects a double slash when PETSC_ARCH is empty.
+    "test_get_petsc_dirs"
+  ];
+
   meta = {
     homepage = "https://github.com/firedrakeproject/petsctools";
     description = "Pythonic extensions for petsc4py and slepc4py";
