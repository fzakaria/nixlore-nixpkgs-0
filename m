From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optimum-onnx: undo dependency relaxation and use exact version
Date: Sun, 22 Mar 2026 09:27:25 +0000
Message-ID: <502151.patch.4e2fa091ed45@nixpkgs.nixlore.dev>
In-Reply-To: <502151@nixpkgs.nixlore.dev>
References: <502151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502151/commits/4e2fa091ed4517ab36525f89bebb5bffc4f9c31d
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

optimum-onnx has a dependency restriction on transformers that was
wrongly circumvented. This commit instead provides a transformer version
that passes this requirement.
---
 pkgs/development/python-modules/optimum-onnx/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/optimum-onnx/default.nix b/pkgs/development/python-modules/optimum-onnx/default.nix
index 02e65623a6b9..d97c5db09712 100644
--- a/pkgs/development/python-modules/optimum-onnx/default.nix
+++ b/pkgs/development/python-modules/optimum-onnx/default.nix
@@ -9,7 +9,7 @@
   # dependencies
   onnx,
   optimum,
-  transformers,
+  transformers_4,
 
   # optional-dependencies
   onnxruntime,
@@ -33,13 +33,10 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  pythonRelaxDeps = [
-    "transformers"
-  ];
   dependencies = [
     onnx
     optimum
-    transformers
+    transformers_4
   ];
 
   optional-dependencies = {
