From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mfusepy: 3.1.1 -> 3.2.0
Date: Thu, 26 Nov 2026 07:04:46 +0000
Message-ID: <593465.patch.352d706e831d@nixpkgs.nixlore.dev>
In-Reply-To: <593465@nixpkgs.nixlore.dev>
References: <593465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593465/commits/352d706e831da05aa7b0f3af25db1db60837061a
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mfusepy/default.nix        | 30 +++++++++++++------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/mfusepy/default.nix b/pkgs/development/python-modules/mfusepy/default.nix
index 6459f3129a8b..b8c9f15603b9 100644
--- a/pkgs/development/python-modules/mfusepy/default.nix
+++ b/pkgs/development/python-modules/mfusepy/default.nix
@@ -5,10 +5,12 @@
   fetchFromGitHub,
   setuptools,
   fuse3,
+  pytestCheckHook,
+  pytest-order,
 }:
 
 let
-  version = "3.1.1";
+  version = "3.2.0";
 in
 buildPythonPackage {
   pname = "mfusepy";
@@ -19,23 +21,33 @@ buildPythonPackage {
     owner = "mxmlnkn";
     repo = "mfusepy";
     tag = "v${version}";
-    hash = "sha256-k7CxATpFTIZfQxnz8aYuyeooFY64JZl7Z8jfH2CtehM=";
+    hash = "sha256-/WAGWZ+A/d5YDeuzdnApmWRDadm2aSuoqoM0XFXK9yY=";
   };
 
-  # upstream pins setuptools < 83 because of backward-incompatible license
-  # file specification change; nixpkgs has setuptools 83 which still works
-  # (deprecation warning only, see pyproject.toml for the full context)
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail '"setuptools >= 61, < 83"' '"setuptools >= 61"'
-  ''
   # If fuse library path cannot be found, use fuse library path in nixpkgs
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace mfusepy.py \
       --replace-fail "_libfuse_path = find_library('fuse3')" '_libfuse_path = "${lib.getLib fuse3}/lib/libfuse3.so.4"'
   '';
 
   build-system = [ setuptools ];
 
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    pytestCheckHook
+    pytest-order
+    stdenv.cc
+  ];
+
+  preCheck = ''
+    export FUSE_INCLUDE_DIR="${lib.getDev fuse3}/include/fuse3"
+  '';
+
+  disabledTestPaths = [
+    # These mount real FUSE file systems, which the build sandbox cannot do.
+    "tests/test_examples.py"
+    "tests/test_acl_enforcement.py"
+  ];
+
   # https://github.com/NixOS/nixpkgs/blob/1e1947e8b7962c914b725e8b821e311229e632ae/doc/packages/fuse.section.md?plain=1#L10
   pythonImportsCheck = lib.optionals stdenv.hostPlatform.isLinux [ "mfusepy" ];
 
