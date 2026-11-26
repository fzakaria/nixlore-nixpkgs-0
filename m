From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flashinfer-python: 0.7.4 -> 0.7.7
Date: Thu, 26 Nov 2026 13:16:00 +0000
Message-ID: <593621.patch.f3cb45aa5d18@nixpkgs.nixlore.dev>
In-Reply-To: <593621@nixpkgs.nixlore.dev>
References: <593621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593621/commits/f3cb45aa5d189132bd81ca45876ac0500d2139e9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/flashinfer-ai/flashinfer/compare/v0.7.4...v0.7.7

Changelog:
https://github.com/flashinfer-ai/flashinfer/releases/tag/v0.7.7

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/flashinfer-cubin/default.nix          | 2 +-
 .../python-modules/flashinfer-python/default.nix         | 9 +++++++--
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/flashinfer-cubin/default.nix b/pkgs/development/python-modules/flashinfer-cubin/default.nix
index 3feb833aee5a..80e9b2670295 100644
--- a/pkgs/development/python-modules/flashinfer-cubin/default.nix
+++ b/pkgs/development/python-modules/flashinfer-cubin/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage (finalAttrs: {
   # Not on PyPI. Listed on https://flashinfer.ai/whl/flashinfer-cubin/ (1.5 GiB, every architecture)
   src = fetchurl {
     url = "https://github.com/flashinfer-ai/flashinfer/releases/download/v${finalAttrs.version}/flashinfer_cubin-${finalAttrs.version}-py3-none-any.whl";
-    hash = "sha256-ivYphvUujNKdHq737MY8RBwcIUvTMXUBmo9UihKLwuI=";
+    hash = "sha256-cTooZF9so6Rv17eDEaGkMq72PoC1nK9xpMcWZEO+SjM=";
   };
 
   pythonImportsCheck = [ "flashinfer_cubin" ];
diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
index e2442ffb0156..9495aac907b4 100644
--- a/pkgs/development/python-modules/flashinfer-python/default.nix
+++ b/pkgs/development/python-modules/flashinfer-python/default.nix
@@ -26,6 +26,7 @@
   cuda-core,
   cuda-tile,
   einops,
+  filelock,
   nccl4py,
   numpy,
   nvidia-cudnn-frontend,
@@ -49,7 +50,7 @@
 
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "flashinfer-python";
-  version = "0.7.4";
+  version = "0.7.7";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -57,7 +58,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     repo = "flashinfer";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-3yrAWT9Bw0mdHMgagxrbd6QTucFhCIbK9f2TJSC2KJ0=";
+    hash = "sha256-ifWesPaVhBsOpi6MhFihCf7Y/KsRhSSafyi90FnUFG0=";
   };
 
   patches = [
@@ -108,6 +109,9 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     # Unpackaged. Only provides the optional `nccl.ep` backend of `flashinfer.moe_ep`, which is
     # probed at runtime.
     "nccl-extensions"
+
+    # Only imported on Windows (`_flashinfer_filelock.py`)
+    "portalocker"
   ];
   dependencies = [
     apache-tvm-ffi
@@ -116,6 +120,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     cuda-core
     cuda-tile
     einops
+    filelock
     nccl4py
     ninja
     numpy
