From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whisperx: 3.8.1 -> 3.8.5
Date: Sun, 05 Apr 2026 23:44:07 +0000
Message-ID: <507106.patch.4817cbcb08f1@nixpkgs.nixlore.dev>
In-Reply-To: <507106@nixpkgs.nixlore.dev>
References: <507106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507106/commits/4817cbcb08f1bc62dd9ede1df9e87e6635b6b8d6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/m-bain/whisperX/compare/v3.8.1...v3.8.5

Changelog: https://github.com/m-bain/whisperX/releases/tag/v3.8.5
---
 .../python-modules/whisperx/default.nix        | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/whisperx/default.nix b/pkgs/development/python-modules/whisperx/default.nix
index ca4a6e297eb9..c3873ff9e938 100644
--- a/pkgs/development/python-modules/whisperx/default.nix
+++ b/pkgs/development/python-modules/whisperx/default.nix
@@ -18,6 +18,8 @@
   pyannote-audio,
   torch,
   torchaudio,
+  torchcodec,
+  torchvision,
   transformers,
   triton,
 
@@ -25,6 +27,9 @@
   ffmpeg,
   ctranslate2-cpp, # alias for `pkgs.ctranslate2`, required due to colliding with the `ctranslate2` Python module.
 
+  # tests
+  versionCheckHook,
+
   # enable GPU support
   cudaSupport ? torch.cudaSupport,
 }:
@@ -39,14 +44,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "whisperx";
-  version = "3.8.1";
+  version = "3.8.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "m-bain";
     repo = "whisperX";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2HjQtb8k3px0kqXowKtCXkiG2GuKLCuCtDOPYYa/tbc=";
+    hash = "sha256-dFjB0X7JUqv7r64QLbsQwJNRWti+xGUOWKkhOxJE1tg=";
   };
 
   # As `makeWrapperArgs` does not apply to the module, and whisperx depends on `ffmpeg`,
@@ -61,6 +66,7 @@ buildPythonPackage (finalAttrs: {
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [
+    "huggingface-hub"
     "torch"
     "torchaudio"
   ];
@@ -75,14 +81,18 @@ buildPythonPackage (finalAttrs: {
     pyannote-audio
     torch
     torchaudio
+    torchcodec
+    torchvision
     transformers
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
     triton
   ];
 
-  # No tests in repository
-  doCheck = false;
+  # No python tests in repository
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
 
   pythonImportsCheck = [ "whisperx" ];
 
