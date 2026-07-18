From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchao: fix build with Python 3.14
Date: Sat, 18 Jul 2026 13:37:38 +0000
Message-ID: <543234.patch.09f4c87b79f7@nixpkgs.nixlore.dev>
In-Reply-To: <543234@nixpkgs.nixlore.dev>
References: <543234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543234/commits/09f4c87b79f75b337e50059e50f75cfc44cf067a
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.14 no longer allows torchao to set `__module__` on its typing
aliases, so importing the PT2E quantization module fails. Backport the
upstream fix and re-enable the package.

https://github.com/pytorch/ao/pull/4427
---
 .../python-modules/torchao/default.nix            | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/torchao/default.nix b/pkgs/development/python-modules/torchao/default.nix
index d401264b71c2..5053fbe370a7 100644
--- a/pkgs/development/python-modules/torchao/default.nix
+++ b/pkgs/development/python-modules/torchao/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
+  fetchpatch,
   replaceVars,
 
   # build-system
@@ -53,11 +53,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-Mry6jsZKkoC8dq3fYNsRyGbL4+S8ZYuHpkETNDy5qsg=";
   };
 
-  # AttributeError: 'typing.Union' object has no attribute '__module__' and no __dict__ for setting
-  # new attributes. Did you mean: '__reduce__'?
-  disabled = pythonAtLeast "3.14";
-
-  patches = lib.optionals isAarch64Darwin [
+  patches = [
+    # Fix Python 3.14 compatibility
+    (fetchpatch {
+      url = "https://github.com/pytorch/ao/commit/5e92da482ba8f2e3aa64d74fbfa7131c259b693d.patch";
+      hash = "sha256-OZKPy92Fy+09SDx4wSnGBH/4QbbRsYJOu8d/oX2NkkA=";
+    })
+  ]
+  ++ lib.optionals isAarch64Darwin [
     ./use-system-cpuinfo.patch
     (replaceVars ./use-llvm-openmp.patch {
       inherit (llvmPackages) openmp;
