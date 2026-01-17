From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onnxruntime: add pythonImportsCheckHook
Date: Sat, 17 Jan 2026 14:05:27 +0000
Message-ID: <481039.patch.4b971453b8cb@nixpkgs.nixlore.dev>
In-Reply-To: <481039@nixpkgs.nixlore.dev>
References: <481039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481039/commits/4b971453b8cb6095b1e8c560c73ad4a4267fdd43
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/450587#issuecomment-3763825059
---
 .../python-modules/onnxruntime/default.nix            | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
index 4d2ed826d456..9685d85a72a3 100644
--- a/pkgs/development/python-modules/onnxruntime/default.nix
+++ b/pkgs/development/python-modules/onnxruntime/default.nix
@@ -80,5 +80,16 @@ buildPythonPackage {
     packaging
   ];
 
+  # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
+  # terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
+  #
+  # While this problem has existed for a while, it started occuring at import time since the update
+  # of onnxruntime to 1.23.1 (https://github.com/NixOS/nixpkgs/pull/450587)
+  pythonImportsCheck =
+    lib.optionals (!(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64))
+      [
+        "onnxruntime"
+      ];
+
   meta = onnxruntime.meta;
 }
