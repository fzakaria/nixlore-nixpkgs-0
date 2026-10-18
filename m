From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cuda-core: build with cython_3_2
Date: Sun, 18 Oct 2026 11:38:40 +0000
Message-ID: <575576.patch.c7701f012dd1@nixpkgs.nixlore.dev>
In-Reply-To: <575576@nixpkgs.nixlore.dev>
References: <575576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575576/commits/c7701f012dd1b713306723ab501652e8b3ee813e
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream restricts the cython versions to, from 3.2, to under 3.3
so the build fails with the default cython derivation.
---
 pkgs/development/python-modules/cuda-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-core/default.nix b/pkgs/development/python-modules/cuda-core/default.nix
index 4db759088e95..1bdc74eba09f 100644
--- a/pkgs/development/python-modules/cuda-core/default.nix
+++ b/pkgs/development/python-modules/cuda-core/default.nix
@@ -10,7 +10,7 @@
   # build-system
   cuda-bindings,
   cuda-pathfinder,
-  cython,
+  cython_3_2,
   setuptools,
   setuptools-scm,
 
@@ -81,7 +81,7 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   build-system = [
     cuda-bindings
     cuda-pathfinder
-    cython
+    cython_3_2
     setuptools
     setuptools-scm
   ];
