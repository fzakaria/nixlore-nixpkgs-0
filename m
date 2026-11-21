From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.xmod: 1.8.1 -> 1.10.0
Date: Sat, 21 Nov 2026 22:09:19 +0000
Message-ID: <591501.patch.96d675f1076a@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/96d675f1076aab3bc9a7db11c5dac683cd1c8063
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rec/xmod/blob/v1.10.0/CHANGELOG
---
 .../python-modules/xmod/default.nix           | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/xmod/default.nix b/pkgs/development/python-modules/xmod/default.nix
index 5ab12ca54e86..7624c3d7f4c6 100644
--- a/pkgs/development/python-modules/xmod/default.nix
+++ b/pkgs/development/python-modules/xmod/default.nix
@@ -2,35 +2,39 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
   pytestCheckHook,
+  pythonAtLeast,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "xmod";
-  version = "1.8.1";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rec";
     repo = "xmod";
-    rev = "v${version}";
-    hash = "sha256-pfFxtDQ4kaBrx4XzYMQO1vE4dUr2zs8jgGUQUdXB798=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YHzBmmrIw30+dqseMHjtSYBkdo49PeWDxopooBzlXig=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = [ "test_partial_function" ];
+  disabledTests = lib.optionals (pythonAtLeast "3.15") [
+    "test_dir"
+    "test_dir2"
+  ];
 
   pythonImportsCheck = [ "xmod" ];
 
   meta = {
     description = "Turn any object into a module";
     homepage = "https://github.com/rec/xmod";
-    changelog = "https://github.com/rec/xmod/blob/${src.rev}/CHANGELOG";
+    changelog = "https://github.com/rec/xmod/blob/${finalAttrs.src.tag}/CHANGELOG";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
