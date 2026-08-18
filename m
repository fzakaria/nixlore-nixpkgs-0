From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3Packages.kernels: 0.11.7 -> 0.16.1
Date: Tue, 18 Aug 2026 19:12:15 +0000
Message-ID: <554025.patch.0d20d3e86485@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/0d20d3e86485fe2f10db49c59546c6387685099f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/huggingface/kernels/releases/tag/v0.16.1
---
 .../python-modules/kernels/default.nix        | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/kernels/default.nix b/pkgs/development/python-modules/kernels/default.nix
index bfd5b9d4db61..2305e094719b 100644
--- a/pkgs/development/python-modules/kernels/default.nix
+++ b/pkgs/development/python-modules/kernels/default.nix
@@ -3,26 +3,33 @@
   buildPythonPackage,
   fetchFromGitHub,
   huggingface-hub,
+  kernels-data,
   setuptools,
+  sigstore,
+  tomlkit,
 }:
-buildPythonPackage rec {
+
+buildPythonPackage (finalAttrs: {
   pname = "kernels";
-  version = "0.11.7";
+  version = "0.16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "kernels";
-    tag = "v${version}";
-    hash = "sha256-OUOCC7ViRWqRZIUpK31ItWsNc0F87dBpAg/Lql1LWp4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mrPGykU07PwelebEitr0HDZemZ8WzBhMflBBirQnzAQ=";
   };
 
-  build-system = [
-    setuptools
-  ];
+  sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
+
+  build-system = [ setuptools ];
 
   dependencies = [
     huggingface-hub
+    kernels-data
+    sigstore
+    tomlkit
   ];
 
   # Tests require pervasive internet access
@@ -33,8 +40,8 @@ buildPythonPackage rec {
   meta = {
     description = "Load compute kernels from the Huggingface Hub";
     homepage = "https://github.com/huggingface/kernels";
-    changelog = "https://github.com/huggingface/kernels/releases/tag/${src.tag}";
+    changelog = "https://github.com/huggingface/kernels/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ osbm ];
   };
-}
+})
