From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rapidocr-onnxruntime: use finalAttrs
Date: Mon, 26 Jan 2026 15:33:16 +0000
Message-ID: <484052.patch.7c400364c027@nixpkgs.nixlore.dev>
In-Reply-To: <484052@nixpkgs.nixlore.dev>
References: <484052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484052/commits/7c400364c027efb47e484ed99bb3e895c8422059
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rapidocr-onnxruntime/default.nix          | 28 +++++++++----------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
index 1783e28f58a3..869ff38fc791 100644
--- a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
+++ b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
@@ -25,15 +25,6 @@
   rapidocr-onnxruntime,
 }:
 let
-  version = "1.4.4";
-
-  src = fetchFromGitHub {
-    owner = "RapidAI";
-    repo = "RapidOCR";
-    tag = "v${version}";
-    hash = "sha256-x0VELDKOffxbV3v0aDFJFuDC4YfsGM548XWgINmRc3M=";
-  };
-
   models =
     fetchzip {
       url = "https://github.com/RapidAI/RapidOCR/releases/download/v1.1.0/required_for_whl_v1.3.0.zip";
@@ -42,12 +33,19 @@ let
     }
     + "/required_for_whl_v1.3.0/resources/models";
 in
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "rapidocr-onnxruntime";
-  inherit version src;
+  version = "1.4.4";
   pyproject = true;
 
-  sourceRoot = "${src.name}/python";
+  src = fetchFromGitHub {
+    owner = "RapidAI";
+    repo = "RapidOCR";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-x0VELDKOffxbV3v0aDFJFuDC4YfsGM548XWgINmRc3M=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python";
 
   # HACK:
   # Upstream uses a very unconventional structure to organize the packages, and we have to coax the
@@ -61,7 +59,7 @@ buildPythonPackage {
   # hence we patch that out and get the version from the build environment directly.
   patches = [
     (replaceVars ./setup-py-override-version-checking.patch {
-      inherit version;
+      inherit (finalAttrs) version;
     })
   ];
 
@@ -141,11 +139,11 @@ buildPythonPackage {
   });
 
   meta = {
-    changelog = "https://github.com/RapidAI/RapidOCR/releases/tag/${src.tag}";
+    changelog = "https://github.com/RapidAI/RapidOCR/releases/tag/${finalAttrs.src.tag}";
     description = "Cross platform OCR Library based on OnnxRuntime";
     homepage = "https://github.com/RapidAI/RapidOCR";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ wrvsrx ];
     mainProgram = "rapidocr_onnxruntime";
   };
-}
+})
