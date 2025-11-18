From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3Packages.capturer: fix tests on Python 3.14
Date: Tue, 18 Nov 2025 01:10:20 +0000
Message-ID: <462746.patch.e1ca4653fa78@nixpkgs.nixlore.dev>
In-Reply-To: <462746@nixpkgs.nixlore.dev>
References: <462746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462746/commits/e1ca4653fa782270df51574649461232c28b201c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/capturer/default.nix         | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/capturer/default.nix b/pkgs/development/python-modules/capturer/default.nix
index b9895dd18f97..ad9cd3e0ecfd 100644
--- a/pkgs/development/python-modules/capturer/default.nix
+++ b/pkgs/development/python-modules/capturer/default.nix
@@ -3,14 +3,16 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   humanfriendly,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "capturer";
   version = "3.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xolox";
@@ -19,7 +21,18 @@ buildPythonPackage rec {
     sha256 = "0fwrxa049gzin5dck7fvwhdp1856jrn0d7mcjcjsd7ndqvhgvjj1";
   };
 
-  propagatedBuildInputs = [ humanfriendly ];
+  patches = [
+    # https://github.com/xolox/python-capturer/pull/16
+    (fetchpatch {
+      name = "python314-compat.patch";
+      url = "https://github.com/xolox/python-capturer/commit/3d0a9a040ecaa78ce2d39ec76ff5084ee7be6653.patch";
+      hash = "sha256-NW+X6wdXMHSLswO7M7/YeIyHu+EDYTLJE/mBkqyhKUM=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [ humanfriendly ];
 
   # hangs on darwin
   doCheck = !stdenv.hostPlatform.isDarwin;
