From: "George Sandeep" <illustrio7077@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] symengine: fix llvm zlib target linkage
Date: Fri, 06 Nov 2026 12:20:06 +0000
Message-ID: <583992.patch.db1453279e41@nixpkgs.nixlore.dev>
In-Reply-To: <583992@nixpkgs.nixlore.dev>
References: <583992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583992/commits/db1453279e41e3e773b212d33a22f95b105914a2
X-GitHub-Login: caveman210
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: sophur <48314599+sophuric@users.noreply.github.com>

symengine: updated hashes

Updated symengine to support the latest hashes instead of the older
ones.
---
 pkgs/by-name/sy/symengine/package.nix           | 17 ++---------------
 .../python-modules/symengine/default.nix        |  5 +++++
 2 files changed, 7 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/sy/symengine/package.nix b/pkgs/by-name/sy/symengine/package.nix
index 1e848b5b51ff..a530a1ec9b74 100644
--- a/pkgs/by-name/sy/symengine/package.nix
+++ b/pkgs/by-name/sy/symengine/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
   gmp,
   flint,
@@ -14,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "symengine";
-  version = "0.14.0";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "symengine";
     repo = "symengine";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-WriVcYt3fkObR2U4J6a4KGGc2HgyyFyFpdrwxBD+AHA=";
+    hash = "sha256-+CTOqD2RITDk1Q3g/00kqcjmoGyCiL4ue7wAtf8Ud2w=";
   };
 
   outputs = [
@@ -28,18 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  # upgrade supported cmake version in SymEngineConfig.cmake
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/symengine/symengine/commit/c149b874b8ff947e51e8e58670a0d37daf588f86.patch?full_index=1";
-      hash = "sha256-LqkJRPdsbE8OE8G6AkpWX9B+GqnOQjUNPHpKKIcCL3Q=";
-    })
-    (fetchpatch2 {
-      url = "https://github.com/symengine/symengine/commit/186f72e208220efd12362c336a49378076f63f30.patch?full_index=1";
-      hash = "sha256-CuQra9K3MTxm8M0bt3LooJz9HgW0/Jy6ydRBCvEgkO4=";
-    })
-  ];
-
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
diff --git a/pkgs/development/python-modules/symengine/default.nix b/pkgs/development/python-modules/symengine/default.nix
index 0033cc62d303..7980867abc0b 100644
--- a/pkgs/development/python-modules/symengine/default.nix
+++ b/pkgs/development/python-modules/symengine/default.nix
@@ -8,6 +8,7 @@
   symengine,
   pytest,
   sympy,
+  zlib,
   python,
 }:
 
@@ -43,6 +44,10 @@ buildPythonPackage rec {
     symengine
   ];
 
+  propagatedBuildInputs = [
+    zlib
+  ];
+
   nativeCheckInputs = [
     pytest
     sympy
