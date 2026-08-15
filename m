From: "rokokol" <git@rokokol.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-bin: relax the setuptools bound
Date: Sat, 15 Aug 2026 12:51:38 +0000
Message-ID: <552970.patch.b86682c7dbfd@nixpkgs.nixlore.dev>
In-Reply-To: <552970@nixpkgs.nixlore.dev>
References: <552970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552970/commits/b86682c7dbfd26e27d35b51fd14b72afb33f1349
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wheel declares setuptools<82 while nixpkgs ships 83, so the package
fails pythonRuntimeDepsCheckHook. torch does not import setuptools at
runtime, so relaxing the bound is enough and the dependency itself stays.

Assisted-by: Claude Code:claude-opus-5 (mostly)
---
 pkgs/development/python-modules/torch/bin/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/torch/bin/default.nix b/pkgs/development/python-modules/torch/bin/default.nix
index fe2c7cbeaf4e..8bc0d8a01112 100644
--- a/pkgs/development/python-modules/torch/bin/default.nix
+++ b/pkgs/development/python-modules/torch/bin/default.nix
@@ -91,6 +91,9 @@ buildPythonPackage {
     "libcuda.so.1"
   ];
 
+  # the wheel declares setuptools<82, which torch does not import at runtime
+  pythonRelaxDeps = [ "setuptools" ];
+
   pythonRemoveDeps = [
     "cuda-toolkit"
     "nvidia-cublas"
