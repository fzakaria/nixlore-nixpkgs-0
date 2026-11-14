From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.heretic-llm: 1.4.0 -> 2.1.0
Date: Sat, 14 Nov 2026 14:23:02 +0000
Message-ID: <588194.patch.8ad4f9edf982@nixpkgs.nixlore.dev>
In-Reply-To: <588194@nixpkgs.nixlore.dev>
References: <588194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588194/commits/8ad4f9edf98200e112d8b5438fc0e3d4b7688a59
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/p-e-w/heretic/releases/tag/v2.1.0
---
 .../python-modules/heretic-llm/default.nix      | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/heretic-llm/default.nix b/pkgs/development/python-modules/heretic-llm/default.nix
index b524a235f443..16c16c8c6290 100644
--- a/pkgs/development/python-modules/heretic-llm/default.nix
+++ b/pkgs/development/python-modules/heretic-llm/default.nix
@@ -1,11 +1,10 @@
 {
   lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  uv-build,
   accelerate,
   bitsandbytes,
+  buildPythonPackage,
   datasets,
+  fetchFromGitHub,
   hf-transfer,
   huggingface-hub,
   imageio,
@@ -24,29 +23,34 @@
   rich,
   scikit-learn,
   tomli-w,
+  torchvision,
   transformers,
+  uv-build,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "heretic-llm";
-  version = "1.4.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "p-e-w";
     repo = "heretic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jIWvHRsRo4wtos+2oNA8n0kz0GPLb03qEFsOQKTuMo8=";
+    hash = "sha256-dWrvkB/+rvZGPK4s61xN0t1su7uNR6NN8HBOl8Pl6I8=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.8.11,<0.9.0" "uv_build"
+      --replace-fail "uv_build>=0.12.21,<0.13.0" "uv_build"
   '';
 
   pythonRelaxDeps = [
+    "accelerate"
+    "bitsandbytes"
     "datasets"
     "huggingface-hub"
+    "optuna"
     "peft"
     "pydantic-settings"
     "rich"
@@ -73,6 +77,7 @@ buildPythonPackage (finalAttrs: {
     questionary
     rich
     tomli-w
+    torchvision
     transformers
   ];
 
