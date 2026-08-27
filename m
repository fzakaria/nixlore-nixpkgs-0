From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "huggingface: update"
Date: Thu, 27 Aug 2026 08:42:49 +0000
Message-ID: <556970.patch.7c48e457e03d@nixpkgs.nixlore.dev>
In-Reply-To: <556970@nixpkgs.nixlore.dev>
References: <556970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556970/commits/7c48e457e03d7ddcda8a535e9ccb151d1656e378
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../huggingface-hub/default.nix               |  4 ++--
 .../sentence-transformers/default.nix         |  4 ++--
 .../python-modules/tokenizers/default.nix     | 22 +++++++++----------
 .../python-modules/transformers/default.nix   |  5 +++--
 4 files changed, 17 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/huggingface-hub/default.nix b/pkgs/development/python-modules/huggingface-hub/default.nix
index 8d97c623bc5d..5ffdcbe9c83c 100644
--- a/pkgs/development/python-modules/huggingface-hub/default.nix
+++ b/pkgs/development/python-modules/huggingface-hub/default.nix
@@ -41,7 +41,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "huggingface-hub";
-  version = "1.28.0";
+  version = "1.27.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -49,7 +49,7 @@ buildPythonPackage (finalAttrs: {
     owner = "huggingface";
     repo = "huggingface_hub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nUdBUBLM2NivmQiumY36GfUYREl+4hRszlJEM6ryj1w=";
+    hash = "sha256-AJglCIJZPeabIjgx+qeEpKM2HhX2hr4xx4SWpghDrhE=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index 9e4213bd4ca5..bd8932854485 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -34,7 +34,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sentence-transformers";
-  version = "6.0.0";
+  version = "5.7.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -42,7 +42,7 @@ buildPythonPackage (finalAttrs: {
     owner = "huggingface";
     repo = "sentence-transformers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uT/3TxhKJKeTz/xBho/YjJJPk9BdCM4PPPNiHruHg/U=";
+    hash = "sha256-0H/sgSxEcDnZkDEtAroSV9zVLfLF04AsjSV0m0Csyk0=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
index 70b3883ea126..a55e69894771 100644
--- a/pkgs/development/python-modules/tokenizers/default.nix
+++ b/pkgs/development/python-modules/tokenizers/default.nix
@@ -74,30 +74,29 @@ let
     };
   };
 in
-buildPythonPackage (finalAttrs: {
+buildPythonPackage rec {
   pname = "tokenizers";
-  version = "0.23.1";
+  version = "0.22.2";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "tokenizers";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-tY1pzbcCRQVxk3Qxd4FjFZTQJicm7Iwa0qRgjUrR+rk=";
+    tag = "v${version}";
+    hash = "sha256-krc+FUA5H3J7L4D1xyjyFMpjXMU8TEfwdfRT4+uvti8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs)
+    inherit
       pname
       version
       src
       sourceRoot
       ;
-    hash = "sha256-JUhjjDyWsl9+hsRYIfNMX68b1GU+F++KS1tHEl6OzHA=";
+    hash = "sha256-anYZ7M5OvLOOHDy+sLuZlHQ/cNTk6xHksBHSHa75iY4=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/bindings/python";
+  sourceRoot = "${src.name}/bindings/python";
 
   nativeBuildInputs = [
     cargo
@@ -137,10 +136,9 @@ buildPythonPackage (finalAttrs: {
 
   disabledTests = [
     # Downloads data using the datasets module
-    "TestTrainFromIterators"
-    "TestUnigram"
     "test_encode_special_tokens"
     "test_splitting"
+    "TestTrainFromIterators"
 
     # Require downloading from huggingface
     # huggingface_hub.errors.LocalEntryNotFoundError
@@ -173,9 +171,9 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Fast State-of-the-Art Tokenizers optimized for Research and Production";
     homepage = "https://github.com/huggingface/tokenizers";
-    changelog = "https://github.com/huggingface/tokenizers/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/huggingface/tokenizers/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     platforms = lib.platforms.unix;
   };
-})
+}
diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
index f61f96a0886e..35c19c296084 100644
--- a/pkgs/development/python-modules/transformers/default.nix
+++ b/pkgs/development/python-modules/transformers/default.nix
@@ -79,6 +79,7 @@
   mistral-common,
   # chat_template
   jinja2,
+  jmespath,
   # quality
   ruff,
   gitpython,
@@ -93,7 +94,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "transformers";
-  version = "5.16.1";
+  version = "5.15.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -101,7 +102,7 @@ buildPythonPackage (finalAttrs: {
     owner = "huggingface";
     repo = "transformers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VgBgaj4Qh2NVmJoqlrdb3hED/n1otIqDawXcALBpb2c=";
+    hash = "sha256-DAQrsE2onVc2/MWJlGmlXFBzai5/ysAxpPEFMxDo7wI=";
   };
 
   build-system = [ setuptools ];
