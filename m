From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] python3Packages.hf-xet: 1.6.0 -> 1.8.0
Date: Thu, 01 Oct 2026 08:54:42 +0000
Message-ID: <568954.patch.9710728d68f6@nixpkgs.nixlore.dev>
In-Reply-To: <568954@nixpkgs.nixlore.dev>
References: <568954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954/commits/9710728d68f659322eccc3ab41beb9e69da11058
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/xet-core/compare/v1.6.0...v1.8.0

Changelog: https://github.com/huggingface/xet-core/releases/tag/v1.8.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/hf-xet/default.nix            | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hf-xet/default.nix b/pkgs/development/python-modules/hf-xet/default.nix
index ba1821fa8127..4b586bb7d4f0 100644
--- a/pkgs/development/python-modules/hf-xet/default.nix
+++ b/pkgs/development/python-modules/hf-xet/default.nix
@@ -5,12 +5,16 @@
   pkg-config,
   rustPlatform,
   openssl,
+
+  # tests
+  cacert,
   pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "hf-xet";
-  version = "1.6.0";
+  version = "1.8.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -18,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "huggingface";
     repo = "xet-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SP6Z8iIkrt3FVXxXYdvjeiIAfcrVlfCPQq6C36DfhEM=";
+    hash = "sha256-m78BR0ctfJFwpmWy/gM8uDwckK4FL/+xuAQJljlYoY8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/hf_xet";
@@ -30,7 +34,7 @@ buildPythonPackage (finalAttrs: {
       src
       sourceRoot
       ;
-    hash = "sha256-pvtq9mKlmwaqAq281Lin/UgVGcRe2SEvyzCa+xWSwVQ=";
+    hash = "sha256-YE5i6keGkMLLukCUoK09/pAD9deChXimTGqXDUCN7vc=";
   };
 
   nativeBuildInputs = [
@@ -47,7 +51,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "hf_xet" ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    cacert
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
 
   meta = {
     description = "Xet client tech, used in huggingface_hub";
