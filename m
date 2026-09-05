From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyopenjtalk-plus: disable failing tests on aarch64-linux
Date: Sat, 05 Sep 2026 23:55:27 +0000
Message-ID: <560360.patch.40114c3e088d@nixpkgs.nixlore.dev>
In-Reply-To: <560360@nixpkgs.nixlore.dev>
References: <560360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560360/commits/40114c3e088de7340bacad029f3c9fde60cba3ae
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pyopenjtalk-plus/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pyopenjtalk-plus/default.nix b/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
index bfb8bbf8b5c6..87dfc0a4307b 100644
--- a/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
+++ b/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   replaceVars,
   buildPythonPackage,
   fetchFromGitHub,
@@ -80,6 +81,11 @@ buildPythonPackage (finalAttrs: {
     export OPEN_JTALK_DICT_DIR=_pyopenjtalk/dictionary
   '';
 
+  disabledTestPaths = lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
+    # onnxruntime.capi.onnxruntime_pybind11_state.NotImplemented
+    "tests/test_tsqyomi_regression.py"
+  ];
+
   pythonImportsCheck = [ "pyopenjtalk" ];
 
   meta = {
