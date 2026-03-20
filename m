From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.argostranslate: skip pythonImportsCheck and tests on aarch64-linux
Date: Fri, 20 Mar 2026 19:57:43 +0000
Message-ID: <501733.patch.b44d86cafb22@nixpkgs.nixlore.dev>
In-Reply-To: <501733@nixpkgs.nixlore.dev>
References: <501733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501733/commits/b44d86cafb226322ce179318c93a5d717e44079b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/argostranslate/default.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/argostranslate/default.nix b/pkgs/development/python-modules/argostranslate/default.nix
index 0edd7661d687..77a29a1f659d 100644
--- a/pkgs/development/python-modules/argostranslate/default.nix
+++ b/pkgs/development/python-modules/argostranslate/default.nix
@@ -1,9 +1,12 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+
   # build-system
   setuptools,
+
   # dependencies
   ctranslate2,
   ctranslate2-cpp,
@@ -12,6 +15,7 @@
   sentencepiece,
   spacy,
   stanza,
+
   # tests
   pytestCheckHook,
   writableTmpDirAsHomeHook,
@@ -24,6 +28,9 @@ let
       withOpenblas = false;
     };
   };
+
+  inherit (stdenv.hostPlatform) isDarwin isLinux isAarch64;
+  isAarch64Linux = isLinux && isAarch64;
 in
 buildPythonPackage (finalAttrs: {
   pname = "argostranslate";
@@ -39,6 +46,9 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "stanza"
+  ];
   dependencies = [
     ctranslate2OneDNN
     minisbd
@@ -53,14 +63,13 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  pythonRelaxDeps = [
-    "stanza"
-  ];
-
-  pythonImportsCheck = [
+  # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
+  # terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
+  pythonImportsCheck = lib.optionals (!isAarch64Linux) [
     "argostranslate"
     "argostranslate.translate"
   ];
+  doCheck = !isAarch64Linux;
 
   meta = {
     description = "Open-source offline translation library written in Python";
