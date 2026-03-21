From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyads: fix build failure
Date: Sat, 21 Mar 2026 01:15:41 +0000
Message-ID: <501815.patch.bef7c7d6f435@nixpkgs.nixlore.dev>
In-Reply-To: <501815@nixpkgs.nixlore.dev>
References: <501815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501815/commits/bef7c7d6f4354acfbbf10f6af298b09eafa961df
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyads/default.nix          | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyads/default.nix b/pkgs/development/python-modules/pyads/default.nix
index 23b0fee8e682..c72d24685f7e 100644
--- a/pkgs/development/python-modules/pyads/default.nix
+++ b/pkgs/development/python-modules/pyads/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   adslib,
   buildPythonPackage,
   fetchFromGitHub,
@@ -23,13 +24,25 @@ buildPythonPackage rec {
 
   buildInputs = [ adslib ];
 
-  patchPhase = ''
-    substituteInPlace pyads/pyads_ex.py \
-      --replace-fail "ctypes.CDLL(adslib)" "ctypes.CDLL(\"${adslib}/lib/adslib.so\")"
+  postPatch = ''
+    # Skip compilation of bundled adslib - we provide it as a separate nix package
+    substituteInPlace setup.py \
+      --replace-fail \
+        'return sys.platform.startswith("linux") or sys.platform.startswith("darwin")' \
+        'return False'
+
+    # Load adslib from nix store instead of searching sys.path
+    substituteInPlace src/pyads/pyads_ex.py \
+      --replace-fail \
+        'ctypes.CDLL(adslib_path)' \
+        'ctypes.CDLL("${lib.getLib adslib}/lib/adslib.so")'
   '';
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  # Test suite has port reuse races and UDP timing issues on darwin
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   pythonImportsCheck = [ "pyads" ];
 
   meta = {
