From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ctranslate2: cleanup, fix
Date: Wed, 28 Oct 2026 18:02:20 +0000
Message-ID: <580167.patch.3d39554f9a56@nixpkgs.nixlore.dev>
In-Reply-To: <580167@nixpkgs.nixlore.dev>
References: <580167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580167/commits/3d39554f9a564c44514ca58f2f7972f364d56bf9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ctranslate2/default.nix     | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ctranslate2/default.nix b/pkgs/development/python-modules/ctranslate2/default.nix
index 7047265cd1c9..e1f46008c41b 100644
--- a/pkgs/development/python-modules/ctranslate2/default.nix
+++ b/pkgs/development/python-modules/ctranslate2/default.nix
@@ -20,12 +20,12 @@
   wurlitzer,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   inherit (ctranslate2-cpp) pname version src;
   pyproject = true;
 
   # https://github.com/OpenNMT/CTranslate2/tree/master/python
-  sourceRoot = "${src.name}/python";
+  sourceRoot = "${finalAttrs.src.name}/python";
 
   postPatch = ''
     substituteInPlace pyproject.toml \
@@ -42,9 +42,11 @@ buildPythonPackage rec {
     pyyaml
   ];
 
-  env.CTRANSLATE2_ROOT = "${ctranslate2-cpp}";
+  env.CTRANSLATE2_ROOT = ctranslate2-cpp.outPath;
 
-  cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+  ];
 
   pythonImportsCheck = [
     # https://opennmt.net/CTranslate2/python/overview.html
@@ -62,13 +64,13 @@ buildPythonPackage rec {
     wurlitzer
   ];
 
+  # run tests against build result, not sources
   preCheck = ''
-    # run tests against build result, not sources
     rm -rf ctranslate2
   '';
 
   disabledTests =
-    lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) [
+    lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
       # RuntimeError: Failed to initialize cpuinfo!"
       "test_torch_variables"
       "test_float32_float16_and_independent_chunks"
@@ -88,8 +90,8 @@ buildPythonPackage rec {
   meta = {
     description = "Fast inference engine for Transformer models";
     homepage = "https://github.com/OpenNMT/CTranslate2";
-    changelog = "https://github.com/OpenNMT/CTranslate2/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/OpenNMT/CTranslate2/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})
