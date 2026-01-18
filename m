From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ultralytics: 8.3.221 -> 8.4.6
Date: Sun, 18 Jan 2026 22:28:51 +0000
Message-ID: <481449.patch.77ed1de0b757@nixpkgs.nixlore.dev>
In-Reply-To: <481449@nixpkgs.nixlore.dev>
References: <481449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481449/commits/77ed1de0b75716f43518586e5142f566b9a91fa1
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ultralytics/default.nix          | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
index 7e9e98048e7a..dba583b0a608 100644
--- a/pkgs/development/python-modules/ultralytics/default.nix
+++ b/pkgs/development/python-modules/ultralytics/default.nix
@@ -32,16 +32,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ultralytics";
-  version = "8.3.221";
+  version = "8.4.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ultralytics";
     repo = "ultralytics";
-    tag = "v${version}";
-    hash = "sha256-oQuiAq1QJlgrEDk26/+pcIifFBO/ckH1qG7niEXbMIo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kNOldJvJlyBkV7VeETtxQJdtToJyGID2dEIq1z0Fg1c=";
   };
 
   build-system = [ setuptools ];
@@ -86,6 +86,7 @@ buildPythonPackage rec {
 
   disabledTests = [
     # also remove the individual tests that require internet
+    "test_predict_gray_and_4ch"
     "test_all_model_yamls"
     "test_data_annotator"
     "test_labels_and_crops"
@@ -129,10 +130,10 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://github.com/ultralytics/ultralytics";
-    changelog = "https://github.com/ultralytics/ultralytics/releases/tag/${src.tag}";
+    changelog = "https://github.com/ultralytics/ultralytics/releases/tag/${finalAttrs.src.tag}";
     description = "Train YOLO models for computer vision tasks";
     mainProgram = "yolo";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ osbm ];
   };
-}
+})
