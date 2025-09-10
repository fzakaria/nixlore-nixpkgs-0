From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/39] comfyui: 0.15.1 -> 0.16.4
Date: Wed, 10 Sep 2025 17:58:36 +0000
Message-ID: <441841.patch.9216109f31a7@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/9216109f31a772130ac215211c93a2a341e1013d
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/comfyanonymous/ComfyUI/compare/v0.15.1...v0.16.4
---
 pkgs/by-name/co/comfyui/package.nix | 82 ++++++++++++++++-------------
 1 file changed, 44 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
index c788dbbd2de5..9d05256108dd 100644
--- a/pkgs/by-name/co/comfyui/package.nix
+++ b/pkgs/by-name/co/comfyui/package.nix
@@ -4,14 +4,17 @@
   fetchFromGitHub,
   makeWrapper,
 
-  additionalDependencies ? [],
+  additionalDependencies ? [ ],
 
   callPackage,
 }:
 
+let
+  inherit (python3Packages.torch) cudaSupport;
+in
 python3Packages.buildPythonApplication rec {
   pname = "comfyui";
-  version = "0.15.1";
+  version = "0.16.4";
   # wrapping the source since it's designed to be ran by hand
   # as `python ./main.py`
   format = "other";
@@ -20,7 +23,7 @@ python3Packages.buildPythonApplication rec {
     owner = "comfyanonymous";
     repo = "ComfyUI";
     rev = "v${version}";
-    hash = "sha256-u24WmS9JgKqPvAv+wEIp/OgO5TurTc8dmpHoHC4pWIU=";
+    hash = "sha256-wPPsXQytzpb7gSzE4dUT5JME/q03Z2g6pk9RidHNy8A=";
   };
 
   patches = [
@@ -33,41 +36,44 @@ python3Packages.buildPythonApplication rec {
 
   dontBuild = true;
 
-  dependencies = with python3Packages; [
-    aiohttp
-    alembic
-    av
-    comfy-aimdo
-    comfy-kitchen
-    comfyui-embedded-docs
-    comfyui-frontend-package
-    comfyui-workflow-templates
-    einops
-    glfw
-    kornia
-    numpy
-    pillow
-    psutil
-    pydantic
-    pydantic-settings
-    pyopengl
-    pyyaml
-    requests
-    safetensors
-    scipy
-    sentencepiece
-    soundfile
-    spandrel
-    sqlalchemy
-    tokenizers
-    torch
-    torchaudio
-    torchsde
-    torchvision
-    tqdm
-    transformers
-    yarl
-  ] ++ additionalDependencies;
+  dependencies =
+    with python3Packages;
+    [
+      aiohttp
+      alembic
+      av
+      comfy-aimdo
+      comfyui-embedded-docs
+      comfyui-frontend-package
+      comfyui-workflow-templates
+      einops
+      glfw
+      kornia
+      numpy
+      pillow
+      psutil
+      pydantic
+      pydantic-settings
+      pyopengl
+      pyyaml
+      requests
+      safetensors
+      scipy
+      sentencepiece
+      soundfile
+      spandrel
+      sqlalchemy
+      tokenizers
+      torch
+      torchaudio
+      torchsde
+      torchvision
+      tqdm
+      transformers
+      yarl
+    ]
+    ++ lib.optional cudaSupport comfy-kitchen
+    ++ additionalDependencies;
 
   installPhase = ''
     runHook preInstall
