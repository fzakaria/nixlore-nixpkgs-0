From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mypy: 2.1.0 -> 2.3.1
Date: Sat, 05 Sep 2026 05:13:09 +0000
Message-ID: <560110.patch.ebfc8e5b2c03@nixpkgs.nixlore.dev>
In-Reply-To: <560110@nixpkgs.nixlore.dev>
References: <560110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560110/commits/ebfc8e5b2c03d6da20f80ba61414ada342dbbd4b
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/python/mypy/blob/refs/tags/v2.3.1/CHANGELOG.md

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/development/python-modules/mypy/default.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index a50eb9c32761..29bb56efc2e3 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -6,7 +6,6 @@
   gitUpdater,
   pythonAtLeast,
   isPyPy,
-  fetchpatch,
 
   # build-system
   pathspec,
@@ -37,7 +36,7 @@
 
 buildPythonPackage rec {
   pname = "mypy";
-  version = "2.1.0";
+  version = "2.3.1";
   pyproject = true;
 
   # relies on several CPython internals
@@ -47,18 +46,9 @@ buildPythonPackage rec {
     owner = "python";
     repo = "mypy";
     tag = "v${version}";
-    hash = "sha256-sm/pxQGxH5XuPH7B8i3fpp30KaFU9aSp6BT67UcDPvU=";
+    hash = "sha256-EkZVBWlT8l3oIC9UuDEJua6dxFDIL0o9k/3FJJFqMB4=";
   };
 
-  patches = [
-    # fix build w/ glibc-2.44
-    # If Python.h isn't included first, a const redefinition error now occurs otherwise.
-    (fetchpatch {
-      url = "https://github.com/python/mypy/commit/46acbe85c0e1703ebf2e6d4c699772edcdcf4652.patch";
-      hash = "sha256-KslHiKqinvvXZoxvCnZXOhCm7i8577PbSdNGudCsjZE=";
-    })
-  ];
-
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
   };
@@ -78,6 +68,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    ast-serialize
     librt
     mypy-extensions
     pathspec
