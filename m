From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvidia-resiliency-ext: 0.7.0 -> 0.7.1
Date: Thu, 26 Nov 2026 09:18:49 +0000
Message-ID: <593509.patch.05ff95797c8f@nixpkgs.nixlore.dev>
In-Reply-To: <593509@nixpkgs.nixlore.dev>
References: <593509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593509/commits/05ff95797c8fa33303ca6659dd48d3b081c23055
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/nvidia-resiliency-ext/compare/v0.7.0...v0.7.1

Changelog: https://github.com/NVIDIA/nvidia-resiliency-ext/releases/tag/v0.7.1

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../nvidia-resiliency-ext/default.nix         | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/nvidia-resiliency-ext/default.nix b/pkgs/development/python-modules/nvidia-resiliency-ext/default.nix
index 07c6be40c727..0f28f316dcf4 100644
--- a/pkgs/development/python-modules/nvidia-resiliency-ext/default.nix
+++ b/pkgs/development/python-modules/nvidia-resiliency-ext/default.nix
@@ -26,19 +26,21 @@
   psutil,
   pydantic,
   pydantic-settings,
-  pyyaml,
+  slack-sdk,
   slowapi,
   torch,
+  typing-extensions,
   uvicorn,
 
   # optional-dependencies
   mcp,
+  pyjwt,
   setproctitle,
   slack-bolt,
-  slack-sdk,
 
   # tests
   addBinToPathHook,
+  hypothesis,
   pytestCheckHook,
 
   cudaSupport ? config.cudaSupport,
@@ -46,14 +48,14 @@
 
 buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
   pname = "nvidia-resiliency-ext";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nvidia-resiliency-ext";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sQcmZP6oPVf6uty+M7FNJi8nhqY/r2HFAH787jzRwik=";
+    hash = "sha256-VUp2KWPKPAl12mF4VZUmeV/aRCy+Dypy6NqeWLLfABA=";
   };
 
   postPatch = ''
@@ -104,19 +106,21 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     psutil
     pydantic
     pydantic-settings
-    pyyaml
+    slack-sdk
     slowapi
     torch
+    typing-extensions
     uvicorn
   ];
 
   optional-dependencies = {
     attribution = [
       mcp
+      pyjwt
       setproctitle
       slack-bolt
-      slack-sdk
-    ];
+    ]
+    ++ pyjwt.optional-dependencies.crypto;
   };
 
   pythonImportsCheck = [ "nvidia_resiliency_ext" ];
@@ -124,11 +128,13 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   nativeCheckInputs = [
     # Tests invoke `ft_launcher`
     addBinToPathHook
+    hypothesis
     pytestCheckHook
   ];
 
   # Most of the test suite requires GPUs and/or a distributed setup
   enabledTestPaths = [
+    "tests/checkpointing/unit_cpu"
     "tests/fault_tolerance/unit"
     "tests/shared_utils"
   ];
