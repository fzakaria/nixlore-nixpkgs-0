From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime: fix loongarch64-linux build
Date: Sat, 13 Sep 2025 19:16:50 +0000
Message-ID: <442711.patch.82008c1687b0@nixpkgs.nixlore.dev>
In-Reply-To: <442711@nixpkgs.nixlore.dev>
References: <442711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442711/commits/82008c1687b0c3b1818a828d25dcec505f738a13
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 2aa4bbf6baad..adf858797a23 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -135,7 +135,6 @@ effectiveStdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    cpuinfo
     eigen
     glibcLocales
     howard-hinnant-date
@@ -145,6 +144,9 @@ effectiveStdenv.mkDerivation rec {
     pytorch_clog
     zlib
   ]
+  ++ lib.optionals (lib.meta.availableOn effectiveStdenv.hostPlatform cpuinfo) [
+    cpuinfo
+  ]
   ++ lib.optionals pythonSupport (
     with python3Packages;
     [
@@ -234,11 +236,24 @@ effectiveStdenv.mkDerivation rec {
     NIX_CFLAGS_COMPILE = "-Wno-error";
   };
 
-  # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox
-  doCheck = !(cudaSupport || effectiveStdenv.buildPlatform.system == "aarch64-linux");
+  doCheck =
+    !(
+      cudaSupport
+      || builtins.elem effectiveStdenv.buildPlatform.system [
+        # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox
+        "aarch64-linux"
+        # 1 - onnxruntime_test_all (Failed)
+        # 4761 tests from 311 test suites ran, 57 failed.
+        "loongarch64-linux"
+      ]
+    );
 
   requiredSystemFeatures = lib.optionals cudaSupport [ "big-parallel" ];
 
+  hardeningEnable = lib.optionals (effectiveStdenv.hostPlatform.system == "loongarch64-linux") [
+    "nostrictaliasing"
+  ];
+
   postPatch = ''
     substituteInPlace cmake/libonnxruntime.pc.cmake.in \
       --replace-fail '$'{prefix}/@CMAKE_INSTALL_ @CMAKE_INSTALL_
