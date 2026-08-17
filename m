From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.caio: 0.10.1 -> 0.12.3
Date: Mon, 17 Aug 2026 23:15:12 +0000
Message-ID: <553746.patch.54f9777a04bf@nixpkgs.nixlore.dev>
In-Reply-To: <553746@nixpkgs.nixlore.dev>
References: <553746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553746/commits/54f9777a04bf8792677f3a9f4a9e21eb0e8766d7
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mosquito/caio/compare/0.10.1...0.12.3

Assisted-by: OpenAI Codex (GPT-5)
---
 .../python-modules/caio/default.nix           | 33 +++++++++++--------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/caio/default.nix b/pkgs/development/python-modules/caio/default.nix
index dd6b035a8c9c..9e65ec7ac5ea 100644
--- a/pkgs/development/python-modules/caio/default.nix
+++ b/pkgs/development/python-modules/caio/default.nix
@@ -1,45 +1,52 @@
 {
   lib,
   stdenv,
-  aiomisc-pytest,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
+
+  # build-system
   setuptools,
+
+  # tests
+  aiomisc-pytest,
+  pytest-rerunfailures,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "caio";
-  version = "0.10.1";
+  version = "0.12.3";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "caio";
     tag = finalAttrs.version;
-    hash = "sha256-IeyksrYpLMc9PJjpYeaOgLx26CeVMoR/3r2RX66ucDs=";
+    hash = "sha256-caPSeggL9qjxkYCwl2/qEhXfH/tpJyGCK22U8+31dy0=";
   };
 
   postPatch = ''
-    substituteInPlace caio/version.py \
-      --replace-fail 'version_info = (0, 9, 25)' 'version_info = (${
-        lib.replaceString "." ", " finalAttrs.version
-      })'
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        'version = "0.10.2"' \
+        'version = "${finalAttrs.version}"'
   '';
 
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [
-    aiomisc-pytest
-    pytestCheckHook
-  ];
-
   env.NIX_CFLAGS_COMPILE = toString (
     lib.optionals stdenv.cc.isClang [ "-Wno-error=implicit-function-declaration" ]
   );
 
   pythonImportsCheck = [ "caio" ];
 
+  nativeCheckInputs = [
+    aiomisc-pytest
+    pytest-rerunfailures
+    pytestCheckHook
+  ];
+
   meta = {
     description = "File operations with asyncio support";
     homepage = "https://github.com/mosquito/caio";
