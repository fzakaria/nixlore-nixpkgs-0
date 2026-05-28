From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.paddle2onnx: add update script
Date: Thu, 28 May 2026 06:12:00 +0000
Message-ID: <525117.patch.563709c3c457@nixpkgs.nixlore.dev>
In-Reply-To: <525117@nixpkgs.nixlore.dev>
References: <525117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525117/commits/563709c3c457dafd2c176df9421886b309f94886
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paddle2onnx/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/paddle2onnx/default.nix b/pkgs/development/python-modules/paddle2onnx/default.nix
index a0956ec71419..cba05bb745ee 100644
--- a/pkgs/development/python-modules/paddle2onnx/default.nix
+++ b/pkgs/development/python-modules/paddle2onnx/default.nix
@@ -7,6 +7,7 @@
   python,
   onnx,
   paddlepaddle,
+  nix-update-script,
 }:
 let
   pyShortVersion = "cp${builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
@@ -34,6 +35,8 @@ buildPythonPackage (finallAttrs: {
     paddlepaddle
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "ONNX Model Exporter for PaddlePaddle";
     homepage = "https://github.com/PaddlePaddle/Paddle2ONNX";
