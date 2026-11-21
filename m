From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python3Packages.inkex: pin to pytest 9.1
Date: Sat, 21 Nov 2026 22:08:36 +0000
Message-ID: <591501.patch.60818352c265@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/60818352c26562d601b472e8d4845d99163bcb7c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest.approx throws

> TypeError: relative tolerance for a scalar value must be an int, float or Decimal, got tuple
---
 pkgs/development/python-modules/inkex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inkex/default.nix b/pkgs/development/python-modules/inkex/default.nix
index 8b1a9e5a2f05..04f9c7240cd3 100644
--- a/pkgs/development/python-modules/inkex/default.nix
+++ b/pkgs/development/python-modules/inkex/default.nix
@@ -15,7 +15,7 @@
   scour,
   tinycss2,
   gobject-introspection,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   gtk3,
 }:
 
@@ -67,7 +67,7 @@ buildPythonPackage {
 
   nativeCheckInputs = [
     gobject-introspection
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   checkInputs = [
