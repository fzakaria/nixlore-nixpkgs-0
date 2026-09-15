From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.tokenspeed-mla-bin: 0.1.5 -> 0.2.10
Date: Tue, 15 Sep 2026 08:30:33 +0000
Message-ID: <563508.patch.fbfd0dd72db6@nixpkgs.nixlore.dev>
In-Reply-To: <563508@nixpkgs.nixlore.dev>
References: <563508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563508/commits/fbfd0dd72db68d56bf50876eaeaf0a78473f245d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tokenspeed-mla/bin.nix     | 42 +++----------------
 1 file changed, 5 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/python-modules/tokenspeed-mla/bin.nix b/pkgs/development/python-modules/tokenspeed-mla/bin.nix
index 35c76430fbd8..d995e52b5d3c 100644
--- a/pkgs/development/python-modules/tokenspeed-mla/bin.nix
+++ b/pkgs/development/python-modules/tokenspeed-mla/bin.nix
@@ -2,34 +2,17 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  python,
-  stdenv,
-
-  # nativeBuildInputs
-  autoPatchelfHook,
-  pypaInstallHook,
-  pythonRuntimeDepsCheckHook,
-  wheelUnpackHook,
 
   # dependencies
   apache-tvm-ffi,
   nvidia-cutlass-dsl,
-  nvidia-cutlass-dsl-libs-base,
   tokenspeed-triton,
   torch,
 }:
-let
-  inherit (stdenv.hostPlatform) system;
-
-  hashes = {
-    aarch64-linux = "sha256-rD4rFrvtQXuICjBOkFfmzj3DaGRC4RHGX5EV4x/3T34=";
-    x86_64-linux = "sha256-1gW6k7nZT4Luj1LOLWaAs91AHBmPi0XCL11loqaCHqQ=";
-  };
-in
 buildPythonPackage (finalAttrs: {
   pname = "tokenspeed-mla";
-  version = "0.1.5";
-  pyproject = false;
+  version = "0.2.10";
+  format = "wheel";
   __structuredAttrs = true;
 
   src = fetchPypi {
@@ -38,18 +21,12 @@ buildPythonPackage (finalAttrs: {
     inherit (finalAttrs) version;
     dist = "py3";
     python = "py3";
-    abi = "none";
-    platform = "manylinux_2_28_${stdenv.hostPlatform.uname.processor}";
-    hash = hashes.${system} or (throw "Unsupported system: ${system}");
+    hash = "sha256-o5dwtxhoLiNVF0O2iizjb1FArCNR/oZBI0PMS0KqV9E=";
   };
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-    pypaInstallHook
-    pythonRuntimeDepsCheckHook
-    wheelUnpackHook
+  pythonRelaxDeps = [
+    "apache-tvm-ffi"
   ];
-
   dependencies = [
     apache-tvm-ffi
     nvidia-cutlass-dsl
@@ -57,13 +34,6 @@ buildPythonPackage (finalAttrs: {
     torch
   ];
 
-  preFixup = ''
-    # libtvm_ffi.so
-    addAutoPatchelfSearchPath "${apache-tvm-ffi}/${python.sitePackages}/tvm_ffi/lib"
-    # libcute_dsl_runtime.so
-    addAutoPatchelfSearchPath "${nvidia-cutlass-dsl-libs-base}/${python.sitePackages}/nvidia_cutlass_dsl"/cu*/lib
-  '';
-
   pythonImportsCheck = [ "tokenspeed_mla" ];
 
   meta = {
@@ -71,9 +41,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/lightseekorg/tokenspeed/tree/main/tokenspeed-mla";
     downloadPage = "https://pypi.org/project/tokenspeed-mla/#files";
     license = lib.licenses.mit;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ prince213 ];
-    platforms = lib.attrNames hashes;
     broken = !torch.cudaSupport;
   };
 })
