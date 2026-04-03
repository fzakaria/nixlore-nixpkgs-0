From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.unsloth: 2026.3.8 -> 2026.4.1
Date: Fri, 03 Apr 2026 09:44:01 +0000
Message-ID: <506250.patch.df5ff49c7152@nixpkgs.nixlore.dev>
In-Reply-To: <506250@nixpkgs.nixlore.dev>
References: <506250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506250/commits/df5ff49c7152782bc395f117583ef9f1a5904756
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/unslothai/unsloth/releases/tag/2026.4.1

Propagate the hoh packaging cleanup that strips the AGPL-only CLI and
Studio sources from the Apache-licensed Python package, remove the
corresponding runtime-only dependencies, and add the cuda passthru alias
expected by the top-level test.
---
 .../python-modules/unsloth/default.nix        | 50 ++++++++++++++++---
 1 file changed, 44 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
index 657f2bbf1a20..07447392d21f 100644
--- a/pkgs/development/python-modules/unsloth/default.nix
+++ b/pkgs/development/python-modules/unsloth/default.nix
@@ -11,6 +11,7 @@
   bitsandbytes,
   numpy,
   packaging,
+  psutil,
   torch,
   unsloth-zoo,
   xformers,
@@ -53,16 +54,40 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "unsloth";
-  version = "2026.3.8";
+  version = "2026.4.1";
   pyproject = true;
 
   # Tags on the GitHub repo don't match
   src = fetchPypi {
     pname = "unsloth";
     inherit (finalAttrs) version;
-    hash = "sha256-2HXsaYhsMxNEm6ctKDZDrA9MY/fUKhAo0EPYC5RwBNc=";
+    hash = "sha256-RGpVxrcFzKbHxV7o0/OYaADo/Pqxx/c+FaxcV05gHGU=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'requires = ["setuptools==80.9.0", "setuptools-scm==9.2.0"]' \
+                     'requires = ["setuptools", "setuptools-scm"]'
+
+    # Upstream's datasets guard says only 4.4.0 and 4.4.1 recurse, but the
+    # current check blocks the whole 4.4.0 .. 4.5.0 range. Narrow it to the
+    # versions the upstream comment actually calls out.
+    substituteInPlace unsloth/import_fixes.py \
+      --replace-fail 'if (datasets_version <= Version("4.5.0")) and (' \
+                     'if (datasets_version <= Version("4.4.1")) and ('
+
+    # Strip AGPL-licensed CLI, Studio, and grouped-GEMM sources from the
+    # Apache-licensed Python package.
+    rm -rf \
+      unsloth_cli \
+      studio \
+      unsloth/kernels/moe \
+      COPYING
+
+    # Drop the entry point after removing the CLI package above.
+    sed -i '/^\[project\.scripts\]/,/^$/d' pyproject.toml
+  '';
+
   build-system = [
     setuptools
     setuptools-scm
@@ -72,6 +97,7 @@ buildPythonPackage (finalAttrs: {
     bitsandbytes
     numpy
     packaging
+    psutil
     torch
     unsloth-zoo
     xformers
@@ -90,8 +116,7 @@ buildPythonPackage (finalAttrs: {
     torchvision
   ];
 
-  # pyproject.toml requires an obsolete version of protobuf,
-  # but it is not used.
+  # pyproject.toml pins obsolete versions for several runtime deps.
   # Upstream issue: https://github.com/unslothai/unsloth-zoo/pull/68
   pythonRelaxDeps = [
     "datasets"
@@ -100,6 +125,17 @@ buildPythonPackage (finalAttrs: {
     "torch"
   ];
 
+  # Upstream currently lists CLI/studio dependencies as runtime requirements,
+  # but they are not part of the packaged library here.
+  pythonRemoveDeps = [
+    "tyro"
+    "wheel"
+    "typer"
+    "pydantic"
+    "pyyaml"
+    "nest-asyncio"
+  ];
+
   # The source repository contains no test
   doCheck = false;
 
@@ -107,8 +143,8 @@ buildPythonPackage (finalAttrs: {
   # NotImplementedError: Unsloth: No NVIDIA GPU found? Unsloth currently only supports GPUs!
   dontUsePythonImportsCheck = true;
 
-  passthru.tests = {
-    qlora-train-and-merge =
+  passthru.tests = rec {
+    cuda =
       # FIXME: Replace python3.pkgs with python3Packages once possible, as to unbeak splicing.
       # Cf. https://github.com/NixOS/nixpkgs/pull/394838#issuecomment-3319287038
       cudaPackages.writeGpuTestPython.override { python3Packages = python.pkgs; }
@@ -135,6 +171,8 @@ buildPythonPackage (finalAttrs: {
               run_name="__main__"
           )
         '';
+
+    qlora-train-and-merge = cuda;
   };
 
   meta = {
