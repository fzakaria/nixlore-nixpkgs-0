From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.paddle2onnx: modernize
Date: Thu, 28 May 2026 06:11:58 +0000
Message-ID: <525117.patch.d34c502f519c@nixpkgs.nixlore.dev>
In-Reply-To: <525117@nixpkgs.nixlore.dev>
References: <525117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525117/commits/d34c502f519c127ec27ffbe216958fa8dd29fa1f
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/paddle2onnx/default.nix    | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/paddle2onnx/default.nix b/pkgs/development/python-modules/paddle2onnx/default.nix
index 7dd80a466912..aef01f24f505 100644
--- a/pkgs/development/python-modules/paddle2onnx/default.nix
+++ b/pkgs/development/python-modules/paddle2onnx/default.nix
@@ -9,12 +9,14 @@
   paddlepaddle,
 }:
 let
+  pyShortVersion = "cp${builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
+in
+buildPythonPackage (finallAttrs: {
   pname = "paddle2onnx";
   version = "2.0.1";
-  format = "wheel";
-  pyShortVersion = "cp${builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
+
   src = fetchPypi {
-    inherit pname version;
+    inherit (finallAttrs) pname version;
     format = "wheel";
     dist = pyShortVersion;
     python = pyShortVersion;
@@ -22,14 +24,8 @@ let
     platform = "manylinux_2_24_x86_64.manylinux_2_28_x86_64";
     hash = "sha256-RCD6iTvzhGrFjW02lasTwQoM+Xa68Q5b6Ito3KvqdHg=";
   };
-in
-buildPythonPackage {
-  inherit
-    pname
-    version
-    src
-    format
-    ;
+
+  format = "wheel";
 
   disabled = pythonOlder "3.12" || pythonAtLeast "3.13";
 
@@ -41,10 +37,10 @@ buildPythonPackage {
   meta = {
     description = "ONNX Model Exporter for PaddlePaddle";
     homepage = "https://github.com/PaddlePaddle/Paddle2ONNX";
-    changelog = "https://github.com/PaddlePaddle/Paddle2ONNX/releases/tag/v${version}";
+    changelog = "https://github.com/PaddlePaddle/Paddle2ONNX/releases/tag/v${finallAttrs.version}";
     mainProgram = "paddle2onnx";
     license = lib.licenses.asl20;
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [ happysalada ];
   };
-}
+})
