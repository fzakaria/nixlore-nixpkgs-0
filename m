From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.executorch: 1.4.1 -> 1.5.0
Date: Wed, 16 Sep 2026 17:06:51 +0000
Message-ID: <563968.patch.1a3a605d2ba7@nixpkgs.nixlore.dev>
In-Reply-To: <563968@nixpkgs.nixlore.dev>
References: <563968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563968/commits/1a3a605d2ba7ce959445a9e164520178b01c9c56
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/executorch/compare/v1.4.1...v1.5.0

Changelog: https://github.com/pytorch/executorch/releases/tag/v1.5.0
---
 .../python-modules/executorch/default.nix          | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/executorch/default.nix b/pkgs/development/python-modules/executorch/default.nix
index 6d9ce706758d..894069746dfa 100644
--- a/pkgs/development/python-modules/executorch/default.nix
+++ b/pkgs/development/python-modules/executorch/default.nix
@@ -31,6 +31,7 @@
   omegaconf,
   pandas,
   parameterized,
+  py-cpuinfo,
   pytorch-tokenizers,
   ruamel-yaml,
   scikit-learn,
@@ -41,6 +42,8 @@
   typing-extensions,
 
   # tests
+  perl,
+  pillow,
   pytest-json-report,
   pytest-rerunfailures,
   pytestCheckHook,
@@ -64,7 +67,7 @@ let
 in
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "executorch";
-  version = "1.4.1";
+  version = "1.5.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -78,7 +81,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     name = "executorch";
 
     fetchSubmodules = true;
-    hash = "sha256-j43JX/3WLassyiyfwwIfSKO05ZmmS9wGUol4c+BZLEU=";
+    hash = "sha256-wxv+lQ7Cb/S0hDuLHVv6uG+xr8KqfCH2ZEgLosn4Ovw=";
   };
 
   postPatch =
@@ -93,7 +96,8 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     + ''
       substituteInPlace pyproject.toml \
         --replace-fail '"pip>=23",' "" \
-        --replace-fail "cmake>=3.24,<4.0.0" "cmake"
+        --replace-fail "cmake>=3.26,<4.0.0" "cmake" \
+        --replace-fail "\"patchelf; sys_platform == 'linux'\"," ""
     ''
     # CMake 4 dropped support of versions lower than 3.5, versions lower than 3.10 are deprecated.
     # https://github.com/NixOS/nixpkgs/issues/445447
@@ -189,6 +193,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     packaging
     pandas
     parameterized
+    py-cpuinfo
     pytorch-tokenizers
     pyyaml
     ruamel-yaml
@@ -203,6 +208,9 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pythonImportsCheck = [ "executorch" ];
 
   nativeCheckInputs = [
+    # Used by the `scripts/lint_*.sh` scripts exercised in `.ci/scripts/tests`
+    perl
+    pillow
     pytest-json-report
     pytest-rerunfailures
     pytestCheckHook
