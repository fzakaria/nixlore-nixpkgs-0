From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] python3Packages.diffusers: 0.38.0 -> 0.42.1
Date: Thu, 01 Oct 2026 08:54:44 +0000
Message-ID: <568954.patch.bd6abd9c0309@nixpkgs.nixlore.dev>
In-Reply-To: <568954@nixpkgs.nixlore.dev>
References: <568954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954/commits/bd6abd9c030958e38c42406558d23c0ed7183751
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/diffusers/compare/v0.38.0...v0.42.1

Changelog: https://github.com/huggingface/diffusers/releases/tag/v0.42.1

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/diffusers/default.nix      | 27 ++++++-------------
 1 file changed, 8 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/diffusers/default.nix b/pkgs/development/python-modules/diffusers/default.nix
index 34a5b3ae63a6..1a9d499ec079 100644
--- a/pkgs/development/python-modules/diffusers/default.nix
+++ b/pkgs/development/python-modules/diffusers/default.nix
@@ -19,9 +19,6 @@
   # optional dependencies
   accelerate,
   datasets,
-  flax,
-  jax,
-  jaxlib,
   jinja2,
   peft,
   protobuf,
@@ -43,24 +40,21 @@
   diffusers,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "diffusers";
-  version = "0.38.0";
+  version = "0.42.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "diffusers";
-    tag = "v${version}";
-    hash = "sha256-FyXQJh4i/m9lAD2Sz45YWc+KIFMA+xQLb3ErudO9voY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IVenXKmO+vOkYjkKnkHbm6LQ+4+ywqaCzzAAbdnmdyk=";
   };
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "safetensors"
-  ];
-
   dependencies = [
     filelock
     huggingface-hub
@@ -73,11 +67,6 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = {
-    flax = [
-      flax
-      jax
-      jaxlib
-    ];
     torch = [
       accelerate
       torch
@@ -108,7 +97,7 @@ buildPythonPackage rec {
     torchsde
     transformers
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   preCheck =
     let
@@ -168,8 +157,8 @@ buildPythonPackage rec {
     description = "State-of-the-art diffusion models for image and audio generation in PyTorch";
     mainProgram = "diffusers-cli";
     homepage = "https://github.com/huggingface/diffusers";
-    changelog = "https://github.com/huggingface/diffusers/releases/tag/${src.tag}";
+    changelog = "https://github.com/huggingface/diffusers/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ natsukium ];
   };
-}
+})
