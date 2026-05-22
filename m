From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wasmtime: don't run mypy via pytest-mypy
Date: Fri, 22 May 2026 19:14:04 +0000
Message-ID: <523121.patch.974a676436a2@nixpkgs.nixlore.dev>
In-Reply-To: <523121@nixpkgs.nixlore.dev>
References: <523121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523121/commits/974a676436a2dc0c9d983891cd519c7b9ec6dd93
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Type checking breaks easily and we're not interested in type checking
results [1].

Hydra: https://hydra.nixos.org/build/329220521

[1] https://nixos.org/manual/nixpkgs/unstable/#testing-python-packages
---
 pkgs/development/python-modules/wasmtime/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wasmtime/default.nix b/pkgs/development/python-modules/wasmtime/default.nix
index 0d6385e2d5ee..fd3908ff7301 100644
--- a/pkgs/development/python-modules/wasmtime/default.nix
+++ b/pkgs/development/python-modules/wasmtime/default.nix
@@ -5,7 +5,6 @@
   python,
   pkgs,
   pycparser,
-  pytest-mypy,
   pytestCheckHook,
   setuptools-git-versioning,
   setuptools,
@@ -32,6 +31,10 @@ buildPythonPackage (finalAttrs: {
     substituteInPlace ci/cbindgen.py \
       --replace-fail "'-D__builtin_va_list=int'," "'-D__builtin_va_list=int', '-Dnullptr_t=void*',"
 
+    # Don't run mypy via pytest-mypy (type checking breaks easily)
+    substituteInPlace pytest.ini \
+      --replace-fail 'addopts = --doctest-modules --mypy' 'addopts = --doctest-modules'
+
     sed -i '/^backend-path = \[/,/^\]/d' pyproject.toml
 
     # Use nixpkgs' wasmtime instead of downloading prebuilt C API artifacts.
@@ -57,7 +60,6 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pycparser
-    pytest-mypy
     pytestCheckHook
     writableTmpDirAsHomeHook
   ];
