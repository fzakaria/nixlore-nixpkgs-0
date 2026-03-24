From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libretranslate: skip pythonImportsCheck on aarch64
Date: Tue, 24 Mar 2026 17:58:58 +0000
Message-ID: <503110.patch.4891d4e7f41c@nixpkgs.nixlore.dev>
In-Reply-To: <503110@nixpkgs.nixlore.dev>
References: <503110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503110/commits/4891d4e7f41c16aef42f0a384989804f0f6f0e15
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libretranslate/default.nix         | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/libretranslate/default.nix b/pkgs/development/python-modules/libretranslate/default.nix
index 1b3cc31e3cf4..7a5561effa66 100644
--- a/pkgs/development/python-modules/libretranslate/default.nix
+++ b/pkgs/development/python-modules/libretranslate/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   pkgs,
   buildPythonPackage,
   fetchFromGitHub,
@@ -32,6 +33,10 @@
   lndir,
 }:
 
+let
+  inherit (stdenv.hostPlatform) isLinux isAarch64;
+  isAarch64Linux = isLinux && isAarch64;
+in
 buildPythonPackage (finalAttrs: {
   pname = "libretranslate";
   version = "1.9.5";
@@ -90,7 +95,11 @@ buildPythonPackage (finalAttrs: {
 
   # needed to import the argostranslate module
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
-  pythonImportsCheck = [ "libretranslate" ];
+
+  # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
+  # terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
+  pythonImportsCheck = lib.optional (!isAarch64Linux) "libretranslate";
+  doCheck = !isAarch64Linux;
 
   passthru = {
     static-compressed =
