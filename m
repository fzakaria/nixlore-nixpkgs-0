From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.minisbd: skip pythonImportsCheck on aarch64-linux
Date: Fri, 20 Mar 2026 19:57:42 +0000
Message-ID: <501733.patch.3f7897d6329e@nixpkgs.nixlore.dev>
In-Reply-To: <501733@nixpkgs.nixlore.dev>
References: <501733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501733/commits/3f7897d6329e96348d000e86574d081ff95a0f7c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/minisbd/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/minisbd/default.nix b/pkgs/development/python-modules/minisbd/default.nix
index da486a37d448..1c2495777ba6 100644
--- a/pkgs/development/python-modules/minisbd/default.nix
+++ b/pkgs/development/python-modules/minisbd/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   # build-system
@@ -29,9 +30,11 @@ buildPythonPackage (finalAttrs: {
     onnxruntime
   ];
 
-  pythonImportsCheck = [
-    "minisbd"
-  ];
+  # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
+  # terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
+  pythonImportsCheck = lib.optionals (
+    !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)
+  ) [ "minisbd" ];
 
   meta = {
     description = "Free and open source library for fast sentence boundary detection";
