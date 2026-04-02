From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytorch-pfn-extras: 0.8.4 -> 0.9.0
Date: Thu, 02 Apr 2026 08:36:45 +0000
Message-ID: <505949.patch.6464ea307cf3@nixpkgs.nixlore.dev>
In-Reply-To: <505949@nixpkgs.nixlore.dev>
References: <505949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505949/commits/6464ea307cf3ca2a46f3e474c7613af9918bd895
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pfnet/pytorch-pfn-extras/compare/v0.8.4...v0.9.0

Changelog: https://github.com/pfnet/pytorch-pfn-extras/releases/tag/v0.9.0
---
 .../python-modules/pytorch-pfn-extras/default.nix    | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
index 3d69a3315731..8e7fed21b184 100644
--- a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
+++ b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   setuptools,
@@ -15,21 +16,21 @@
 
   # tests
   onnx,
+  pyparsing,
   pytestCheckHook,
   torchvision,
-  pythonAtLeast,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pytorch-pfn-extras";
-  version = "0.8.4";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pfnet";
     repo = "pytorch-pfn-extras";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OrUYO0V5fWqkIjHiYkhvjeFy0YX8CxeRqzrw3NfGK2A=";
+    hash = "sha256-4XS2Poa8lUQM0p3vks77e/HSlhaxbZOsORUyk4Iqvyw=";
   };
 
   build-system = [ setuptools ];
@@ -44,10 +45,13 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     onnx
     pytestCheckHook
+    pyparsing
     torchvision
   ];
 
-  pytestFlags = [
+  pytestFlags = lib.optionals (pythonAtLeast "3.14") [
+    # DeprecationWarning: `torch.jit.script` is not supported in Python 3.14+ and may break.
+    # Please switch to `torch.compile` or `torch.export`.
     "-Wignore::DeprecationWarning"
   ];
 
