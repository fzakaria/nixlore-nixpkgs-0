From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cuda-bindings: build with cython_3_2
Date: Sun, 18 Oct 2026 11:38:39 +0000
Message-ID: <575576.patch.f2536c91f94d@nixpkgs.nixlore.dev>
In-Reply-To: <575576@nixpkgs.nixlore.dev>
References: <575576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575576/commits/f2536c91f94db44eafa2b9149d221f61097bdab6
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream restricts the cython versions to, from 2.3.5, to under 3.3
so the build fails with the default cython derivation.
---
 pkgs/development/python-modules/cuda-bindings/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-bindings/default.nix b/pkgs/development/python-modules/cuda-bindings/default.nix
index 24eafaad0a28..7d8a0a7bc0ad 100644
--- a/pkgs/development/python-modules/cuda-bindings/default.nix
+++ b/pkgs/development/python-modules/cuda-bindings/default.nix
@@ -7,7 +7,7 @@
   addDriverRunpath,
 
   # build-system
-  cython,
+  cython_3_2,
   setuptools,
   setuptools-scm,
   cuda-pathfinder,
@@ -126,7 +126,7 @@ buildPythonPackage (finalAttrs: {
   '';
 
   build-system = [
-    cython
+    cython_3_2
     setuptools
     setuptools-scm
   ]
