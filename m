From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyosmium: fix build
Date: Tue, 10 Mar 2026 08:18:52 +0000
Message-ID: <498479.patch.34734b9c5e26@nixpkgs.nixlore.dev>
In-Reply-To: <498479@nixpkgs.nixlore.dev>
References: <498479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498479/commits/34734b9c5e2615413e2518fe37854d6a474be42f
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyosmium was broken in https://github.com/NixOS/nixpkgs/pull/482364 by commit 2713b96bdb7ee19ecc626b5c0217654b2f85a841.

Version 4.1.0 replaced setuptools with scikit-build-core as the build system.
---
 pkgs/development/python-modules/pyosmium/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyosmium/default.nix b/pkgs/development/python-modules/pyosmium/default.nix
index 76bbe05115ef..8efc166544b0 100644
--- a/pkgs/development/python-modules/pyosmium/default.nix
+++ b/pkgs/development/python-modules/pyosmium/default.nix
@@ -12,7 +12,8 @@
   pybind11,
   pytest-httpserver,
   pytestCheckHook,
-  setuptools,
+  scikit-build-core,
+  ninja,
   shapely,
   werkzeug,
   isPyPy,
@@ -34,7 +35,10 @@ buildPythonPackage rec {
     hash = "sha256-AkldgvZmn1CLa9Ze7RHBhL5wLLJ+mBnNj+yyV98nzZ8=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    scikit-build-core
+    ninja
+  ];
 
   nativeBuildInputs = [ cmake ];
 
