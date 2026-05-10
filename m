From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygsl: fix build with gcc 15
Date: Sun, 10 May 2026 10:30:06 +0000
Message-ID: <518644.patch.b9d96e3c8ff9@nixpkgs.nixlore.dev>
In-Reply-To: <518644@nixpkgs.nixlore.dev>
References: <518644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518644/commits/b9d96e3c8ff93976d95ba070d6d22a1c8d1c83f2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygsl/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/pygsl/default.nix b/pkgs/development/python-modules/pygsl/default.nix
index 18a34f1ad87c..6db2fe61a5d7 100644
--- a/pkgs/development/python-modules/pygsl/default.nix
+++ b/pkgs/development/python-modules/pygsl/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   pkg-config,
   gsl,
   swig,
@@ -30,6 +31,14 @@ buildPythonPackage rec {
     gsl
   ];
 
+  patches = [
+    # Fix gcc 15 -Wincompatible-pointer-types errors in arraycopy.c.
+    (fetchpatch2 {
+      url = "https://src.fedoraproject.org/rpms/pygsl/raw/c35177ef7f8f5104a2b96a87d909248140ee6009/f/pygsl-incompatible-pointer.patch";
+      hash = "sha256-o7hZScnRqD7rxRn2EOxoys2F1U4GVOS9BmcxjTsh/vc=";
+    })
+  ];
+
   build-system = [
     meson-python
     numpy
