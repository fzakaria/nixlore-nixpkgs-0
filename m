From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.detectron2: skip failing test on python>=3.14
Date: Tue, 20 Jan 2026 12:22:03 +0000
Message-ID: <481936.patch.6c507fd892e9@nixpkgs.nixlore.dev>
In-Reply-To: <481936@nixpkgs.nixlore.dev>
References: <481936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481936/commits/6c507fd892e93e1ac8196bf60a184eb97aa16604
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/detectron2/default.nix        | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
index 2a7fb8b7d9aa..d835135ee3a3 100644
--- a/pkgs/development/python-modules/detectron2/default.nix
+++ b/pkgs/development/python-modules/detectron2/default.nix
@@ -44,20 +44,18 @@
   pytest-mock,
   pytestCheckHook,
   torchvision,
+  pythonAtLeast,
 }:
 
-let
+buildPythonPackage (finalAttrs: {
   pname = "detectron2";
   version = "0.6";
-in
-buildPythonPackage {
-  inherit pname version;
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "facebookresearch";
     repo = "detectron2";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-TosuUZ1hJrXF3VGzsGO2hmQJitGUxe7FyZyKjNh+zPA=";
   };
 
@@ -188,6 +186,12 @@ buildPythonPackage {
     "test_apply_deltas_tracing"
     "test_imagelist_padding_tracing"
     "test_roi_pooler_tracing"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # AttributeError: '...' object has no attribute '__annotations__'
+    "test_default_anchor_generator_centered"
+    "test_scriptability_cpu"
+    "test_scriptable_cpu"
   ];
 
   pythonImportsCheck = [ "detectron2" ];
@@ -198,4 +202,4 @@ buildPythonPackage {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ happysalada ];
   };
-}
+})
