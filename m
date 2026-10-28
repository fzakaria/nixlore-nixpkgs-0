From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.multidict: 6.7.1 -> 7.2.1
Date: Wed, 28 Oct 2026 15:44:28 +0000
Message-ID: <580101.patch.2bfbc45726ca@nixpkgs.nixlore.dev>
In-Reply-To: <580101@nixpkgs.nixlore.dev>
References: <580101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580101/commits/2bfbc45726ca43bec77f46c6810c75fc9839cacd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/multidict/compare/v6.7.1...v7.2.1

Changelog: https://github.com/aio-libs/multidict/blob/v7.2.1/CHANGES.rst
---
 pkgs/development/python-modules/multidict/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multidict/default.nix b/pkgs/development/python-modules/multidict/default.nix
index 19132ab29cd2..f853cdec6479 100644
--- a/pkgs/development/python-modules/multidict/default.nix
+++ b/pkgs/development/python-modules/multidict/default.nix
@@ -13,20 +13,23 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "multidict";
-  version = "6.7.1";
+  version = "7.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "multidict";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HOQRfSxf0+HeXsV4ShwfUDjNVyg2SjNuE157JLRlAL0=";
+    hash = "sha256-qxBtZg04UED64H5QRBb1Hw5O3pY4I/Jy/N7HamgwKzM=";
   };
 
   postPatch = ''
     # `python3 -I -c "import multidict"` fails with ModuleNotFoundError
     substituteInPlace tests/test_circular_imports.py \
       --replace-fail '"-I",' ""
+
+    substituteInPlace tests/test_leaks.py \
+      --replace-fail '"-m", "coverage", "run", ' ""
   '';
 
   build-system = [ setuptools ];
